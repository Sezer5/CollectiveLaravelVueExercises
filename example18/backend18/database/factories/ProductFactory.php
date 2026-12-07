<?php

namespace Database\Factories;

use App\Models\Brand;
use App\Models\Category;
use App\Models\Color;
use App\Models\Product;
use App\Models\Size;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Product>
 */
class ProductFactory extends Factory
{
    public function definition(): array
    {
        $products = [
            'Oversize Pamuklu Tişört',
            'Slim Fit Keten Gömlek',
            'Yüksek Bel Jean Pantolon',
            'Su İtici Mevsimlik Ceket',
            'Deri Bağcıklı Ayakkabı',
            'Minimalist Sırt Çantası',
            'Triko Bisiklet Yaka Kazak',
            'Klasik Kumaş Pantolon',
            'Kapüşonlu Sweatshirt',
            'Günlük Kanvas Ayakkabı',
        ];

        $name = fake()->randomElement($products);

        return [
            'name' => $name,
            'slug' => Str::slug($name) . '-' . fake()->unique()->numberBetween(1, 999999),
            'price' => fake()->randomFloat(2, 199.90, 4999.90),
            'quantity' => fake()->numberBetween(0, 100),
            'description' => fake()->paragraph(3),
            'thumbnail' => null,
            'category_id' => Category::inRandomOrder()->value('id') ?? Category::factory(),
            'brand_id' => Brand::inRandomOrder()->value('id') ?? Brand::factory(),
        ];
    }

    public function configure(): static
    {
        return $this->afterCreating(function (Product $product) {
            $colorIds = Color::inRandomOrder()
                ->limit(fake()->numberBetween(1, 3))
                ->pluck('id');

            if ($colorIds->isNotEmpty() && method_exists($product, 'colors')) {
                $product->colors()->syncWithoutDetaching($colorIds);
            }

            $sizeIds = Size::inRandomOrder()
                ->limit(fake()->numberBetween(1, 4))
                ->pluck('id');

            if ($sizeIds->isNotEmpty() && method_exists($product, 'sizes')) {
                $product->sizes()->syncWithoutDetaching($sizeIds);
            }
        });
    }
}
