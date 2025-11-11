import 'package:flutter/material.dart';

class StorySharingScreen extends StatefulWidget {
  @override
  _StorySharingScreenState createState() => _StorySharingScreenState();
}

class _StorySharingScreenState extends State<StorySharingScreen> {
  final TextEditingController _storyController = TextEditingController();
  final List<Map<String, dynamic>> _stories = [];
  bool _isPosting = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Share Your Story'),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          // Story Input Section
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Share Your Experience',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: _storyController,
                  maxLines: 6,
                  decoration: InputDecoration(
                    hintText: 'Share your experience, encouragement, or seek support...',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _isPosting ? null : _shareStory,
                        icon: Icon(Icons.send),
                        label: Text(_isPosting ? 'Posting...' : 'Share Anonymously'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          padding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  'Your story will be shared anonymously to protect your privacy',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          Divider(height: 1),
          
          // Stories List
          Expanded(
            child: _stories.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.chat_bubble_outline, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'No stories yet',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        Text(
                          'Be the first to share your story',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _stories.length,
                    itemBuilder: (context, index) {
                      var story = _stories[index];
                      return _buildStoryCard(story);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryCard(Map<String, dynamic> story) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.purple.shade100,
                  child: Icon(Icons.person, color: Colors.purple),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Anonymous User', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(
                      story['timeAgo'],
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12),
            Text(
              story['content'],
              style: TextStyle(fontSize: 14, height: 1.4),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                _buildReactionButton(Icons.favorite_outline, '${story['likes'] ?? 0}'),
                SizedBox(width: 20),
                _buildReactionButton(Icons.comment_outlined, '${story['comments'] ?? 0}'),
                SizedBox(width: 20),
                _buildReactionButton(Icons.share_outlined, 'Share'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReactionButton(IconData icon, String text) {
    return InkWell(
      onTap: () {},
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          SizedBox(width: 4),
          Text(text, style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  void _shareStory() {
    final content = _storyController.text.trim();
    if (content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please write your story first')),
      );
      return;
    }

    setState(() => _isPosting = true);

    // Simulate network delay
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _stories.insert(0, {
          'content': content,
          'timestamp': DateTime.now(),
          'timeAgo': 'Just now',
          'likes': 0,
          'comments': 0,
          'shares': 0,
        });
        _isPosting = false;
        _storyController.clear();
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Story shared successfully!')),
      );
    });
  }
}