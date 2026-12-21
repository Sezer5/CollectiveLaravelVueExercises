<?php

use App\Http\Controllers\Api\ProductController;
use App\Http\Controllers\Api\UserController;
use App\Http\Resources\UserResource;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::middleware('auth:sanctum')->group(function(){

    Route::get('/user', function (Request $request) {
        $user = $request->user();
        return [
            'user' => UserResource::make($user->load('roles')),
            'access_token' => $request->bearerToken()
        ];
    });

    Route::put('user/update',[UserController::class,"update"]);
    Route::get('user/logout',[UserController::class,"logout"]);

    


});


// Product Api Routes  Product Api Routes  Product Api Routes  Product Api Routes  Product Api Routes  Product Api Routes

    Route::get('/products',[ProductController::class,"index"]);
    Route::get('/products/{category}/category',[ProductController::class,"getProductsByCategory"]);
    Route::get('/products/{color}/color',[ProductController::class,"getProductsByColor"]);
    Route::get('/products/{size}/size',[ProductController::class,"getProductsBySize"]);
    Route::get('/products/{term}/term',[ProductController::class,"getProductsByTerm"]);
    Route::get('/products/{product}/product',[ProductController::class,"getProductDetail"]);

Route::post('user/register',[UserController::class,"register"]);
Route::post('user/auth',[UserController::class,"auth"]);