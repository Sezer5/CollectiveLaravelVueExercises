<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Color>
 */
class ColorFactory extends Factory
{
    public function definition(): array
    {
        $colors = [
            'Siyah',
            'Beyaz',
            'Kırmızı',
            'Mavi',
            'Yeşil',
            'Sarı',
            'Lacivert',
            'Gri',
            'Turuncu',
            'Mor',
        ];

        $name = fake()->unique()->randomElement($colors);

        return [
            'name' => $name,
            'slug' => Str::slug($name),
        ];
    }
}
