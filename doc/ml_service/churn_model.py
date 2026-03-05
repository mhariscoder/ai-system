# ml_service/churn_model.py
import pandas as pd
import numpy as np
from sklearn.ensemble import RandomForestClassifier, GradientBoostingClassifier
from sklearn.model_selection import train_test_split, cross_val_score
from sklearn.metrics import accuracy_score, precision_score, recall_score, f1_score, roc_auc_score
from sklearn.preprocessing import StandardScaler
import xgboost as xgb
import lightgbm as lgb
import joblib
import mysql.connector
from datetime import datetime, timedelta
import json
import warnings
warnings.filterwarnings('ignore')

class ChurnPredictionModel:
    """
    AI Model to predict customer churn and trigger re-engagement campaigns
    Based on research achieving 95-96% accuracy
    """
    
    def __init__(self, db_config):
        self.db_config = db_config
        self.model = None
        self.scaler = StandardScaler()
        self.feature_importance = None
        self.feature_columns = None
        
    def extract_training_data(self, days_history=365, churn_window=30):
        """
        Extract comprehensive customer data from all your tables
        """
        connection = mysql.connector.connect(**self.db_config)
        
        query = f"""
        WITH customer_features AS (
            SELECT 
                -- Basic Customer Info
                u.id as user_id,
                DATEDIFF(NOW(), u.created_at) as tenure_days,
                
                -- Order History (from orders table)
                COUNT(DISTINCT o.id) as order_count,
                COALESCE(SUM(o.total_cost), 0) as total_spent,
                COALESCE(AVG(o.total_cost), 0) as avg_order_value,
                COALESCE(MAX(o.created_at), u.created_at) as last_order_date,
                DATEDIFF(NOW(), COALESCE(MAX(o.created_at), u.created_at)) as days_since_last_order,
                STDDEV(o.total_cost) as order_value_stddev,
                COUNT(DISTINCT oi.product_id) as unique_products_bought,
                
                -- Product Categories (from product_categories)
                COUNT(DISTINCT pc.category_id) as categories_bought,
                
                -- Customer Events (from customer_events table)
                COUNT(DISTINCT ce.id) as total_events,
                SUM(CASE WHEN ce.event_type = 'page_view' THEN 1 ELSE 0 END) as page_views,
                SUM(CASE WHEN ce.event_type = 'product_view' THEN 1 ELSE 0 END) as product_views,
                SUM(CASE WHEN ce.event_type = 'search' THEN 1 ELSE 0 END) as searches,
                SUM(CASE WHEN ce.event_type = 'filter_use' THEN 1 ELSE 0 END) as filter_uses,
                SUM(CASE WHEN ce.event_type = 'cart' AND ce.event_name = 'add' THEN 1 ELSE 0 END) as cart_adds,
                COUNT(DISTINCT DATE(ce.occurred_at)) as active_days,
                MAX(ce.occurred_at) as last_activity,
                DATEDIFF(NOW(), MAX(ce.occurred_at)) as days_since_last_activity,
                
                -- Email Engagement (from email_logs)
                COUNT(DISTINCT el.id) as emails_sent,
                SUM(CASE WHEN el.opened_at IS NOT NULL THEN 1 ELSE 0 END) as emails_opened,
                SUM(CASE WHEN el.clicked_at IS NOT NULL THEN 1 ELSE 0 END) as emails_clicked,
                
                -- Push Notifications (from push_notification_logs)
                COUNT(DISTINCT pnl.id) as push_sent,
                SUM(CASE WHEN pnl.opened_at IS NOT NULL THEN 1 ELSE 0 END) as push_opened,
                
                -- Wishlist (from wishlists)
                COUNT(DISTINCT w.id) as wishlist_items,
                
                -- Support Tickets (from support_tickets)
                COUNT(DISTINCT st.id) as support_tickets,
                AVG(CASE WHEN st.resolved_at IS NOT NULL 
                    THEN TIMESTAMPDIFF(HOUR, st.created_at, st.resolved_at) 
                    ELSE NULL END) as avg_resolution_hours,
                
                -- Customer Feedback (from customer_feedback)
                AVG(cf.rating) as avg_rating,
                COUNT(DISTINCT cf.id) as feedback_count,
                
                -- Profile Data (from customer_profiles)
                cp.language,
                cp.timezone,
                
                -- Settings (from customer_settings)
                cs.marketing_emails,
                cs.push_notifications,
                
                -- Calculate purchase frequency pattern
                CASE 
                    WHEN COUNT(o.id) > 1 THEN 
                        DATEDIFF(MAX(o.created_at), MIN(o.created_at)) / (COUNT(o.id) - 1)
                    ELSE 30 
                END as avg_days_between_purchases,
                
                -- Target variable: Did they churn? (No purchase in last {churn_window} days)
                CASE 
                    WHEN MAX(o.created_at) < DATE_SUB(NOW(), INTERVAL {churn_window} DAY) 
                    OR (MAX(o.created_at) IS NULL AND DATEDIFF(NOW(), u.created_at) > {churn_window})
                    THEN 1 
                    ELSE 0 
                END as churned
                
            FROM users u
            LEFT JOIN customer_profiles cp ON u.id = cp.user_id
            LEFT JOIN customer_settings cs ON u.id = cs.user_id
            LEFT JOIN orders o ON u.id = o.user_id 
                AND o.created_at >= DATE_SUB(NOW(), INTERVAL {days_history} DAY)
            LEFT JOIN order_items oi ON o.id = oi.order_id
            LEFT JOIN product_categories pc ON oi.product_id = pc.product_id
            LEFT JOIN customer_events ce ON u.id = ce.user_id 
                AND ce.occurred_at >= DATE_SUB(NOW(), INTERVAL {days_history} DAY)
            LEFT JOIN email_logs el ON u.id = el.user_id 
                AND el.sent_at >= DATE_SUB(NOW(), INTERVAL {days_history} DAY)
            LEFT JOIN push_notification_logs pnl ON u.id = pnl.user_id 
                AND pnl.sent_at >= DATE_SUB(NOW(), INTERVAL {days_history} DAY)
            LEFT JOIN wishlists w ON u.id = w.user_id
            LEFT JOIN support_tickets st ON u.id = st.user_id 
                AND st.created_at >= DATE_SUB(NOW(), INTERVAL {days_history} DAY)
            LEFT JOIN customer_feedback cf ON u.id = cf.user_id 
                AND cf.submitted_at >= DATE_SUB(NOW(), INTERVAL {days_history} DAY)
            GROUP BY u.id, u.created_at, cp.language, cp.timezone, 
                     cs.marketing_emails, cs.push_notifications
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
        # Recency features
        df['recency_score'] = 1 / (df['days_since_last_order'] + 1)
        
        # Frequency features (orders per month)
        df['frequency_score'] = df['order_count'] / (df['tenure_days'] / 30)
        df['frequency_score'] = df['frequency_score'].fillna(0)
        
        # Monetary features (average monthly spend)
        df['monetary_score'] = df['total_spent'] / (df['tenure_days'] / 30)
        df['monetary_score'] = df['monetary_score'].fillna(0)
        
        # Engagement ratios
        df['views_per_day'] = df['page_views'] / (df['tenure_days'] / 30)
        df['cart_completion_rate'] = df['order_count'] / (df['cart_adds'] + 1)
        df['search_to_purchase'] = df['order_count'] / (df['searches'] + 1)
        
        # Email engagement rate
        df['email_open_rate'] = df['emails_opened'] / (df['emails_sent'] + 1)
        df['email_click_rate'] = df['emails_clicked'] / (df['emails_sent'] + 1)
        
        # Push engagement rate
        df['push_open_rate'] = df['push_opened'] / (df['push_sent'] + 1)
        
        # Purchase regularity (lower stddev = more regular)
        df['purchase_regularity'] = 1 / (df['order_value_stddev'].fillna(1) + 1)
        
        # RFM Combined Score
        df['rfm_score'] = (
            pd.qcut(df['recency_score'].fillna(0), 5, labels=False, duplicates='drop') +
            pd.qcut(df['frequency_score'].fillna(0), 5, labels=False, duplicates='drop') +
            pd.qcut(df['monetary_score'].fillna(0), 5, labels=False, duplicates='drop')
        )
        
        # Behavioral flags
        df['low_engagement_flag'] = (df['product_views'] < df['product_views'].median()).astype(int)
        df['dropping_engagement_flag'] = ((df['days_since_last_activity'] > 7) & 
                                          (df['days_since_last_activity'] < 30)).astype(int)
        df['price_sensitive_flag'] = (df['filter_uses'] > df['filter_uses'].median()).astype(int)
        
        # Calculate if they're outside their usual purchase window
        df['outside_purchase_window'] = (
            df['days_since_last_order'] > (df['avg_days_between_purchases'] * 1.5)
        ).astype(int)
        
        # Fill NaN values
        df = df.fillna(0)
        
        return df
    
    def train_model(self):
        """
        Train ensemble model for churn prediction
        """
        print("🚀 Starting model training...")
        
        # Extract training data
        df = self.extract_training_data()
        
        # Define feature columns
        self.feature_columns = [
            'tenure_days', 'order_count', 'total_spent', 'avg_order_value',
            'days_since_last_order', 'unique_products_bought', 'categories_bought',
            'page_views', 'product_views', 'searches', 'filter_uses', 'cart_adds',
            'active_days', 'days_since_last_activity', 'emails_sent', 'emails_opened',
            'emails_clicked', 'push_sent', 'push_opened', 'wishlist_items',
            'support_tickets', 'avg_resolution_hours', 'avg_rating', 'feedback_count',
            'avg_days_between_purchases', 'recency_score', 'frequency_score',
            'monetary_score', 'views_per_day', 'cart_completion_rate',
            'search_to_purchase', 'email_open_rate', 'email_click_rate',
            'push_open_rate', 'purchase_regularity', 'rfm_score',
            'low_engagement_flag', 'dropping_engagement_flag', 'price_sensitive_flag',
            'outside_purchase_window'
        ]
        
        # Prepare features and target
        X = df[self.feature_columns]
        y = df['churned']
        
        # Split data
        X_train, X_test, y_train, y_test = train_test_split(
            X, y, test_size=0.2, random_state=42, stratify=y
        )
        
        # Scale features
        X_train_scaled = self.scaler.fit_transform(X_train)
        X_test_scaled = self.scaler.transform(X_test)
        
        # Train ensemble of models
        models = {
            'random_forest': RandomForestClassifier(
                n_estimators=200, max_depth=10, random_state=42, n_jobs=-1
            ),
            'xgboost': xgb.XGBClassifier(
                n_estimators=200, max_depth=6, learning_rate=0.1, random_state=42
            ),
            'lightgbm': lgb.LGBMClassifier(
                n_estimators=200, max_depth=6, learning_rate=0.1, random_state=42
            ),
            'gradient_boosting': GradientBoostingClassifier(
                n_estimators=200, max_depth=6, learning_rate=0.1, random_state=42
            )
        }
        
        results = {}
        trained_models = []
        
        for name, model in models.items():
            print(f"  Training {name}...")
            model.fit(X_train_scaled, y_train)
            y_pred = model.predict(X_test_scaled)
            y_prob = model.predict_proba(X_test_scaled)[:, 1]
            
            results[name] = {
                'accuracy': accuracy_score(y_test, y_pred),
                'precision': precision_score(y_test, y_pred),
                'recall': recall_score(y_test, y_pred),
                'f1': f1_score(y_test, y_pred),
                'auc': roc_auc_score(y_test, y_prob)
            }
            trained_models.append((name, model))
            
            print(f"    AUC: {results[name]['auc']:.3f}, F1: {results[name]['f1']:.3f}")
        
        # Create voting ensemble
        from sklearn.ensemble import VotingClassifier
        ensemble = VotingClassifier(
            estimators=[(name, model) for name, model in trained_models],
            voting='soft'
        )
        ensemble.fit(X_train_scaled, y_train)
        
        # Evaluate ensemble
        y_pred_ensemble = ensemble.predict(X_test_scaled)
        y_prob_ensemble = ensemble.predict_proba(X_test_scaled)[:, 1]
        
        ensemble_results = {
            'accuracy': accuracy_score(y_test, y_pred_ensemble),
            'precision': precision_score(y_test, y_pred_ensemble),
            'recall': recall_score(y_test, y_pred_ensemble),
            'f1': f1_score(y_test, y_pred_ensemble),
            'auc': roc_auc_score(y_test, y_prob_ensemble)
        }
        
        print(f"\n✅ Ensemble Model Results:")
        print(f"  Accuracy: {ensemble_results['accuracy']:.3f}")
        print(f"  Precision: {ensemble_results['precision']:.3f}")
        print(f"  Recall: {ensemble_results['recall']:.3f}")
        print(f"  F1 Score: {ensemble_results['f1']:.3f}")
        print(f"  AUC: {ensemble_results['auc']:.3f}")
        
        # Feature importance
        rf_model = ensemble.estimators_[0]
        self.feature_importance = pd.DataFrame({
            'feature': self.feature_columns,
            'importance': rf_model.feature_importances_
        }).sort_values('importance', ascending=False)
        
        print("\n🔑 Top 10 Most Important Features:")
        print(self.feature_importance.head(10))
        
        # Save model and artifacts
        self.model = ensemble
        joblib.dump(ensemble, 'models/churn_ensemble.pkl')
        joblib.dump(self.scaler, 'models/scaler.pkl')
        joblib.dump(self.feature_columns, 'models/feature_columns.pkl')
        self.feature_importance.to_csv('models/feature_importance.csv', index=False)
        
        return ensemble_results
    
    def predict_churn(self, user_data):
        """
        Predict churn probability for a single user
        """
        if self.model is None:
            self.model = joblib.load('models/churn_ensemble.pkl')
            self.scaler = joblib.load('models/scaler.pkl')
            self.feature_columns = joblib.load('models/feature_columns.pkl')
        
        # Prepare features
        features = []
        for col in self.feature_columns:
            if col in user_data:
                features.append(user_data[col])
            else:
                features.append(0)
        
        features = np.array(features).reshape(1, -1)
        features_scaled = self.scaler.transform(features)
        
        # Predict
        probability = self.model.predict_proba(features_scaled)[0][1]
        
        # Determine risk level based on probability
        if probability >= 0.7:
            risk_level = 'critical'
            urgency = 'immediate'
        elif probability >= 0.5:
            risk_level = 'high'
            urgency = 'today'
        elif probability >= 0.3:
            risk_level = 'medium'
            urgency = 'this_week'
        else:
            risk_level = 'low'
            urgency = 'monitor'
        
        # Calculate days until likely churn
        days_until_churn = self.predict_days_until_churn(user_data, probability)
        
        # Identify top risk factors
        risk_factors = self.identify_risk_factors(user_data)
        
        # Get personalized offer
        offer = self.generate_personalized_offer(user_data, risk_level)
        
        return {
            'user_id': user_data.get('user_id'),
            'churn_probability': float(probability),
            'risk_level': risk_level,
            'urgency': urgency,
            'days_until_churn': days_until_churn,
            'risk_factors': risk_factors,
            'recommended_offer': offer,
            'next_best_action': self.get_next_best_action(risk_level, risk_factors)
        }
    
    def predict_days_until_churn(self, user_data, probability):
        """
        Predict how many days until customer churns
        """
        if probability < 0.3:
            return 90  # Low risk, 3 months
        
        last_purchase = user_data.get('days_since_last_order', 0)
        avg_purchase_window = user_data.get('avg_days_between_purchases', 30)
        
        if last_purchase > avg_purchase_window * 2:
            return 7  # Very soon
        elif last_purchase > avg_purchase_window * 1.5:
            return 14  # Within 2 weeks
        elif last_purchase > avg_purchase_window:
            return 30  # Within a month
        
        return 45
    
    def identify_risk_factors(self, user_data):
        """
        Identify specific reasons why customer is at risk
        """
        factors = []
        
        # Check purchase recency
        if user_data.get('days_since_last_order', 0) > user_data.get('avg_days_between_purchases', 30) * 1.5:
            factors.append({
                'factor': 'purchase_inactivity',
                'description': f"No purchase in {user_data['days_since_last_order']} days",
                'severity': 'high',
                'action': 'Send re-engagement offer with reminder of favorite products'
            })
        
        # Check engagement drop
        if user_data.get('days_since_last_activity', 0) > 14:
            factors.append({
                'factor': 'engagement_drop',
                'description': "Hasn't visited the site in 2+ weeks",
                'severity': 'high',
                'action': 'Send what\'s new email with personalized recommendations'
            })
        
        # Check email engagement
        if user_data.get('email_open_rate', 0.5) < 0.2:
            factors.append({
                'factor': 'email_disengagement',
                'description': "Not opening marketing emails",
                'severity': 'medium',
                'action': 'Try different subject lines or channel (SMS/push)'
            })
        
        # Check browsing without purchase
        if user_data.get('cart_adds', 0) > 2 and user_data.get('order_count', 0) == 0:
            factors.append({
                'factor': 'cart_abandonment',
                'description': "Added items to cart but never purchased",
                'severity': 'high',
                'action': 'Send cart recovery email with small incentive'
            })
        
        # Check support issues
        if user_data.get('support_tickets', 0) > 2 and user_data.get('avg_rating', 5) < 3:
            factors.append({
                'factor': 'support_issues',
                'description': "Had multiple support issues with low ratings",
                'severity': 'critical',
                'action': 'Reach out personally to resolve issues'
            })
        
        return factors
    
    def generate_personalized_offer(self, user_data, risk_level):
        """
        Generate personalized offer based on user behavior and risk level
        """
        # Base discount by risk level
        discount_map = {
            'critical': 30,
            'high': 25,
            'medium': 20,
            'low': 15
        }
        
        discount = discount_map.get(risk_level, 20)
        
        # Adjust based on customer value
        if user_data.get('total_spent', 0) > 1000:
            discount += 10  # VIP customers get more
        
        # Adjust based on recency
        if user_data.get('days_since_last_order', 0) > 60:
            discount += 5  # Win-back bonus
        
        # Determine offer type based on behavior
        if user_data.get('cart_adds', 0) > 0 and user_data.get('order_count', 0) == 0:
            offer_type = 'cart_recovery'
            message = "Complete your purchase with special discount"
        elif user_data.get('product_views', 0) > 10:
            offer_type = 'product_interest'
            message = "Products you viewed are now on sale"
        elif user_data.get('wishlist_items', 0) > 0:
            offer_type = 'wishlist'
            message = "Items in your wishlist are now available"
        else:
            offer_type = 'general'
            message = "Special welcome-back offer"
        
        return {
            'type': offer_type,
            'discount_percent': min(discount, 40),  # Cap at 40%
            'discount_code': f'WELCOME{user_data.get("user_id", "")}{discount}',
            'free_shipping': user_data.get('total_spent', 0) > 500,
            'expires_in_hours': 72 if risk_level == 'critical' else 168,
            'personalized_message': message,
            'recommended_products': self.get_recommended_products(user_data)
        }
    
    def get_recommended_products(self, user_data):
        """
        Get product recommendations based on user history
        """
        connection = mysql.connector.connect(**self.db_config)
        cursor = connection.cursor(dictionary=True)
        
        query = """
        SELECT 
            p.id, p.name, p.base_price, p.sale_price,
            c.name as category_name,
            (SELECT AVG(rating) FROM customer_feedback 
             WHERE feedbackable_type = 'App\\Models\\Product' 
             AND feedbackable_id = p.id) as avg_rating
        FROM products p
        LEFT JOIN product_categories pc ON p.id = pc.product_id
        LEFT JOIN categories c ON pc.category_id = c.id
        WHERE p.is_active = 1
        AND p.id IN (
            SELECT DISTINCT product_id 
            FROM customer_events 
            WHERE user_id = %s 
            AND event_type = 'product_view'
            AND occurred_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
        )
        ORDER BY RAND()
        LIMIT 3
        """
        
        cursor.execute(query, (user_data.get('user_id'),))
        products = cursor.fetchall()
        cursor.close()
        connection.close()
        
        return products
    
    def get_next_best_action(self, risk_level, risk_factors):
        """
        Determine the next best action for this customer
        """
        action_map = {
            'critical': {
                'channel': 'email_sms',
                'timing': 'immediate',
                'action': 'send_urgent_retention_offer',
                'priority': 1
            },
            'high': {
                'channel': 'email',
                'timing': 'within_24h',
                'action': 'send_reengagement_campaign',
                'priority': 2
            },
            'medium': {
                'channel': 'email',
                'timing': 'within_3_days',
                'action': 'send_nurture_campaign',
                'priority': 3
            },
            'low': {
                'channel': 'monitor',
                'timing': 'weekly',
                'action': 'add_to_monitoring',
                'priority': 4
            }
        }
        
        base_action = action_map.get(risk_level, action_map['low'])
        
        # Customize based on risk factors
        if risk_factors and risk_factors[0]['factor'] == 'cart_abandonment':
            base_action['action'] = 'send_cart_recovery'
            base_action['channel'] = 'email_push'
        
        return base_action


# ml_service/fastapi_app.py
from fastapi import FastAPI, HTTPException, BackgroundTasks
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import List, Optional, Dict
import joblib
import pandas as pd
from datetime import datetime
import mysql.connector
from churn_model import ChurnPredictionModel
import schedule
import time
import threading

app = FastAPI(title="Churn Prediction & Re-engagement API")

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
model = ChurnPredictionModel(db_config)

# Request/Response models
class UserFeatures(BaseModel):
    user_id: int
    tenure_days: int
    order_count: int
    total_spent: float
    avg_order_value: float
    days_since_last_order: int
    product_views: int
    page_views: int
    searches: int
    filter_uses: int
    cart_adds: int
    emails_opened: int
    emails_sent: int
    wishlist_items: int
    support_tickets: int
    avg_rating: Optional[float]
    avg_days_between_purchases: float

class ChurnPredictionResponse(BaseModel):
    user_id: int
    churn_probability: float
    risk_level: str
    urgency: str
    days_until_churn: int
    risk_factors: List[Dict]
    recommended_offer: Dict
    next_best_action: Dict

class BatchPredictionRequest(BaseModel):
    user_ids: Optional[List[int]] = None
    segment_id: Optional[int] = None

class CampaignTrigger(BaseModel):
    campaign_id: int
    user_id: int
    channel: str
    content: Dict

# API Endpoints
@app.on_event("startup")
async def startup_event():
    """Load model on startup"""
    try:
        model.model = joblib.load('models/churn_ensemble.pkl')
        model.scaler = joblib.load('models/scaler.pkl')
        model.feature_columns = joblib.load('models/feature_columns.pkl')
        print("✅ Model loaded successfully")
    except:
        print("⚠️ No trained model found. Please train first.")

@app.post("/api/predict/churn", response_model=ChurnPredictionResponse)
async def predict_churn(user_data: UserFeatures):
    """
    Predict churn probability for a single user
    """
    try:
        # Convert to dict
        user_dict = user_data.dict()
        
        # Get prediction
        prediction = model.predict_churn(user_dict)
        
        # Store in database
        connection = mysql.connector.connect(**db_config)
        cursor = connection.cursor()
        
        cursor.execute("""
            INSERT INTO predictive_scores 
            (user_id, churn_probability, churn_risk_level, model_version, 
             features_used, calculated_at, expires_at)
            VALUES (%s, %s, %s, %s, %s, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY))
            ON DUPLICATE KEY UPDATE
                churn_probability = VALUES(churn_probability),
                churn_risk_level = VALUES(churn_risk_level),
                features_used = VALUES(features_used),
                calculated_at = VALUES(calculated_at)
        """, (
            prediction['user_id'],
            prediction['churn_probability'],
            prediction['risk_level'],
            'v1.0',
            json.dumps(prediction['risk_factors'])
        ))
        
        connection.commit()
        cursor.close()
        connection.close()
        
        return prediction
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/api/batch/predict")
async def batch_predict(background_tasks: BackgroundTasks, request: BatchPredictionRequest):
    """
    Batch process users for churn prediction
    """
    background_tasks.add_task(run_batch_prediction, request.user_ids, request.segment_id)
    return {"message": "Batch prediction started", "status": "processing"}

@app.get("/api/risk-segments")
async def get_risk_segments():
    """
    Get current risk segment distribution
    """
    connection = mysql.connector.connect(**db_config)
    cursor = connection.cursor(dictionary=True)
    
    cursor.execute("""
        SELECT 
            churn_risk_level as risk_level,
            COUNT(*) as customer_count,
            AVG(churn_probability) as avg_probability,
            MIN(calculated_at) as earliest_prediction,
            MAX(calculated_at) as latest_prediction
        FROM predictive_scores
        WHERE calculated_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)
        GROUP BY churn_risk_level
        ORDER BY 
            CASE churn_risk_level
                WHEN 'critical' THEN 1
                WHEN 'high' THEN 2
                WHEN 'medium' THEN 3
                WHEN 'low' THEN 4
            END
    """)
    
    segments = cursor.fetchall()
    
    # Get total customers
    cursor.execute("SELECT COUNT(*) as total FROM users")
    total = cursor.fetchone()['total']
    
    cursor.close()
    connection.close()
    
    return {
        'total_customers': total,
        'segments': segments,
        'timestamp': datetime.now()
    }

@app.post("/api/trigger-campaign")
async def trigger_campaign(campaign: CampaignTrigger):
    """
    Trigger a re-engagement campaign for a user
    """
    try:
        connection = mysql.connector.connect(**db_config)
        cursor = connection.cursor()
        
        # Create campaign execution
        cursor.execute("""
            INSERT INTO campaign_executions 
            (campaign_id, user_id, channel, content, status, sent_at, execution_key)
            VALUES (%s, %s, %s, %s, 'sent', NOW, CONCAT(%s, '_', %s, '_', UNIX_TIMESTAMP()))
        """, (
            campaign.campaign_id,
            campaign.user_id,
            campaign.channel,
            json.dumps(campaign.content),
            campaign.campaign_id,
            campaign.user_id
        ))
        
        connection.commit()
        cursor.close()
        connection.close()
        
        return {"success": True, "message": "Campaign triggered"}
        
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/api/campaign-performance")
async def get_campaign_performance(days: int = 30):
    """
    Get performance metrics for re-engagement campaigns
    """
    connection = mysql.connector.connect(**db_config)
    cursor = connection.cursor(dictionary=True)
    
    cursor.execute("""
        SELECT 
            c.name as campaign_name,
            c.type,
            COUNT(ce.id) as total_sent,
            SUM(CASE WHEN ce.opened_at IS NOT NULL THEN 1 ELSE 0 END) as opened,
            SUM(CASE WHEN ce.clicked_at IS NOT NULL THEN 1 ELSE 0 END) as clicked,
            SUM(CASE WHEN ce.converted_at IS NOT NULL THEN 1 ELSE 0 END) as converted,
            AVG(CASE WHEN ce.converted_at IS NOT NULL THEN ce.conversion_value ELSE NULL END) as avg_conversion_value,
            COUNT(DISTINCT ce.user_id) as unique_users
        FROM campaigns c
        LEFT JOIN campaign_executions ce ON c.id = ce.campaign_id
        WHERE ce.sent_at >= DATE_SUB(NOW(), INTERVAL %s DAY)
        GROUP BY c.id, c.name, c.type
    """, (days,))
    
    performance = cursor.fetchall()
    cursor.close()
    connection.close()
    
    return {"campaigns": performance, "period_days": days}

def run_batch_prediction(user_ids=None, segment_id=None):
    """
    Background task for batch prediction
    """
    connection = mysql.connector.connect(**db_config)
    cursor = connection.cursor(dictionary=True)
    
    # Build query based on parameters
    query = """
    SELECT 
        u.id as user_id,
        DATEDIFF(NOW(), u.created_at) as tenure_days,
        COUNT(DISTINCT o.id) as order_count,
        COALESCE(SUM(o.total_cost), 0) as total_spent,
        COALESCE(AVG(o.total_cost), 0) as avg_order_value,
        DATEDIFF(NOW(), COALESCE(MAX(o.created_at), u.created_at)) as days_since_last_order,
        COALESCE(SUM(CASE WHEN ce.event_type = 'product_view' THEN 1 ELSE 0 END), 0) as product_views,
        COALESCE(SUM(CASE WHEN ce.event_type = 'page_view' THEN 1 ELSE 0 END), 0) as page_views,
        COALESCE(SUM(CASE WHEN ce.event_type = 'search' THEN 1 ELSE 0 END), 0) as searches,
        COALESCE(SUM(CASE WHEN ce.event_type = 'filter_use' THEN 1 ELSE 0 END), 0) as filter_uses,
        COALESCE(SUM(CASE WHEN ce.event_type = 'cart' AND ce.event_name = 'add' THEN 1 ELSE 0 END), 0) as cart_adds,
        COALESCE(COUNT(DISTINCT el.id), 0) as emails_sent,
        COALESCE(SUM(CASE WHEN el.opened_at IS NOT NULL THEN 1 ELSE 0 END), 0) as emails_opened,
        COALESCE(COUNT(DISTINCT w.id), 0) as wishlist_items,
        COALESCE(COUNT(DISTINCT st.id), 0) as support_tickets,
        COALESCE(AVG(cf.rating), 0) as avg_rating,
        CASE 
            WHEN COUNT(o.id) > 1 THEN 
                DATEDIFF(MAX(o.created_at), MIN(o.created_at)) / (COUNT(o.id) - 1)
            ELSE 30 
        END as avg_days_between_purchases
    FROM users u
    LEFT JOIN orders o ON u.id = o.user_id
    LEFT JOIN customer_events ce ON u.id = ce.user_id
    LEFT JOIN email_logs el ON u.id = el.user_id
    LEFT JOIN wishlists w ON u.id = w.user_id
    LEFT JOIN support_tickets st ON u.id = st.user_id
    LEFT JOIN customer_feedback cf ON u.id = cf.user_id
    """
    
    if user_ids:
        query += f" WHERE u.id IN ({','.join(map(str, user_ids))})"
    elif segment_id:
        query += f" WHERE u.id IN (SELECT user_id FROM segment_customers WHERE segment_id = {segment_id})"
    
    query += " GROUP BY u.id"
    
    cursor.execute(query)
    users = cursor.fetchall()
    cursor.close()
    connection.close()
    
    print(f"🔄 Processing {len(users)} users...")
    
    # Predict for each user
    for user in users:
        try:
            prediction = model.predict_churn(user)
            
            # Store in database
            conn = mysql.connector.connect(**db_config)
            cur = conn.cursor()
            cur.execute("""
                INSERT INTO predictive_scores 
                (user_id, churn_probability, churn_risk_level, model_version, 
                 features_used, calculated_at, expires_at)
                VALUES (%s, %s, %s, %s, %s, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY))
                ON DUPLICATE KEY UPDATE
                    churn_probability = VALUES(churn_probability),
                    churn_risk_level = VALUES(churn_risk_level),
                    features_used = VALUES(features_used),
                    calculated_at = VALUES(calculated_at)
            """, (
                user['user_id'],
                prediction['churn_probability'],
                prediction['risk_level'],
                'v1.0',
                json.dumps(prediction['risk_factors'])
            ))
            conn.commit()
            cur.close()
            conn.close()
            
        except Exception as e:
            print(f"Error processing user {user['user_id']}: {str(e)}")
    
    print("✅ Batch prediction complete")

# Schedule daily batch prediction
def run_daily_batch():
    """Run batch prediction daily at 2 AM"""
    schedule.every().day.at("02:00").do(run_batch_prediction)
    
    while True:
        schedule.run_pending()
        time.sleep(60)

# Start scheduler in background thread
threading.Thread(target=run_daily_batch, daemon=True).start()