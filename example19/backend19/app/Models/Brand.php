<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Override;

class Brand extends Model
{
    protected $fillable = ['name', 'slug'];

    public function products()
    {
        return $this->hasMany(Product::class);
    }

    #[Override]
    public function getRouteKeyName()
    {
        return "slug";
    }
}
