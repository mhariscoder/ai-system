<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Spatie\MediaLibrary\HasMedia;
use Spatie\MediaLibrary\InteractsWithMedia;

class Product extends Model implements HasMedia
{
    use SoftDeletes, InteractsWithMedia;

    protected $table = 'products';

    protected $fillable = [
        'vendor_id',
        'platform_id',
        'platform_category_id',
        'name',
        'slug',
        'type',
        'description',
        'short_description',
        'image',
        'base_price',
        'sale_price',
        'sku',
        'stock_quantity',
        'manage_stock',
        'is_active',
        'is_featured',
        'is_virtual',
        'weight',
        'length',
        'width',
        'height',
        'meta_title',
        'meta_description',
        'meta_keywords',
        'type_name',
        'brand',
        'model_number',
        'variant_count',
        'currency',
        'options',
        'techniques',
        'files',
        'dimensions',
        'is_discontinued',
        'origin_country',
    ];

    protected $casts = [
        'base_price' => 'decimal:2',
        'sale_price' => 'decimal:2',
        'stock_quantity' => 'integer',
        'manage_stock' => 'boolean',
        'is_active' => 'boolean',
        'is_featured' => 'boolean',
        'is_virtual' => 'boolean',
        'is_discontinued' => 'boolean',
        'meta_title' => 'array',
        'meta_description' => 'array',
        'meta_keywords' => 'array',
        'options' => 'array',
        'techniques' => 'array',
        'files' => 'array',
        'dimensions' => 'array',
        'weight' => 'decimal:2',
        'length' => 'decimal:2',
        'width' => 'decimal:2',
        'height' => 'decimal:2',
    ];

    public function vendor()
    {
        return $this->belongsTo(User::class, 'vendor_id');
    }

    public function categories()
    {
        return $this->belongsToMany(Category::class, 'product_categories');
    }

    public function variations()
    {
        return $this->hasMany(ProductVariation::class);
    }

    public function orderItems()
    {
        return $this->hasMany(OrderItem::class);
    }

    public function wishlists()
    {
        return $this->hasMany(Wishlist::class);
    }

    public function getFinalPriceAttribute()
    {
        return $this->sale_price ?? $this->base_price;
    }

    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    public function scopeInStock($query)
    {
        return $query->where('stock_quantity', '>', 0);
    }

    public function registerMediaCollections(): void
    {
        $this->addMediaCollection('product_images')
            ->acceptsMimeTypes(['image/jpeg', 'image/png', 'image/webp']);
        
        $this->addMediaCollection('product_files')
            ->acceptsMimeTypes(['application/pdf', 'application/zip']);
    }
}