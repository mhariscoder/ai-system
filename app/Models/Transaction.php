<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Transaction extends Model
{
    protected $table = 'transactions';

    protected $fillable = [
        'transaction_id',
        'user_id',
        'order_id',
        'amount',
        'currency',
        'payment_method',
        'status',
        'risk_score',
        'risk_level',
        'risk_factors',
        'ai_analysis',
        'ip_address',
        'user_agent',
        'device_fingerprint',
        'session_id',
        'country_code',
        'city',
        'latitude',
        'longitude',
        'transaction_date',
    ];

    protected $casts = [
        'amount' => 'decimal:2',
        'risk_score' => 'float',
        'risk_factors' => 'array',
        'ai_analysis' => 'array',
        'latitude' => 'decimal:8',
        'longitude' => 'decimal:11',
        'transaction_date' => 'datetime',
    ];

    const STATUS_PENDING = 'pending';
    const STATUS_COMPLETED = 'completed';
    const STATUS_FAILED = 'failed';
    const STATUS_REFUNDED = 'refunded';
    const STATUS_CHARGEBACK = 'chargeback';

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function order()
    {
        return $this->belongsTo(Order::class);
    }
}