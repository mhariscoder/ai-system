# ml_service/advanced_crm_model.py (COMPLETE)
import pandas as pd
import numpy as np
from sklearn.ensemble import RandomForestClassifier, GradientBoostingClassifier
from sklearn.model_selection import train_test_split, cross_val_score
from sklearn.preprocessing import StandardScaler, LabelEncoder
import xgboost as xgb
import lightgbm as lgb
import joblib
import mysql.connector
from datetime import datetime, timedelta
import json
from typing import Dict, List, Tuple, Optional
import warnings
warnings.filterwarnings('ignore')

class AdvancedCRMModel:
    """
    Complete CRM/CDP System with:
    - Churn prediction
    - Dynamic discount generation based on behavior
    - Product affinity scoring
    - Next best action recommendation
    """
    
    def __init__(self, db_config):
        self.db_config = db_config
        self.churn_model = None
        self.affinity_model = None
        self.scaler = StandardScaler()
        self.label_encoders = {}
        self.feature_columns = None
        
    def extract_complete_customer_data(self, days_history=365):
        """
        Extract ALL customer data from all tables for comprehensive analysis
        """
        connection = mysql.connector.connect(**self.db_config)
        
        query = f"""
        WITH customer_features AS (
            SELECT 
                -- Basic Info
                u.id as user_id,
                u.created_at as account_created,
                DATEDIFF(NOW(), u.created_at) as tenure_days,
                cp.loyalty_tier,
                cp.loyalty_points,
                
                -- Order History
                COUNT(DISTINCT o.id) as order_count,
                COALESCE(SUM(o.total_amount), 0) as total_spent,
                COALESCE(AVG(o.total_amount), 0) as avg_order_value,
                COALESCE(MAX(o.created_at), u.created_at) as last_order_date,
                DATEDIFF(NOW(), COALESCE(MAX(o.created_at), u.created_at)) as days_since_last_order,
                STDDEV(o.total_amount) as order_value_stddev,
                COUNT(DISTINCT oi.product_id) as unique_products_bought,
                
                -- Category Preferences
                COUNT(DISTINCT pc.category_id) as categories_bought,
                
                -- Behavioral Events (Last 30 days)
                COUNT(DISTINCT ce.id) as total_events_30d,
                SUM(CASE WHEN ce.event_category = 'page_view' THEN 1 ELSE 0 END) as page_views_30d,
                SUM(CASE WHEN ce.event_category = 'product_view' THEN 1 ELSE 0 END) as product_views_30d,
                SUM(CASE WHEN ce.event_category = 'search' THEN 1 ELSE 0 END) as searches_30d,
                SUM(CASE WHEN ce.event_category = 'filter' THEN 1 ELSE 0 END) as filter_uses_30d,
                SUM(CASE WHEN ce.event_category = 'cart' AND ce.event_action = 'add' THEN 1 ELSE 0 END) as cart_adds_30d,
                
                -- Price Filter Preferences (for dynamic discounts)
                AVG(CASE 
                    WHEN ce.event_category = 'filter' 
                    AND JSON_EXTRACT(ce.event_value, '$.filter_type') = 'price'
                    THEN JSON_EXTRACT(ce.event_value, '$.value.min')
                    ELSE NULL
                END) as avg_price_filter_min,
                
                AVG(CASE 
                    WHEN ce.event_category = 'filter' 
                    AND JSON_EXTRACT(ce.event_value, '$.filter_type') = 'price'
                    THEN JSON_EXTRACT(ce.event_value, '$.value.max')
                    ELSE NULL
                END) as avg_price_filter_max,
                
                -- Session Activity
                COUNT(DISTINCT DATE(ce.occurred_at)) as active_days_30d,
                MAX(ce.occurred_at) as last_activity,
                DATEDIFF(NOW(), MAX(ce.occurred_at)) as days_since_last_activity,
                
                -- Email Engagement
                COUNT(DISTINCT el.id) as emails_sent_30d,
                SUM(CASE WHEN el.opened_at IS NOT NULL THEN 1 ELSE 0 END) as emails_opened_30d,
                SUM(CASE WHEN el.clicked_at IS NOT NULL THEN 1 ELSE 0 END) as emails_clicked_30d,
                
                -- Wishlist
                COUNT(DISTINCT w.id) as wishlist_items,
                
                -- Support
                COUNT(DISTINCT st.id) as support_tickets_30d,
                AVG(cf.rating) as avg_rating,
                
                -- Purchase Patterns
                CASE 
                    WHEN COUNT(o.id) > 1 THEN 
                        DATEDIFF(MAX(o.created_at), MIN(o.created_at)) / (COUNT(o.id) - 1)
                    ELSE 30 
                END as avg_days_between_purchases,
                
                -- Target: Did they churn? (No purchase in last 60 days AND not active)
                CASE 
                    WHEN MAX(o.created_at) < DATE_SUB(NOW(), INTERVAL 60 DAY) 
                    AND MAX(ce.occurred_at) < DATE_SUB(NOW(), INTERVAL 30 DAY)
                    THEN 1 
                    ELSE 0 
                END as churned
                
            FROM users u
            LEFT JOIN customer_profiles cp ON u.id = cp.user_id
            LEFT JOIN orders o ON u.id = o.user_id 
                AND o.created_at >= DATE_SUB(NOW(), INTERVAL {days_history} DAY)
            LEFT JOIN order_items oi ON o.id = oi.order_id
            LEFT JOIN product_categories pc ON oi.product_id = pc.product_id
            LEFT JOIN customer_events ce ON u.id = ce.user_id 
                AND ce.occurred_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
            LEFT JOIN email_logs el ON u.id = el.user_id 
                AND el.sent_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
            LEFT JOIN wishlists w ON u.id = w.user_id
            LEFT JOIN support_tickets st ON u.id = st.user_id 
                AND st.created_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
            LEFT JOIN customer_feedback cf ON u.id = cf.user_id
            GROUP BY u.id, u.created_at, cp.loyalty_tier, cp.loyalty_points
        )
        SELECT * FROM customer_features
        """
        
        df = pd.read_sql(query, connection)
        connection.close()
        
        print(f"📊 Extracted {len(df)} customers with {len(df.columns)} features")
        
        # Engineer additional features
        df = self.engineer_features(df)
        
        return df
    
    def engineer_features(self, df):
        """
        Create advanced features for better prediction
        """
        # RFM-style features
        df['recency_score'] = 1 / (df['days_since_last_order'] + 1)
        df['frequency_score'] = df['order_count'] / ((df['tenure_days'] / 30) + 1)
        df['monetary_score'] = df['total_spent'] / ((df['tenure_days'] / 30) + 1)
        
        # Engagement scores
        df['engagement_score'] = (
            df['page_views_30d'] * 0.2 +
            df['product_views_30d'] * 0.3 +
            df['searches_30d'] * 0.2 +
            df['filter_uses_30d'] * 0.1 +
            df['cart_adds_30d'] * 0.2
        ) / 100
        
        # Email engagement
        df['email_engagement_rate'] = df['emails_opened_30d'] / (df['emails_sent_30d'] + 1)
        
        # Purchase regularity
        df['purchase_regularity'] = 1 / (df['order_value_stddev'].fillna(1) + 1)
        
        # Calculate if outside usual purchase window (KEY for your requirement)
        df['outside_purchase_window'] = (
            df['days_since_last_order'] > (df['avg_days_between_purchases'] * 1.5)
        ).astype(int)
        
        # Price sensitivity score (based on filter usage)
        df['price_sensitivity'] = df['filter_uses_30d'] / (df['product_views_30d'] + 1)
        
        # Fill NaN
        df = df.fillna(0)
        
        return df
    
    def train_churn_model(self):
        """
        Train ensemble model for churn prediction
        """
        print("🚀 Training Churn Prediction Model...")
        
        df = self.extract_complete_customer_data()
        
        # Define features for churn prediction
        self.feature_columns = [
            'tenure_days', 'order_count', 'total_spent', 'avg_order_value',
            'days_since_last_order', 'unique_products_bought', 'categories_bought',
            'page_views_30d', 'product_views_30d', 'searches_30d', 'filter_uses_30d',
            'cart_adds_30d', 'active_days_30d', 'days_since_last_activity',
            'emails_sent_30d', 'emails_opened_30d', 'emails_clicked_30d',
            'wishlist_items', 'support_tickets_30d', 'avg_rating',
            'avg_days_between_purchases', 'recency_score', 'frequency_score',
            'monetary_score', 'engagement_score', 'email_engagement_rate',
            'purchase_regularity', 'outside_purchase_window', 'price_sensitivity',
            'avg_price_filter_min', 'avg_price_filter_max'
        ]
        
        # Filter to only columns that exist
        available_features = [f for f in self.feature_columns if f in df.columns]
        X = df[available_features]
        y = df['churned']
        
        print(f"Training on {len(available_features)} features with {len(X)} samples")
        print(f"Churn rate: {y.mean():.2%}")
        
        # Split data
        X_train, X_test, y_train, y_test = train_test_split(
            X, y, test_size=0.2, random_state=42, stratify=y
        )
        
        # Scale features
        X_train_scaled = self.scaler.fit_transform(X_train)
        X_test_scaled = self.scaler.transform(X_test)
        
        # Train XGBoost (best for tabular data)
        print("Training XGBoost...")
        xgb_model = xgb.XGBClassifier(
            n_estimators=300,
            max_depth=7,
            learning_rate=0.05,
            subsample=0.8,
            colsample_bytree=0.8,
            random_state=42,
            eval_metric='auc'
        )
        xgb_model.fit(
            X_train_scaled, y_train,
            eval_set=[(X_test_scaled, y_test)],
            verbose=False
        )
        
        # Train LightGBM
        print("Training LightGBM...")
        lgb_model = lgb.LGBMClassifier(
            n_estimators=300,
            max_depth=7,
            learning_rate=0.05,
            subsample=0.8,
            colsample_bytree=0.8,
            random_state=42,
            verbosity=-1
        )
        lgb_model.fit(X_train_scaled, y_train)
        
        # Train Random Forest
        print("Training Random Forest...")
        rf_model = RandomForestClassifier(
            n_estimators=200,
            max_depth=10,
            random_state=42,
            n_jobs=-1
        )
        rf_model.fit(X_train_scaled, y_train)
        
        # Create ensemble
        from sklearn.ensemble import VotingClassifier
        self.churn_model = VotingClassifier(
            estimators=[
                ('xgb', xgb_model),
                ('lgb', lgb_model),
                ('rf', rf_model)
            ],
            voting='soft'
        )
        self.churn_model.fit(X_train_scaled, y_train)
        
        # Evaluate
        y_pred = self.churn_model.predict(X_test_scaled)
        y_prob = self.churn_model.predict_proba(X_test_scaled)[:, 1]
        
        from sklearn.metrics import (
            accuracy_score, precision_score, recall_score, 
            f1_score, roc_auc_score, confusion_matrix
        )
        
        print(f"\n✅ Churn Model Performance:")
        print(f"  Accuracy: {accuracy_score(y_test, y_pred):.3f}")
        print(f"  Precision: {precision_score(y_test, y_pred):.3f}")
        print(f"  Recall: {recall_score(y_test, y_pred):.3f}")
        print(f"  F1 Score: {f1_score(y_test, y_pred):.3f}")
        print(f"  AUC: {roc_auc_score(y_test, y_prob):.3f}")
        
        # Confusion Matrix
        cm = confusion_matrix(y_test, y_pred)
        print(f"\n  Confusion Matrix:")
        print(f"    TN: {cm[0,0]:5d}  FP: {cm[0,1]:5d}")
        print(f"    FN: {cm[1,0]:5d}  TP: {cm[1,1]:5d}")
        
        # Feature importance
        feature_importance = pd.DataFrame({
            'feature': available_features,
            'importance': xgb_model.feature_importances_
        }).sort_values('importance', ascending=False)
        
        print("\n🔑 Top 10 Most Important Features:")
        for i, row in feature_importance.head(10).iterrows():
            print(f"    {row['feature']}: {row['importance']:.3f}")
        
        # Save model
        joblib.dump(self.churn_model, 'models/churn_model.pkl')
        joblib.dump(self.scaler, 'models/churn_scaler.pkl')
        joblib.dump(available_features, 'models/churn_features.pkl')
        
        # Save feature importance
        feature_importance.to_csv('models/feature_importance.csv', index=False)
        
        return self.churn_model
    
    def predict_churn_and_generate_discount(self, user_id: int) -> Dict:
        """
        Predict churn and generate personalized discount based on behavior
        This is the core function that meets your requirement!
        """
        if self.churn_model is None:
            try:
                self.churn_model = joblib.load('models/churn_model.pkl')
                self.scaler = joblib.load('models/churn_scaler.pkl')
                self.feature_columns = joblib.load('models/churn_features.pkl')
            except:
                return {"error": "Model not trained yet. Please train the model first."}
        
        # Get user data
        connection = mysql.connector.connect(**self.db_config)
        cursor = connection.cursor(dictionary=True)
        
        # Get comprehensive user data
        cursor.execute("""
            SELECT 
                u.id as user_id,
                u.email,
                u.name,
                DATEDIFF(NOW(), u.created_at) as tenure_days,
                COUNT(DISTINCT o.id) as order_count,
                COALESCE(SUM(o.total_amount), 0) as total_spent,
                COALESCE(AVG(o.total_amount), 0) as avg_order_value,
                DATEDIFF(NOW(), COALESCE(MAX(o.created_at), u.created_at)) as days_since_last_order,
                COUNT(DISTINCT oi.product_id) as unique_products_bought,
                COUNT(DISTINCT pc.category_id) as categories_bought,
                
                -- Last 30 days activity
                SUM(CASE WHEN ce.event_category = 'page_view' AND ce.occurred_at >= DATE_SUB(NOW(), INTERVAL 30 DAY) THEN 1 ELSE 0 END) as page_views_30d,
                SUM(CASE WHEN ce.event_category = 'product_view' AND ce.occurred_at >= DATE_SUB(NOW(), INTERVAL 30 DAY) THEN 1 ELSE 0 END) as product_views_30d,
                SUM(CASE WHEN ce.event_category = 'search' AND ce.occurred_at >= DATE_SUB(NOW(), INTERVAL 30 DAY) THEN 1 ELSE 0 END) as searches_30d,
                SUM(CASE WHEN ce.event_category = 'filter' AND ce.occurred_at >= DATE_SUB(NOW(), INTERVAL 30 DAY) THEN 1 ELSE 0 END) as filter_uses_30d,
                SUM(CASE WHEN ce.event_category = 'cart' AND ce.event_action = 'add' AND ce.occurred_at >= DATE_SUB(NOW(), INTERVAL 30 DAY) THEN 1 ELSE 0 END) as cart_adds_30d,
                
                COUNT(DISTINCT DATE(ce.occurred_at)) as active_days_30d,
                DATEDIFF(NOW(), MAX(ce.occurred_at)) as days_since_last_activity,
                
                -- Email engagement
                COUNT(DISTINCT el.id) as emails_sent_30d,
                SUM(CASE WHEN el.opened_at IS NOT NULL THEN 1 ELSE 0 END) as emails_opened_30d,
                SUM(CASE WHEN el.clicked_at IS NOT NULL THEN 1 ELSE 0 END) as emails_clicked_30d,
                
                -- Price filter preferences
                AVG(CASE 
                    WHEN ce.event_category = 'filter' 
                    AND JSON_EXTRACT(ce.event_value, '$.filter_type') = 'price'
                    THEN JSON_EXTRACT(ce.event_value, '$.value.min')
                    ELSE NULL
                END) as avg_price_filter_min,
                
                AVG(CASE 
                    WHEN ce.event_category = 'filter' 
                    AND JSON_EXTRACT(ce.event_value, '$.filter_type') = 'price'
                    THEN JSON_EXTRACT(ce.event_value, '$.value.max')
                    ELSE NULL
                END) as avg_price_filter_max,
                
                COUNT(DISTINCT w.id) as wishlist_items,
                AVG(cf.rating) as avg_rating,
                
                CASE 
                    WHEN COUNT(o.id) > 1 THEN 
                        DATEDIFF(MAX(o.created_at), MIN(o.created_at)) / (COUNT(o.id) - 1)
                    ELSE 30 
                END as avg_days_between_purchases,
                
                cp.loyalty_tier,
                cp.loyalty_points
                
            FROM users u
            LEFT JOIN customer_profiles cp ON u.id = cp.user_id
            LEFT JOIN orders o ON u.id = o.user_id
            LEFT JOIN order_items oi ON o.id = oi.order_id
            LEFT JOIN product_categories pc ON oi.product_id = pc.product_id
            LEFT JOIN customer_events ce ON u.id = ce.user_id
            LEFT JOIN email_logs el ON u.id = el.user_id
            LEFT JOIN wishlists w ON u.id = w.user_id
            LEFT JOIN customer_feedback cf ON u.id = cf.user_id
            WHERE u.id = %s
            GROUP BY u.id, u.email, u.name, u.created_at, 
                     cp.loyalty_tier, cp.loyalty_points
        """, (user_id,))
        
        user_data = cursor.fetchone()
        
        # Get category preferences
        cursor.execute("""
            SELECT 
                c.id, c.name,
                COUNT(*) as view_count
            FROM customer_events ce
            JOIN products p ON JSON_EXTRACT(ce.event_value, '$.product_id') = p.id
            JOIN product_categories pc ON p.id = pc.product_id
            JOIN categories c ON pc.category_id = c.id
            WHERE ce.user_id = %s
            AND ce.event_category = 'product_view'
            GROUP BY c.id, c.name
            ORDER BY view_count DESC
            LIMIT 5
        """, (user_id,))
        
        category_preferences = cursor.fetchall()
        
        # Get product recommendations
        cursor.execute("""
            SELECT 
                p.id, p.name, p.base_price, p.sale_price,
                p.brand,
                (SELECT AVG(rating) FROM customer_feedback 
                 WHERE feedbackable_type = 'App\\Models\\Product' 
                 AND feedbackable_id = p.id) as avg_rating
            FROM products p
            WHERE p.is_active = 1
            AND p.id IN (
                SELECT DISTINCT product_id 
                FROM customer_events 
                WHERE user_id = %s 
                AND event_type = 'product_view'
                AND occurred_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
            )
            ORDER BY RAND()
            LIMIT 4
        """, (user_id,))
        
        recommended_products = cursor.fetchall()
        
        cursor.close()
        connection.close()
        
        if not user_data:
            return {"error": "User not found"}
        
        # Fill None values with 0
        for key, value in user_data.items():
            if value is None:
                user_data[key] = 0
        
        # Prepare features for prediction
        features = []
        for col in self.feature_columns:
            if col in user_data:
                try:
                    features.append(float(user_data[col]))
                except:
                    features.append(0.0)
            else:
                features.append(0.0)
        
        features = np.array(features).reshape(1, -1)
        features_scaled = self.scaler.transform(features)
        
        # Predict churn probability
        churn_prob = self.churn_model.predict_proba(features_scaled)[0][1]
        
        # Determine risk level
        if churn_prob >= 0.7:
            risk_level = 'critical'
            urgency = 'immediate'
        elif churn_prob >= 0.5:
            risk_level = 'high'
            urgency = 'today'
        elif churn_prob >= 0.3:
            risk_level = 'medium'
            urgency = 'this_week'
        else:
            risk_level = 'low'
            urgency = 'monitor'
        
        # Calculate if outside usual purchase window (YOUR KEY METRIC)
        avg_window = float(user_data['avg_days_between_purchases'])
        days_since = float(user_data['days_since_last_order'])
        outside_window = days_since > (avg_window * 1.5) if avg_window > 0 else False
        
        # Generate dynamic discount based on behavior
        discount = self.generate_dynamic_discount(user_data, churn_prob, outside_window)
        
        # Identify risk factors
        risk_factors = []
        if outside_window:
            risk_factors.append({
                'factor': 'outside_purchase_window',
                'description': f"No purchase in {days_since:.0f} days (usual: {avg_window:.0f} days)",
                'severity': 'high'
            })
        
        if user_data['days_since_last_activity'] > 14:
            risk_factors.append({
                'factor': 'inactive',
                'description': f"No activity in {user_data['days_since_last_activity']} days",
                'severity': 'medium'
            })
        
        if user_data['product_views_30d'] < 5:
            risk_factors.append({
                'factor': 'low_engagement',
                'description': "Browsing activity has dropped significantly",
                'severity': 'medium'
            })
        
        if user_data['cart_adds_30d'] > 2 and user_data['order_count'] == 0:
            risk_factors.append({
                'factor': 'cart_abandonment',
                'description': f"Added {user_data['cart_adds_30d']} items to cart but didn't purchase",
                'severity': 'high'
            })
        
        if user_data['email_engagement_rate'] < 0.1 and user_data['emails_sent_30d'] > 3:
            risk_factors.append({
                'factor': 'email_disengagement',
                'description': "Not opening marketing emails",
                'severity': 'medium'
            })
        
        # Determine next best action
        next_best_action = self.get_next_best_action(risk_level, risk_factors, discount)
        
        # Store prediction in database
        self.store_prediction(user_id, churn_prob, risk_level, discount, risk_factors)
        
        # Create dynamic discount record
        self.create_dynamic_discount(user_id, discount)
        
        return {
            'user_id': user_id,
            'user_name': user_data.get('name', ''),
            'user_email': user_data.get('email', ''),
            'churn_probability': float(churn_prob),
            'risk_level': risk_level,
            'urgency': urgency,
            'outside_purchase_window': outside_window,
            'days_since_last_order': int(days_since),
            'avg_purchase_window': float(avg_window),
            'risk_factors': risk_factors,
            'dynamic_discount': discount,
            'category_preferences': category_preferences,
            'recommended_products': recommended_products,
            'next_best_action': next_best_action,
            'price_preferences': {
                'min': float(user_data['avg_price_filter_min'] or 0),
                'max': float(user_data['avg_price_filter_max'] or 1000)
            },
            'loyalty_tier': user_data.get('loyalty_tier', 'bronze'),
            'loyalty_points': int(user_data.get('loyalty_points', 0)),
            'predicted_at': datetime.now().isoformat()
        }
    
    def generate_dynamic_discount(self, user_data: Dict, churn_prob: float, outside_window: bool) -> Dict:
        """
        Generate personalized discount based on user behavior
        This is where you implement the "hidden discounted" logic
        """
        # Base discount on churn probability
        if churn_prob >= 0.7:
            base_discount = 30
            discount_type = 'urgent_winback'
        elif churn_prob >= 0.5:
            base_discount = 25
            discount_type = 'winback'
        elif churn_prob >= 0.3:
            base_discount = 20
            discount_type = 'reengagement'
        else:
            base_discount = 15
            discount_type = 'loyalty'
        
        # Adjust based on outside window
        if outside_window:
            base_discount += 10
            discount_type = 'outside_window_winback'
        
        # Adjust based on customer value
        if user_data['total_spent'] > 1000:
            base_discount += 5
        elif user_data['total_spent'] > 500:
            base_discount += 3
        
        # Adjust based on cart activity
        if user_data['cart_adds_30d'] > 0 and user_data['order_count'] == 0:
            base_discount += 5
            discount_type = 'cart_recovery'
        
        # Adjust based on loyalty tier
        tier_bonus = {
            'platinum': 5,
            'gold': 4,
            'silver': 3,
            'bronze': 2
        }
        base_discount += tier_bonus.get(user_data.get('loyalty_tier', 'bronze'), 0)
        
        # Cap discount
        final_discount = min(base_discount, 40)
        
        # Create discount code
        timestamp = datetime.now().strftime('%y%m%d')
        discount_code = f"SAVE{final_discount}{user_data['user_id']}{timestamp}"
        
        # Determine expiry based on urgency
        if churn_prob >= 0.7:
            expiry_hours = 48
        elif churn_prob >= 0.5:
            expiry_hours = 72
        else:
            expiry_hours = 168  # 7 days
        
        return {
            'type': discount_type,
            'discount_percent': final_discount,
            'discount_code': discount_code.upper(),
            'free_shipping': user_data['total_spent'] > 500,
            'expires_in_hours': expiry_hours,
            'expires_at': (datetime.now() + timedelta(hours=expiry_hours)).isoformat(),
            'min_purchase': float(user_data.get('avg_price_filter_min') or 0),
            'max_discount_amount': 100.00,  # Max $100 off
            'applicable_categories': self.get_preferred_categories(user_data['user_id']),
            'terms': f"Valid on orders over ${float(user_data.get('avg_price_filter_min') or 0):.0f}"
        }
    
    def get_preferred_categories(self, user_id):
        """Get user's preferred categories from behavior"""
        connection = mysql.connector.connect(**self.db_config)
        cursor = connection.cursor(dictionary=True)
        
        cursor.execute("""
            SELECT 
                c.id, c.name,
                COUNT(*) as view_count
            FROM customer_events ce
            JOIN products p ON JSON_EXTRACT(ce.event_value, '$.product_id') = p.id
            JOIN product_categories pc ON p.id = pc.product_id
            JOIN categories c ON pc.category_id = c.id
            WHERE ce.user_id = %s
            AND ce.event_category = 'product_view'
            GROUP BY c.id, c.name
            ORDER BY view_count DESC
            LIMIT 5
        """, (user_id,))
        
        categories = cursor.fetchall()
        cursor.close()
        connection.close()
        
        return [{'id': cat['id'], 'name': cat['name']} for cat in categories]
    
    def get_next_best_action(self, risk_level: str, risk_factors: List, discount: Dict) -> Dict:
        """
        Determine the next best action for this customer
        """
        # Base actions by risk level
        actions = {
            'critical': {
                'priority': 1,
                'timing': 'immediate',
                'channel': ['email', 'sms', 'push'],
                'action': 'send_urgent_retention_campaign',
                'description': 'Send multi-channel urgent winback offer'
            },
            'high': {
                'priority': 2,
                'timing': 'within_24h',
                'channel': ['email', 'push'],
                'action': 'send_reengagement_campaign',
                'description': 'Send personalized re-engagement email'
            },
            'medium': {
                'priority': 3,
                'timing': 'within_3_days',
                'channel': ['email'],
                'action': 'send_nurture_campaign',
                'description': 'Send product recommendations based on history'
            },
            'low': {
                'priority': 4,
                'timing': 'weekly',
                'channel': ['email'],
                'action': 'monitor',
                'description': 'Add to monitoring list, send occasional updates'
            }
        }
        
        base_action = actions.get(risk_level, actions['low'])
        
        # Customize based on risk factors
        for factor in risk_factors:
            if factor['factor'] == 'cart_abandonment':
                base_action['action'] = 'send_cart_recovery'
                base_action['description'] = 'Send cart recovery email with items'
                base_action['channel'] = ['email', 'push']
                break
            elif factor['factor'] == 'email_disengagement':
                base_action['channel'] = ['sms', 'push']  # Switch channels
                base_action['description'] = 'Try alternative channel (SMS/Push)'
                break
        
        return base_action
    
    def store_prediction(self, user_id: int, churn_prob: float, risk_level: str,
                        discount: Dict, risk_factors: List):
        """Store prediction in database"""
        connection = mysql.connector.connect(**self.db_config)
        cursor = connection.cursor()
        
        cursor.execute("""
            INSERT INTO predictive_scores 
            (user_id, model_name, model_version, prediction_type, 
             prediction_value, prediction_label, features_used, calculated_at, expires_at)
            VALUES (%s, %s, %s, %s, %s, %s, %s, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY))
            ON DUPLICATE KEY UPDATE
                prediction_value = VALUES(prediction_value),
                prediction_label = VALUES(prediction_label),
                features_used = VALUES(features_used),
                calculated_at = VALUES(calculated_at)
        """, (
            user_id,
            'churn_model',
            'v1.0',
            'churn',
            float(churn_prob),
            risk_level,
            json.dumps(risk_factors)
        ))
        
        connection.commit()
        cursor.close()
        connection.close()
    
    def create_dynamic_discount(self, user_id: int, discount: Dict):
        """Create dynamic discount record in database"""
        connection = mysql.connector.connect(**self.db_config)
        cursor = connection.cursor()
        
        cursor.execute("""
            INSERT INTO dynamic_discounts 
            (user_id, discount_type, discount_value, discount_code, 
             reason, trigger_type, expires_at, created_at)
            VALUES (%s, %s, %s, %s, %s, %s, %s, NOW())
        """, (
            user_id,
            'percentage',
            discount['discount_percent'],
            discount['discount_code'],
            discount['type'],
            'churn_prediction',
            datetime.strptime(discount['expires_at'], '%Y-%m-%dT%H:%M:%S')
        ))
        
        connection.commit()
        cursor.close()
        connection.close()
    
    def batch_predict_all(self):
        """Run prediction for all users"""
        connection = mysql.connector.connect(**self.db_config)
        cursor = connection.cursor(dictionary=True)
        
        cursor.execute("SELECT id FROM users WHERE deleted_at IS NULL")
        users = cursor.fetchall()
        cursor.close()
        connection.close()
        
        results = []
        for user in users:
            try:
                result = self.predict_churn_and_generate_discount(user['id'])
                results.append({
                    'user_id': user['id'],
                    'risk_level': result.get('risk_level'),
                    'churn_probability': result.get('churn_probability')
                })
                print(f"✓ Processed user {user['id']}: {result.get('risk_level', 'unknown')}")
            except Exception as e:
                print(f"✗ Error processing user {user['id']}: {str(e)}")
        
        return results


