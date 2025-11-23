import 'package:flutter/material.dart';
import '../model/userdata.dart';
import '../model/userpost.dart';
import '../model/usercomment.dart';

class ProfileView extends StatefulWidget {
  final UserPost userPost;
  final Userdata userData;

  const ProfileView({
    super.key,
    required this.userPost,
    required this.userData,
  });

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  // UI styles
  final TextStyle bodyTxtStyle = const TextStyle(
    fontWeight: FontWeight.bold,
  );

  final TextStyle boldtxtStyle1 = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );


  final TextEditingController _commentController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _showCommentBox = false;

  @override
  void dispose() {
    _commentController.dispose();
    _scrollController.dispose();
    super.dispose();
  }


  Widget commentBtnRow(UserComment comment) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    child: Row(
      children: [
        Text(comment.commentTime, style: const TextStyle(fontSize: 12)),
        const SizedBox(width: 16),
        const Text('Like', style: TextStyle(color: Colors.grey)),
        const SizedBox(width: 12),
        const Text('Reply', style: TextStyle(color: Colors.grey)),
      ],
    ),
  );

  Widget commentDesc(UserComment comment) => Padding(
    padding: const EdgeInsets.all(10.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(comment.commenterName, style: bodyTxtStyle),
        const SizedBox(height: 5),
        Text(comment.commentContent),
      ],
    ),
  );

  Widget commentBubble(UserComment comment) => Container(
    decoration: const BoxDecoration(
      color: Color.fromARGB(35, 158, 158, 158),
      borderRadius: BorderRadius.all(Radius.circular(20)),
    ),
    child: commentDesc(comment),
  );

  Widget commenterAvatar(UserComment comment) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: CircleAvatar(
      backgroundImage: AssetImage(comment.commenterImg),
      radius: 20,
    ),
  );

  Widget commentItem(UserComment comment) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        commenterAvatar(comment),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              commentBubble(comment),
              commentBtnRow(comment),
            ],
          ),
        ),
      ],
    ),
  );


  Widget commentersSection(UserPost post) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Divider(color: Colors.grey),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text('${post.numComments} Comments', style: boldtxtStyle1),
      ),
      const SizedBox(height: 10),
    ],
  );

  Widget actionButtons(UserPost post) => Column(
    children: [
      const Divider(color: Colors.grey),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            TextButton.icon(
              style: TextButton.styleFrom(
                foregroundColor: post.isLiked ? Colors.blue : Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  post.isLiked = !post.isLiked;
                });
              },
              icon: const Icon(Icons.thumb_up, size: 20),
              label: const Text('Like'),
            ),


            TextButton.icon(
              style: TextButton.styleFrom(
                  foregroundColor: _showCommentBox ? Colors.blue : Colors.grey),
              onPressed: () {
                setState(() {
                  _showCommentBox = !_showCommentBox;
                });
                if (_showCommentBox) {
                  // scroll to bottom so input box is visible
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _scrollToBottom();
                  });
                }
              },
              icon: const Icon(Icons.chat_bubble, size: 20),
              label: const Text('Comment'),
            ),


            TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: Colors.grey),
              onPressed: () {},
              icon: const Icon(Icons.share, size: 20),
              label: const Text('Share'),
            ),
          ],
        ),
      ),
      const Divider(color: Colors.grey),
    ],
  );

  Widget userHeader(UserPost post) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CircleAvatar(
          backgroundImage: AssetImage(post.userImg),
          radius: 20,
        ),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(post.username, style: bodyTxtStyle),
          const SizedBox(height: 5),
          Row(
            children: [
              Text(post.time),
              const SizedBox(width: 4),
              const Icon(Icons.group, size: 15, color: Colors.grey),
            ],
          ),
        ],
      ),
    ],
  );

  Widget postImage(UserPost post) => Padding(
    padding: const EdgeInsets.all(10.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(post.postContent),
        const SizedBox(height: 15),
        Container(
          height: 350,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(post.postImg),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    ),
  );


  void _scrollToBottom() {
    if (!_scrollController.hasClients) return;
    final max = _scrollController.position.maxScrollExtent;
    _scrollController.animateTo(
      max + 200,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }


  void _sendComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    final newComment = UserComment(
      commenterImg: widget.userData.myUserAccount.img,
      commenterName: widget.userData.myUserAccount.name,
      commentTime: 'Just now',
      commentContent: text,
    );

    setState(() {
      widget.userData.commentList.add(newComment);
      _commentController.clear();
    });


    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.userPost;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0.0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.grey),
        ),
      ),
      body: Column(
        children: [

          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: EdgeInsets.zero,
              children: [
                const SizedBox(height: 6),
                userHeader(post),
                postImage(post),
                actionButtons(post),
                commentersSection(post),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: widget.userData.commentList
                        .map((c) => commentItem(c))
                        .toList(),
                  ),
                ),

                const SizedBox(height: 12),

                if (_showCommentBox) const SizedBox(height: 80),
              ],
            ),
          ),


          if (_showCommentBox)
            SafeArea(
              top: false,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                color: Colors.white,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundImage:
                      AssetImage(widget.userData.myUserAccount.img),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _commentController,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _sendComment(),
                        decoration: InputDecoration(
                          hintText: 'Write a comment...',
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: const Color.fromARGB(30, 0, 0, 0),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: _sendComment,
                      icon: const Icon(Icons.send),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
