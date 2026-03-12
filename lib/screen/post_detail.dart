import 'package:quizf/models/post.dart';
import 'package:flutter/material.dart';

class PostDetailScreen extends StatelessWidget {
  final Post post;

  const PostDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(post.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(post.imageUrl, fit: BoxFit.cover),
            SizedBox(height: 12),
            Text(post.username, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            SizedBox(height: 8),
            Text(post.content, style: TextStyle(fontSize: 14)),
            SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.arrow_upward, color: const Color.fromARGB(255, 243, 152, 33)),
                SizedBox(width: 4),
                Text('${post.upvotes}'),
                SizedBox(width: 16),
                Icon(Icons.arrow_downward, color: const Color.fromARGB(255, 0, 94, 255)),
                SizedBox(width: 4),
                Text('${post.downvotes}'),
              ],
            ),
            SizedBox(height: 12),
            Text('Comments', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ...post.comments.map((comment) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Text('@ ${comment}'),
            )),
          ],
        ),
      ),
    );
  }

}



