<?php

use App\Http\Controllers\Admin\AdminController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('welcome');
});

Route::get('admin/login', [AdminController::class, "login"])->name('admin.login');
Route::get('admin/index', [AdminController::class, "index"])->name('admin.index');