# FastAPI Application
from fastapi import FastAPI, HTTPException, BackgroundTasks
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import List, Optional, Dict
import uvicorn

app = FastAPI(title="Advanced CRM/CDP API")

# CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Database configuration
db_config = {
    'host': 'mysql',
    'user': 'root',
    'password': 'root',
    'database': 'laravel'
}

# Initialize model
crm_model = AdvancedCRMModel(db_config)

# Pydantic models
class ChurnPredictionRequest(BaseModel):
    user_id: int

class ChurnPredictionResponse(BaseModel):
    user_id: int
    user_name: Optional[str]
    user_email: Optional[str]
    churn_probability: float
    risk_level: str
    urgency: str
    outside_purchase_window: bool
    days_since_last_order: int
    avg_purchase_window: float
    risk_factors: List[Dict]
    dynamic_discount: Dict
    category_preferences: List
    recommended_products: List
    next_best_action: Dict
    price_preferences: Dict
    loyalty_tier: str
    loyalty_points: int
    predicted_at: str

class BatchPredictionResponse(BaseModel):
    total_processed: int
    results: List[Dict]

# API Endpoints
@app.on_event("startup")
async def startup_event():
    """Load model on startup"""
    try:
        crm_model.churn_model = joblib.load('models/churn_model.pkl')
        crm_model.scaler = joblib.load('models/churn_scaler.pkl')
        crm_model.feature_columns = joblib.load('models/churn_features.pkl')
        print("✅ Model loaded successfully")
    except:
        print("⚠️ No trained model found. Please train first.")
        print("   Run: python -c 'from advanced_crm_model import AdvancedCRMModel; model = AdvancedCRMModel(db_config); model.train_churn_model()'")

