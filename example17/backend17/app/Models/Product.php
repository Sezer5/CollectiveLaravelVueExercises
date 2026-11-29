<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Override;

class Product extends Model
{

    use HasFactory;

    protected $fillable = ['name', 'slug', 'quantity', 'category_id', 'price', 'thumbnail', 'description'];

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function colors()
    {
        return $this->belongsToMany(Color::class);
    }

    public function sizes()
    {
        return $this->belongsToMany(Size::class);
    }

    #[Override]
    public function getRouteKeyName()
    {
        return "slug";
    }
}
