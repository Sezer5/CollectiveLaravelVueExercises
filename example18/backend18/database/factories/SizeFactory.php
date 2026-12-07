<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Size>
 */
class SizeFactory extends Factory
{
    public function definition(): array
    {
        $sizes = ['XS', 'S', 'M', 'L', 'XL', 'XXL', '36', '38', '40', '42'];

        $name = fake()->unique()->randomElement($sizes);

        return [
            'name' => $name,
            'slug' => Str::slug($name),
        ];
    }
}
