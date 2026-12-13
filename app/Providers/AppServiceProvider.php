<?php

namespace App\Providers;

use App\Models\User;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        Gate::define('wijzig-leveranciers', fn (User $user): bool => $user->isManager());
        Gate::define('bekijk-allergenen', fn (User $user): bool => $user->isManager());
    }
}
