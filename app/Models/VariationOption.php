<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class VariationOption extends Model
{
    protected $table = 'variation_options';

    protected $fillable = [
        'variation_id',
        'value',
        'slug',
        'color',
        'sort_order',
        'is_active',
    ];

    protected $casts = [
        'sort_order' => 'integer',
        'is_active' => 'boolean',
    ];

    public function variation()
    {
        return $this->belongsTo(Variation::class);
    }

    public function productVariations()
    {
        return $this->belongsToMany(ProductVariation::class, 'product_variation_options');
    }
}