<?php

use App\Models\Brand;
use App\Models\Category;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('products', function (Blueprint $table) {
            $table->id();
            $table->string('slug');
            $table->string('name');
            $table->foreignIdFor(Category::class, "category_id")->constrained()->cascadeOnDelete();
            $table->foreignIdFor(Brand::class, "brand_id")->constrained()->cascadeOnDelete();
            $table->decimal('price', 10, 2)->nullable();
            $table->text('description')->nullable();
            $table->integer('quantity')->nullable();
            $table->string('thumbnail')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('products');
    }
};
