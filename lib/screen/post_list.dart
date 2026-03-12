import 'package:flutter/material.dart';
import 'package:quizf/models/post.dart';
import 'post_detail.dart';
import 'login_page.dart';

class PostList extends StatelessWidget {
 const PostList({super.key});

 @override
 Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('hello there!'),
      actions: [
          IconButton(
            icon: Icon(Icons.logout, color: const Color.fromARGB(255, 0, 0, 0)),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
          ),
        ],
    ),

    
    body: ListView.separated(
       padding: const EdgeInsets.all(16),
        itemCount: dummyPosts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final post = dummyPosts[index];
          return PostListItem(post: post);
      },
    )
  );
 }
}

class PostListItem extends StatefulWidget {
  final Post post;

  const PostListItem({super.key, required this.post});

  @override
  State<PostListItem> createState() => _PostListItemState();

}

class _PostListItemState extends State<PostListItem> {
  late int upvotes;
  late int downvotes;

    bool isUpvoted = false;
    bool isDownvoted = false;

  void _toggleUpvoted() {
    setState(() {
      isUpvoted = !isUpvoted;
    });
  }

  void _toggleDownvoted() {
    setState(() {
      isDownvoted = !isDownvoted;
    });
  }
  

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(widget.post.imageUrl),
                ),
                const SizedBox(width: 12),
                Text(widget.post.username, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            Text(widget.post.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            SizedBox(
              child: Image.network(
                widget.post.imageUrl,
                fit: BoxFit.cover,),
            height: 200),
            const SizedBox(height: 8),
            Text(widget.post.content),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton(
                onPressed : _toggleUpvoted,
                style: OutlinedButton.styleFrom(
                        backgroundColor:
                            isUpvoted ? const Color.fromARGB(255, 243, 152, 33) : Colors.white,
                        side: BorderSide(
                          color: isUpvoted ? const Color.fromARGB(255, 243, 184, 33) : Colors.grey,
                        ),
                      ),
                      child: Icon(
                        isUpvoted ? Icons.arrow_upward : Icons.arrow_upward_outlined,
                        color: isUpvoted ? Colors.white : const Color.fromARGB(255, 255, 157, 0),
                      ),
              ),
            ),
            Text('${widget.post.upvotes}'),

            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              
              child: OutlinedButton(
                onPressed : _toggleDownvoted,
                style: OutlinedButton.styleFrom(
                        backgroundColor:
                            isDownvoted ? Colors.blue : Colors.white,
                        side: BorderSide(
                          color: isDownvoted ? Colors.blue : Colors.grey,
                        ),
                      ),
                      child: Icon(
                        isDownvoted ? Icons.arrow_downward : Icons.arrow_downward_outlined,
                        color: isDownvoted ? Colors.white : const Color.fromARGB(255, 0, 94, 255),
                ),
              ),
            ),
            Text('${widget.post.downvotes}'),

          IconButton(
            icon: const Icon(Icons.comment),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PostDetailScreen(post: widget.post),
                ),
              );
            },
          ),

          ],
        ),
      ),
    );
}


}