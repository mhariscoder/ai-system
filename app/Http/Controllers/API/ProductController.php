<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\Category;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Str;

class ProductController extends Controller
{
    /**
     * Get all products (with filters for customers)
     */
    public function index(Request $request)
    {
        $query = Product::with(['categories', 'vendor'])
            ->where('is_active', true);

        // Apply filters
        if ($request->has('category')) {
            $query->whereHas('categories', function ($q) use ($request) {
                $q->where('slug', $request->category);
            });
        }

        if ($request->has('min_price')) {
            $query->where('base_price', '>=', $request->min_price);
        }

        if ($request->has('max_price')) {
            $query->where('base_price', '<=', $request->max_price);
        }

        if ($request->has('search')) {
            $query->where(function ($q) use ($request) {
                $q->where('name', 'like', '%' . $request->search . '%')
                    ->orWhere('description', 'like', '%' . $request->search . '%');
            });
        }

        if ($request->has('featured')) {
            $query->where('is_featured', true);
        }

        // Sorting
        $sortBy = $request->get('sort_by', 'created_at');
        $sortOrder = $request->get('sort_order', 'desc');
        
        if (in_array($sortBy, ['name', 'base_price', 'created_at'])) {
            $query->orderBy($sortBy, $sortOrder);
        }

        $products = $query->paginate($request->get('per_page', 15));

        return $this->successResponse($products);
    }

    /**
     * Get single product
     */
    public function show($id)
    {
        $product = Product::with(['categories', 'variations', 'vendor'])
            ->where('is_active', true)
            ->findOrFail($id);

        // Increment view count if you have tracking
        // ProductView::create([...]);

        return $this->successResponse($product);
    }

    /**
     * Get vendor's own products (Vendor only)
     */
    public function vendorProducts(Request $request)
    {
        $user = $request->user();
        
        $query = Product::with('categories')
            ->where('vendor_id', $user->id);

        if ($request->has('is_active')) {
            $query->where('is_active', $request->boolean('is_active'));
        }

        $products = $query->paginate($request->get('per_page', 15));

        return $this->successResponse($products);
    }

    /**
     * Create product (Vendor only)
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'description' => 'required|string',
            'short_description' => 'sometimes|string|max:500',
            'base_price' => 'required|numeric|min:0',
            'sale_price' => 'sometimes|numeric|min:0|lt:base_price',
            'sku' => 'required|string|unique:products',
            'stock_quantity' => 'required|integer|min:0',
            'manage_stock' => 'boolean',
            'categories' => 'sometimes|array',
            'categories.*' => 'exists:categories,id',
            'brand' => 'sometimes|string',
            'weight' => 'sometimes|numeric|min:0',
            'images' => 'sometimes|array',
            'images.*' => 'image|mimes:jpeg,png,jpg|max:2048',
            'is_featured' => 'boolean',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $product = Product::create([
            'vendor_id' => $request->user()->id,
            'name' => $request->name,
            'slug' => Str::slug($request->name) . '-' . uniqid(),
            'description' => $request->description,
            'short_description' => $request->short_description,
            'base_price' => $request->base_price,
            'sale_price' => $request->sale_price,
            'sku' => $request->sku,
            'stock_quantity' => $request->stock_quantity,
            'manage_stock' => $request->manage_stock ?? true,
            'is_active' => $request->is_active ?? true,
            'is_featured' => $request->is_featured ?? false,
            'brand' => $request->brand,
            'weight' => $request->weight,
            'currency' => 'USD',
        ]);

        // Attach categories
        if ($request->has('categories')) {
            $product->categories()->attach($request->categories);
        }

        // Upload images
        if ($request->hasFile('images')) {
            foreach ($request->file('images') as $image) {
                $product->addMedia($image)->toMediaCollection('product_images');
            }
        }

        return $this->successResponse(
            $product->load('categories', 'media'),
            'Product created successfully',
            201
        );
    }

    /**
     * Update product (Vendor only)
     */
    public function update(Request $request, $id)
    {
        $product = Product::where('vendor_id', $request->user()->id)
            ->findOrFail($id);

        $validator = Validator::make($request->all(), [
            'name' => 'sometimes|string|max:255',
            'description' => 'sometimes|string',
            'short_description' => 'sometimes|string|max:500',
            'base_price' => 'sometimes|numeric|min:0',
            'sale_price' => 'sometimes|numeric|min:0|lt:base_price',
            'sku' => 'sometimes|string|unique:products,sku,' . $id,
            'stock_quantity' => 'sometimes|integer|min:0',
            'is_active' => 'sometimes|boolean',
            'is_featured' => 'sometimes|boolean',
            'categories' => 'sometimes|array',
            'categories.*' => 'exists:categories,id',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $product->update($request->only([
            'name', 'description', 'short_description', 'base_price',
            'sale_price', 'sku', 'stock_quantity', 'is_active', 'is_featured'
        ]));

        if ($request->has('slug')) {
            $product->slug = Str::slug($request->slug);
            $product->save();
        }

        // Sync categories
        if ($request->has('categories')) {
            $product->categories()->sync($request->categories);
        }

        return $this->successResponse(
            $product->load('categories'),
            'Product updated successfully'
        );
    }

    /**
     * Delete product (Vendor only)
     */
    public function destroy(Request $request, $id)
    {
        $product = Product::where('vendor_id', $request->user()->id)
            ->findOrFail($id);

        $product->delete();

        return $this->successResponse(null, 'Product deleted successfully');
    }

    /**
     * Upload product images (Vendor only)
     */
    public function uploadImages(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'images' => 'required|array',
            'images.*' => 'required|image|mimes:jpeg,png,jpg|max:2048',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $product = Product::where('vendor_id', $request->user()->id)
            ->findOrFail($id);

        $uploadedImages = [];

        foreach ($request->file('images') as $image) {
            $media = $product->addMedia($image)->toMediaCollection('product_images');
            $uploadedImages[] = [
                'id' => $media->id,
                'url' => $media->getUrl(),
            ];
        }

        return $this->successResponse([
            'images' => $uploadedImages
        ], 'Images uploaded successfully');
    }

    /**
     * Delete product image (Vendor only)
     */
    public function deleteImage(Request $request, $id, $imageId)
    {
        $product = Product::where('vendor_id', $request->user()->id)
            ->findOrFail($id);

        $media = $product->media()->findOrFail($imageId);
        $media->delete();

        return $this->successResponse(null, 'Image deleted successfully');
    }
}