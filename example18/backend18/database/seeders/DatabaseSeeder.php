<?php

namespace Database\Seeders;

use App\Models\Brand;
use App\Models\Category;
use App\Models\Color;
use App\Models\Product;
use App\Models\Role;
use App\Models\Size;
use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // Role::factory(3)->create();
        // User::factory(1)->create();
        // Color::factory()->count(8)->create();
        // Size::factory()->count(8)->create();
        // Category::factory()->count(8)->create();
        // Brand::factory()->count(8)->create();
        Product::factory()->count(13)->create();
    }
}
