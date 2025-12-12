<?php
namespace App\Http\Controllers\API;
use App\Http\Controllers\Controller;
use App\Models\News;
use Illuminate\Http\Request;

class NewsController extends Controller
{
    public function index()
    {
        $list = News::with('user:id,name','comments.user:id,name')->latest()->get();
        return response()->json($list);
    }

    public function show($id)
    {
        $n = News::with('user:id,name','comments.user:id,name')->findOrFail($id);
        return response()->json($n);
    }

    public function store(Request $req)
    {
        $req->validate([
            'title'   => 'required',
            'content' => 'required',
            'image'   => 'nullable'
        ]);

        $news = News::create([
            'user_id' => $req->user()->id,
            'title'   => $req->input('title'),
            'content' => $req->input('content'),
            'image'   => $req->input('image'),
        ]);

        return response()->json($news, 201);
    }

}
