<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Override;

class Size extends Model
{
    use HasFactory;

    protected $fillable = ['slug', 'name'];

    public function products()
    {
        return $this->belongsToMany(Product::class);
    }

    #[Override]
    public function getRouteKeyName()
    {
        return "slug";
    }
}
