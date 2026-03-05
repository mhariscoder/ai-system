<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Order extends Model
{
    protected $table = 'orders';

    protected $fillable = [
        'user_id',
        'is_guest',
        'external_id',
        'payment_intent_id',
        'printful_order_id',
        'customer_name',
        'customer_email',
        'customer_phone',
        'address',
        'city',
        'state_code',
        'country_code',
        'zip',
        'subtotal',
        'shipping_cost',
        'total_cost',
        'status',
        'items_payload',
        'response',
        'status_code',
    ];

    protected $casts = [
        'is_guest' => 'boolean',
        'subtotal' => 'decimal:2',
        'shipping_cost' => 'decimal:2',
        'total_cost' => 'decimal:2',
        'items_payload' => 'array',
        'response' => 'array',
        'status_code' => 'integer',
    ];

    const STATUS_PENDING = 'pending';
    const STATUS_PROCESSING = 'processing';
    const STATUS_COMPLETED = 'completed';
    const STATUS_CANCELLED = 'cancelled';
    const STATUS_REFUNDED = 'refunded';
    const STATUS_FAILED = 'failed';

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function items()
    {
        return $this->hasMany(OrderItem::class);
    }

    public function transaction()
    {
        return $this->hasOne(Transaction::class);
    }
}