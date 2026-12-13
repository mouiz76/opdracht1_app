<?php

namespace Database\Seeders;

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
        User::firstOrCreate(['email' => 'test@example.com'], [
            'name' => 'Test User',
            'password' => 'password',
            'role' => 'klant',
            'email_verified_at' => now(),
        ]);

        User::firstOrCreate(['email' => 'manager@jamin.nl'], [
            'name' => 'Manager Jamin',
            'password' => 'password',
            'role' => 'manager',
            'email_verified_at' => now(),
        ]);
    }
}
