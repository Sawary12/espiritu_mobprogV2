import 'package:espiritu_mobprog/widgets/notification.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  final List<Map<String, dynamic>> notifications = const [
    {
      'name': 'Peggy Carter',
      'postContent': 'liked your post.',
      'timeAgo': '5m ago',
      'profileImage': 'assets/images/winter_soldier.jpg',
      'isRead': false,
    },
    {
      'name': 'Logan Paul',
      'postContent': 'commented: "On your left!"',
      'timeAgo': '1h ago',
      'profileImage': 'assets/images/logan.jpg',
      'isRead': false,
    },
    {
      'name': 'Steve Rogers',
      'postContent': 'shared your photo.',
      'timeAgo': '3h ago',
      'profileImage': 'assets/images/captain_america.jpg',
      'isRead': true,
    },
    {
      'name': 'Cristiano Ronaldo',
      'postContent': 'liked your post.',
      'timeAgo': '4h ago',
      'profileImage': 'assets/images/ronaldo.png',
      'isRead': false,
    },
    {
      'name': 'Tony Stark',
      'postContent': 'commented: "Not bad, kid. Needs a bit more power though."',
      'timeAgo': '5h ago',
      'profileImage': 'assets/images/iron_man.jpg',
      'isRead': false,
    },
    {
      'name': 'Natasha Romanoff',
      'postContent': 'started following you.',
      'timeAgo': '6h ago',
      'profileImage': 'assets/images/natasha-romanoff.jpg',
      'isRead': true,
    },
    {
      'name': 'Bruce Banner',
      'postContent': 'reacted ❤️ to your comment.',
      'timeAgo': '8h ago',
      'profileImage': 'assets/images/bruce-banner.jpg',
      'isRead': true,
    },
    {
      'name': 'Wanda Maximoff',
      'postContent': 'mentioned you in a comment.',
      'timeAgo': '10h ago',
      'profileImage': 'assets/images/wanda-maximoff.jpg',
      'isRead': false,
    },
    {
      'name': 'Peter Parker',
      'postContent': 'commented: "Wait, how did you pull that off?!"',
      'timeAgo': '12h ago',
      'profileImage': 'assets/images/peter-parker.jpg',
      'isRead': true,
    },
    {
      'name': 'Bucky Barnes',
      'postContent': 'liked your photo.',
      'timeAgo': '14h ago',
      'profileImage': 'https://upload.wikimedia.org/wikipedia/en/4/4b/Sebastian_Stan_as_Bucky_Barnes.jpg?utm_source=en.wikipedia.org&utm_campaign=index&utm_content=original',
      'isRead': true,
    },
    {
      'name': 'Luka Doncic',
      'postContent': 'shared your post.',
      'timeAgo': '1d ago',
      'profileImage': 'assets/images/luka-doncic.jpg',
      'isRead': true,
    },
    {
      'name': 'Thor Odinson',
      'postContent': 'commented: "Another! Bring me another!"',
      'timeAgo': '1d ago',
      'profileImage': 'https://static.wikia.nocookie.net/disney/images/3/3c/Thor_Odinson_-_Profile.png/revision/latest?cb=20220513113709',
      'isRead': true,
    },
    {
      'name': 'Sam Wilson',
      'postContent': 'liked your reply.',
      'timeAgo': '2d ago',
      'profileImage': 'https://upload.wikimedia.org/wikipedia/commons/4/4f/Anthony_Mackie_by_David_Shankbone.jpg?utm_source=simple.wikipedia.org&utm_campaign=index&utm_content=original',
      'isRead': true,
    },
    {
      'name': 'Stephen Strange',
      'postContent': 'started following you.',
      'timeAgo': '2d ago',
      'profileImage': 'https://i.pinimg.com/736x/b4/08/08/b40808993c178b9880bdaf17f20e5b5a.jpg',
      'isRead': true,
    },
    {
      'name': 'Clint Barton',
      'postContent': 'commented: "Right on target."',
      'timeAgo': '3d ago',
      'profileImage': 'https://static.wikia.nocookie.net/marvel-cinematic-universe-guide/images/5/52/Hawkeye.png/revision/latest?cb=20190121102441',
      'isRead': true,
    },
    {
      'name': 'Jude Bellingham',
      'postContent': 'liked your post.',
      'timeAgo': '3d ago',
      'profileImage': 'https://imageio.forbes.com/specials-images/imageserve/660cd0543bf4cc56969b3c75/0x0.jpg?format=jpg&crop=932,933,x312,y54,safe&height=416&width=416&fit=bounds',
      'isRead': true,
    },
    {
      'name': 'Shuri',
      'postContent': 'shared your post.',
      'timeAgo': '4d ago',
      'profileImage': 'https://media.wired.com/photos/5ca226a1798a2466f398690d/3:2/w_2560%2Cc_limit/Culture_Monitor_Shuri.jpg',
      'isRead': true,
    },
    {
      'name': 'Scott Lang',
      'postContent': 'commented: "Okay, that is actually pretty cool."',
      'timeAgo': '5d ago',
      'profileImage': 'https://m.media-amazon.com/images/M/MV5BNTVkZDZhZmEtYWI3NS00MTNkLWI5MWEtOWMxMDE2MjkwODIyXkEyXkFqcGc@._V1_.jpg',
      'isRead': true,
    },
    {
      'name': 'Maya Lin',
      'postContent': 'tagged you in a post.',
      'timeAgo': '6d ago',
      'profileImage': 'assets/images/maya-lin.png',
      'isRead': true,
    },
    {
      'name': 'Nick Fury',
      'postContent': 'viewed your profile.',
      'timeAgo': '1w ago',
      'profileImage': 'https://static.wikia.nocookie.net/disney/images/7/74/Nick_Fury_-_Profile.png/revision/latest?cb=20230726200702',
      'isRead': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = notifications[index];
        return NotificationItem(
          name: item['name'],
          postContent: item['postContent'],
          timeAgo: item['timeAgo'],
          profileImage: item['profileImage'],
          isRead: item['isRead'],
        );
      },
    );
  }
}
