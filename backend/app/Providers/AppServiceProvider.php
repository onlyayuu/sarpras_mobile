<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register()
    {
        // Non-aktifkan migrasi otomatis
    }

    public function boot()
    {
        // Tidak ada yang diubah
    }
}
