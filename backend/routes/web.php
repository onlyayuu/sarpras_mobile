<?php

use App\Http\Controllers\TestController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return "ROOT TEST - LARAVEL WORKING";
});

Route::get('/ctrl-test', [TestController::class, 'test']);
