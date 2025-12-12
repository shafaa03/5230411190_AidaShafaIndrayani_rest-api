<?php
namespace App\Http\Controllers\API;
use App\Http\Controllers\Controller;
use App\Models\Comment;
use App\Models\News;
use Illuminate\Http\Request;

class CommentController extends Controller
{
    public function index($newsId)
    {
        $news = News::with('comments.user:id,name')->findOrFail($newsId);
        return response()->json($news->comments);
    }

    public function store(Request $req, $newsId)
    {
        $req->validate(['comment'=>'required']);
        $news = News::findOrFail($newsId);
        $c = Comment::create([
            'news_id'=>$news->id,
            'user_id'=>$req->user()->id,
            'comment'=>$req->comment
        ]);
        $c->load('user:id,name');
        return response()->json($c,201);
    }
}
