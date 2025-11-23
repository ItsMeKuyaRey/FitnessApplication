import 'friend.dart';
import 'usercomment.dart';
import 'userpost.dart';
import 'account.dart';

class Userdata {

  List<UserPost> userPosts = [
    UserPost(
      userImg: 'images/Boss.jpg',
      username: 'Boss',
      time: '2 hrs ago',
      postContent: 'Had a great day at pool!',
      postImg: 'images/BossAtPool.jpg',
      numComments: '9k',
      numShare: '20k',
      isLiked: false,
    ),
    UserPost(
      userImg: 'images/Rey.jpg',
      username: 'Rey',
      time: '2 hrs ago',
      postContent: 'Brothers ❤️‍🔥🗡️',
      postImg: 'images/GymBros.jpg',
      numComments: '5k',
      numShare: '10k',
      isLiked: false,
    ),
    UserPost(
      userImg: 'images/Marathon.jpg',
      username: 'Rey2.0',
      time: '1 min ago',
      postContent: '42km Run!',
      postImg: 'images/MarathonWithBros.jpg',
      numComments: '1k',
      numShare: '10k',
      isLiked: false,
    ),
    UserPost(
      userImg: 'images/KuyaRey.jpg',
      username: 'KuyaRey',
      time: '2 hrs ago',
      postContent: 'Athletes ❤️‍🔥🔱',
      postImg: 'images/KuyaReyAtField.jpg',
      numComments: '3k',
      numShare: '15k',
      isLiked: false,
    ),
  ];

  List<Friend> friendList = [
    Friend(img: 'images/Alissa.jpg', name: 'Alissa'),
    Friend(img: 'images/Catty.jpg', name: 'Catty'),
    Friend(img: 'images/Cloe.jpg', name: 'Cloe'),
    Friend(img: 'images/Dianne.jpg', name: 'Dianne'),
    Friend(img: 'images/Cherry.jpg', name: 'CeeJay'),
    Friend(img: 'images/James.jpg', name: 'James Estrosos'),
    Friend(img: 'images/Rhumer.jpg', name: 'Rhumer Codilla'),
    Friend(img: 'images/Zek.jpg', name: 'Ezekiel Dimaligalig'),
  ];

  List<UserComment> commentList = [
    UserComment(
      commenterImg: 'images/Catty.jpg',
      commenterName: 'Catty',
      commentTime: '59 sec ago',
      commentContent: 'Looks hot ASF! 🥵',
    ),
    UserComment(
      commenterImg: 'images/Alissa.jpg',
      commenterName: 'Alissa',
      commentTime: '20 sec ago!',
      commentContent: 'Sarap mo kuya! 🥵',
    ),
    UserComment(
      commenterImg: 'images/Cloe.jpg',
      commenterName: 'Cloe',
      commentTime: '1 min ago!',
      commentContent: 'Pogi wan pipty ahaha 😂',
    ),
    UserComment(
      commenterImg: 'images/Dianne.jpg',
      commenterName: 'Ate Dianne',
      commentTime: '2 min ago!',
      commentContent: 'Gold Medal shessh! 🏅',
    ),
  ];

  Account myUserAccount = Account(
    name: 'Reynaldo O. Buscagan Jr.',
    email: 'reynaldobuscaganjr@gmail.com',
    img: 'images/Boss.jpg',
    numFollowers: '10 Million',
    numPosts: '10,000',
    numFollowing: '0',
    numFriends: '100',
  );
}
