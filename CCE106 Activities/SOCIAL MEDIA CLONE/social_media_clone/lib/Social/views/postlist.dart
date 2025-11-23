import 'package:flutter/material.dart';
import '../model/userdata.dart';
import '../model/userpost.dart';
import 'profile.view.dart';

class Postlist extends StatefulWidget {
  final Userdata userdata;

  const Postlist({super.key, required this.userdata});

  @override
  State<Postlist> createState() => _PostlistState();
}

class _PostlistState extends State<Postlist> {
  final nametxtStyle = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

  Widget buttons(UserPost userPost) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: userPost.isLiked ? Colors.blue : Colors.grey,
        ),
        onPressed: () {
          setState(() {
            userPost.isLiked = !userPost.isLiked;
          });
        },
        icon: const Icon(Icons.thumb_up),
        label: const Text('Like'),
      ),
      TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: Colors.grey),
        onPressed: () {},
        icon: const Icon(Icons.comment),
        label: const Text('Comment'),
      ),
      TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: Colors.grey),
        onPressed: () {},
        icon: const Icon(Icons.share),
        label: const Text('Share'),
      ),
    ],
  );

  Widget postCount(UserPost userPost) => Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Text('${userPost.numComments} Comments'),
      const SizedBox(width: 20),
      Text('${userPost.numShare} Shares'),
    ],
  );

  Widget postImage(UserPost userPost) => Container(
    margin: const EdgeInsets.symmetric(vertical: 10),
    height: 350,
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage(userPost.postImg),
        fit: BoxFit.cover,
      ),
    ),
  );

  Widget postHeader(UserPost userPost) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CircleAvatar(
          radius: 20,
          backgroundImage: AssetImage(userPost.userImg),
        ),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(userPost.username, style: nametxtStyle),
          Row(
            children: [
              Text(userPost.time,
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(width: 4),
              const Icon(Icons.people, size: 16, color: Colors.grey),
            ],
          ),
        ],
      ),
    ],
  );

  Widget showPost(UserPost userPost) => Card(
    margin: const EdgeInsets.symmetric(vertical: 10),
    elevation: 2,
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          postHeader(userPost),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(userPost.postContent),
          ),
          const SizedBox(height: 10),
          postImage(userPost),
          postCount(userPost),
          const Divider(),
          buttons(userPost),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: widget.userdata.userPosts.map((userPost) {
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileView(
                  userPost: userPost,
                  userData: widget.userdata,
                ),
              ),
            );
          },
          child: showPost(userPost),
        );
      }).toList(),
    );
  }
}
