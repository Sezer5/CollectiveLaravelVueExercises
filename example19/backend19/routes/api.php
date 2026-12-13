<?php

use App\Http\Controllers\Api\ProductController;
use App\Http\Controllers\Api\UserController;
use App\Http\Resources\UserResource;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::middleware('auth:sanctum')->group(function () {

    Route::get('user/currentUser', function (Request $request) {

        $user = $request->user();
        return [
            'user' => UserResource::make($user->load('roles')),
            'access_token' => $request->bearerToken()
        ];
    });


    Route::get('user/logout', [UserController::class, "logout"])->name('user.logout');
    Route::put('user/update', [UserController::class, "update"])->name('user.update');
});

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::get('/products', [ProductController::class, "products"]);
Route::get('/products/{brand}/brand', [ProductController::class, "getProductsByBrand"]);
Route::get('/products/{category}/category', [ProductController::class, "getProductsByCategory"]);
Route::get('/products/{color}/color', [ProductController::class, "getProductsByColor"]);
Route::get('/products/{size}/size', [ProductController::class, "getProductsBySize"]);
Route::get('/products/{term}/term', [ProductController::class, "getProductsByTerm"]);
Route::get('/products/{product}/product', [ProductController::class, "getProductDetail"]);


Route::post('user/register', [UserController::class, "register"])->name('user.register');
Route::post('user/auth', [UserController::class, "auth"])->name('user.auth');
