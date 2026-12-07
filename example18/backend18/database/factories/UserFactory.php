<?php

namespace Database\Factories;

use App\Models\User;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\User>
 */
class UserFactory extends Factory
{
    protected static ?string $password;

    public function definition(): array
    {
        return [
            'name' => fake()->name(),
            'email' => 'admin@email.com',
            'email_verified_at' => now(),
            'password' => static::$password ??= Hash::make('111111'),
            'remember_token' => Str::random(10),

            // Eklenen kolonlar
            'address' => fake()->streetAddress(),
            'country' => fake()->country(),
            'zip_code' => fake()->postcode(),
            'profile_image' => null,
            'profile_completed' => 0,
        ];
    }

    public function configure(): static
    {
        return $this->afterCreating(function (User $user) {
            $user->roles()->syncWithoutDetaching([1]);
        });
    }

    public function withEmail(string $email): static
    {
        return $this->state(fn(array $attributes) => [
            'email' => $email,
        ]);
    }

    public function unverified(): static
    {
        return $this->state(fn(array $attributes) => [
            'email_verified_at' => null,
        ]);
    }
}
