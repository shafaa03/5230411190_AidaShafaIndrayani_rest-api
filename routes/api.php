<?php
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\AuthController;
use App\Http\Controllers\API\NewsController;
use App\Http\Controllers\API\CommentController;

Route::get('/news', [NewsController::class,'index']);
Route::get('/news/{id}', [NewsController::class,'show']);
Route::get('/news/{id}/comments', [CommentController::class,'index']);

Route::post('/register', [AuthController::class,'register']);
Route::post('/login', [AuthController::class,'login']);

Route::middleware('auth:sanctum')->group(function(){
    Route::post('/logout', [AuthController::class,'logout']);
    Route::post('/news', [NewsController::class,'store']);
    Route::post('/news/{id}/comment', [CommentController::class,'store']);
});
