<?php

namespace Database\Factories;

use App\Models\Role;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<Role>
 */
class RoleFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {

        $role = ['admin', 'editor', 'content creator'];

        $name = fake()->unique()->randomElement($role);

        return [
            'name' => $name
        ];
    }
}
