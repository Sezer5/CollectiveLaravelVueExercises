<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Brand>
 */
class BrandFactory extends Factory
{
    public function definition(): array
    {
        $brands = [
            'Nike',
            'Adidas',
            'Puma',
            'Zara',
            'Mango',
            'LC Waikiki',
            'Mavi',
            'Koton',
            'Defacto',
            'Pull&Bear',
        ];

        $name = fake()->unique()->randomElement($brands);

        return [
            'name' => $name,
            'slug' => Str::slug($name),
        ];
    }
}
