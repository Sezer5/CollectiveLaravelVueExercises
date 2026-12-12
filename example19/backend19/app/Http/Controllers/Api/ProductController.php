<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Resources\ProductResource;
use App\Models\Brand;
use App\Models\Category;
use App\Models\Color;
use App\Models\Product;
use App\Models\Size;
use Illuminate\Http\Request;

class ProductController extends Controller
{
    public function products()
    {
        return ProductResource::collection(
            Product::with(['brand', 'category', 'colors', 'sizes'])->latest()->get()
        )->additional([
            'brands' => Brand::has('products')->latest()->get(),
            'categories' => Category::has('products')->latest()->get(),
            'colors' => Color::has('products')->latest()->get(),
            'sizes' => Size::has('products')->latest()->get(),
        ]);
    }

    public function getProductsByBrand(Brand $brand)
    {
        return ProductResource::collection(
            $brand->products()->with(['brand', 'category', 'colors', 'sizes'])->latest()->get()
        )->additional([
            'brands' => Brand::has('products')->latest()->get(),
            'categories' => Category::has('products')->latest()->get(),
            'colors' => Color::has('products')->latest()->get(),
            'sizes' => Size::has('products')->latest()->get(),
        ]);
    }

    public function getProductsByCategory(Category $category)
    {
        return ProductResource::collection(
            $category->products()->with(['brand', 'category', 'colors', 'sizes'])->latest()->get()
        )->additional([
            'brands' => Brand::has('products')->latest()->get(),
            'categories' => Category::has('products')->latest()->get(),
            'colors' => Color::has('products')->latest()->get(),
            'sizes' => Size::has('products')->latest()->get(),
        ]);
    }

    public function getProductsByColor(Color $color)
    {
        return ProductResource::collection(
            $color->products()->with(['brand', 'category', 'colors', 'sizes'])->latest()->get()
        )->additional([
            'brands' => Brand::has('products')->latest()->get(),
            'categories' => Category::has('products')->latest()->get(),
            'colors' => Color::has('products')->latest()->get(),
            'sizes' => Size::has('products')->latest()->get(),
        ]);
    }

    public function getProductsBySize(Size $size)
    {
        return ProductResource::collection(
            $size->products()->with(['brand', 'category', 'colors', 'sizes'])->latest()->get()
        )->additional([
            'brands' => Brand::has('products')->latest()->get(),
            'categories' => Category::has('products')->latest()->get(),
            'colors' => Color::has('products')->latest()->get(),
            'sizes' => Size::has('products')->latest()->get(),
        ]);
    }

    public function getProductsByTerm($term)
    {
        return ProductResource::collection(
            Product::where('name', 'LIKE', '%' . $term . '%')->with(['brand', 'category', 'colors', 'sizes'])->latest()->get()
        )->additional([
            'brands' => Brand::has('products')->latest()->get(),
            'categories' => Category::has('products')->latest()->get(),
            'colors' => Color::has('products')->latest()->get(),
            'sizes' => Size::has('products')->latest()->get(),
        ]);
    }

    public function getProductDetail(Product $product)
    {
        return ProductResource::make(
            $product->load(['brand', 'category', 'colors', 'sizes'])->latest()->get()
        );
    }
}