@app.get("/")
async def root():
    return {
        "message": "Advanced CRM/CDP API",
        "version": "1.0",
        "endpoints": [
            "/api/predict/churn/{user_id}",
            "/api/batch/predict",
            "/api/risk-segments",
            "/api/train",
            "/api/campaign/trigger/{user_id}"
        ]
    }

@app.get("/api/predict/churn/{user_id}", response_model=ChurnPredictionResponse)
async def predict_churn(user_id: int):
    """
    Predict churn for a specific user and generate personalized discount
    """
    try:
        result = crm_model.predict_churn_and_generate_discount(user_id)
        
        if "error" in result:
            raise HTTPException(status_code=404, detail=result["error"])
        
        return result
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/api/batch/predict", response_model=BatchPredictionResponse)
async def batch_predict(background_tasks: BackgroundTasks):
    """
    Run batch prediction for all users
    """
    try:
        background_tasks.add_task(crm_model.batch_predict_all)
        return {
            "total_processed": 0,
            "results": [],
            "message": "Batch prediction started in background"
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/risk-segments")
async def get_risk_segments():
    """
    Get current risk segment distribution
    """
    connection = mysql.connector.connect(**db_config)
    cursor = connection.cursor(dictionary=True)
    
    cursor.execute("""
        SELECT 
            prediction_label as risk_level,
            COUNT(*) as customer_count,
            AVG(prediction_value) as avg_probability,
            MIN(calculated_at) as earliest,
            MAX(calculated_at) as latest
        FROM predictive_scores
        WHERE prediction_type = 'churn'
        AND calculated_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)
        GROUP BY prediction_label
        ORDER BY 
            CASE prediction_label
                WHEN 'critical' THEN 1
                WHEN 'high' THEN 2
                WHEN 'medium' THEN 3
                WHEN 'low' THEN 4
            END
    """)
    
    segments = cursor.fetchall()
    
    cursor.execute("SELECT COUNT(*) as total FROM users")
    total = cursor.fetchone()['total']
    
    cursor.close()
    connection.close()
    
    return {
        "total_customers": total,
        "segments": segments,
        "timestamp": datetime.now().isoformat()
    }

@app.post("/api/train")
async def train_model(background_tasks: BackgroundTasks):
    """
    Train the churn prediction model
    """
    try:
        background_tasks.add_task(crm_model.train_churn_model)
        return {"message": "Model training started in background"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/api/campaign/trigger/{user_id}")
async def trigger_campaign(user_id: int, campaign_type: Optional[str] = "reengagement"):
    """
    Manually trigger a campaign for a user
    """
    try:
        # Get prediction first
        prediction = crm_model.predict_churn_and_generate_discount(user_id)
        
        if "error" in prediction:
            raise HTTPException(status_code=404, detail=prediction["error"])
        
        # Store campaign execution
        connection = mysql.connector.connect(**db_config)
        cursor = connection.cursor()
        
        cursor.execute("""
            INSERT INTO campaign_executions 
            (campaign_id, user_id, channel, content, status, sent_at, execution_key)
            VALUES (
                (SELECT id FROM campaigns WHERE type = %s AND is_active = 1 LIMIT 1),
                %s, 'email', %s, 'pending', NOW(), 
                CONCAT('camp_', %s, '_', UNIX_TIMESTAMP())
            )
        """, (
            campaign_type,
            user_id,
            json.dumps({
                'prediction': prediction,
                'discount': prediction['dynamic_discount']
            }),
            user_id
        ))
        
        connection.commit()
        cursor.close()
        connection.close()
        
        return {
            "success": True,
            "message": f"Campaign triggered for user {user_id}",
            "campaign_type": campaign_type,
            "prediction": prediction
        }
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/user/{user_id}/profile")
async def get_user_360_profile(user_id: int):
    """
    Get complete 360 view of a customer
    """
    connection = mysql.connector.connect(**db_config)
    cursor = connection.cursor(dictionary=True)
    
    # Get customer 360 data
    cursor.execute("""
        SELECT * FROM customer_360 WHERE user_id = %s
    """, (user_id,))
    
    customer_360 = cursor.fetchone()
    
    # Get latest prediction
    cursor.execute("""
        SELECT * FROM predictive_scores 
        WHERE user_id = %s AND prediction_type = 'churn'
        ORDER BY calculated_at DESC LIMIT 1
    """, (user_id,))
    
    prediction = cursor.fetchone()
    
    # Get active discounts
    cursor.execute("""
        SELECT * FROM dynamic_discounts 
        WHERE user_id = %s AND is_used = 0 AND expires_at > NOW()
        ORDER BY created_at DESC
    """, (user_id,))
    
    discounts = cursor.fetchall()
    
    cursor.close()
    connection.close()
    
    return {
        "user_id": user_id,
        "customer_360": customer_360,
        "latest_prediction": prediction,
        "active_discounts": discounts,
        "retrieved_at": datetime.now().isoformat()
    }

@app.get("/api/health")
async def health_check():
    """Health check endpoint"""
    return {
        "status": "healthy",
        "timestamp": datetime.now().isoformat(),
        "model_loaded": crm_model.churn_model is not None
    }


if __name__ == "__main__":
    # For local testing
    uvicorn.run(app, host="0.0.0.0", port=8001)