<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Category;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class CategoryController extends Controller
{
    /**
     * Get all categories
     */
    public function index(Request $request)
    {
        $query = Category::where('is_active', true)
            ->with('children');

        if ($request->has('parent_only')) {
            $query->whereNull('parent_id');
        }

        $categories = $query->orderBy('catalog_position', 'asc')
            ->orderBy('name', 'asc')
            ->get();

        return $this->successResponse($categories);
    }

    /**
     * Get single category
     */
    public function show($slug)
    {
        $category = Category::where('slug', $slug)
            ->where('is_active', true)
            ->with('children')
            ->firstOrFail();

        return $this->successResponse($category);
    }

    /**
     * Create category (Admin only)
     */
    public function store(Request $request)
    {
        $this->authorize('create categories');

        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'description' => 'required|string',
            'parent_id' => 'nullable|exists:categories,id',
            'catalog_position' => 'sometimes|integer',
            'image' => 'sometimes|image|mimes:jpeg,png,jpg|max:2048',
            'is_active' => 'boolean',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $category = Category::create([
            'name' => $request->name,
            'slug' => Str::slug($request->name),
            'description' => $request->description,
            'parent_id' => $request->parent_id,
            'catalog_position' => $request->catalog_position ?? 0,
            'is_active' => $request->is_active ?? true,
        ]);

        if ($request->hasFile('image')) {
            $category->addMedia($request->file('image'))
                ->toMediaCollection('category_image');
        }

        return $this->successResponse($category, 'Category created successfully', 201);
    }

    /**
     * Update category (Admin only)
     */
    public function update(Request $request, $id)
    {
        $this->authorize('edit categories');

        $category = Category::findOrFail($id);

        $validator = Validator::make($request->all(), [
            'name' => 'sometimes|string|max:255',
            'description' => 'sometimes|string',
            'parent_id' => 'nullable|exists:categories,id',
            'catalog_position' => 'sometimes|integer',
            'is_active' => 'sometimes|boolean',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        if ($request->has('name')) {
            $category->name = $request->name;
            $category->slug = Str::slug($request->name);
        }

        $category->fill($request->only([
            'description', 'parent_id', 'catalog_position', 'is_active'
        ]));

        $category->save();

        if ($request->hasFile('image')) {
            $category->clearMediaCollection('category_image');
            $category->addMedia($request->file('image'))
                ->toMediaCollection('category_image');
        }

        return $this->successResponse($category, 'Category updated successfully');
    }

    /**
     * Delete category (Admin only)
     */
    public function destroy($id)
    {
        $this->authorize('delete categories');

        $category = Category::findOrFail($id);
        
        // Check if category has products
        if ($category->products()->count() > 0) {
            return $this->errorResponse('Cannot delete category with associated products', 422);
        }

        $category->delete();

        return $this->successResponse(null, 'Category deleted successfully');
    }
}