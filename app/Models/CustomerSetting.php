<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CustomerSetting extends Model
{
    protected $table = 'customer_settings';

    protected $fillable = [
        'user_id',
        'marketing_emails',
        'marketing_sms',
        'push_notifications',
        'notification_frequency',
        'preferred_categories',
        'preferred_brands',
        'price_range_min',
        'price_range_max',
        'preferred_contact_time',
        'dark_mode',
        'newsletter_subscribed',
    ];

    protected $casts = [
        'marketing_emails' => 'boolean',
        'marketing_sms' => 'boolean',
        'push_notifications' => 'boolean',
        'dark_mode' => 'boolean',
        'newsletter_subscribed' => 'boolean',
        'preferred_categories' => 'array',
        'preferred_brands' => 'array',
        'price_range_min' => 'decimal:2',
        'price_range_max' => 'decimal:2',
        'preferred_contact_time' => 'datetime:H:i',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }
}