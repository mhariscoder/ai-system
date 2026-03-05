<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Variation extends Model
{
    use SoftDeletes;

    protected $table = 'variations';

    protected $fillable = [
        'product_id',
        'platform_id',
        'name',
        'sku',
        'price',
        'size',
        'color',
        'color_code',
        'color_code2',
        'availability_regions',
        'availability_status',
        'material',
        'stock_quantity',
        'slug',
        'description',
        'is_active',
        'sort_order',
    ];

    protected $casts = [
        'price' => 'decimal:2',
        'stock_quantity' => 'integer',
        'is_active' => 'boolean',
        'sort_order' => 'integer',
        'availability_regions' => 'array',
        'availability_status' => 'array',
        'material' => 'array',
    ];

    public function product()
    {
        return $this->belongsTo(Product::class);
    }

    public function options()
    {
        return $this->hasMany(VariationOption::class);
    }
}