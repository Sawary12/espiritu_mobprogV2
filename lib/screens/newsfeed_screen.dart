import 'package:espiritu_mobprog/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  // Dynamic list of post data
  final List<Map<String, dynamic>> posts = const[
  {
    'userName': 'Peggy Carter',
    'postContent':
        'I know my value. Anyone elses opinion doesnt really matter. #AgentCarter #SSR',
    'date': '2 hours ago',
    'numOfLikes': 20000,
    'numOfComments': 1420,
    'numOfShares': 530,
    'hasImage': false,
    'profileImage': 'assets/images/winter_soldier.jpg',
    'postImage': null,
  },
  {
    'userName': 'Logan Paul',
    'postContent':
        'On your left. Just finished a morning run around D.C. #AvengersAssemble',
    'date': 'December 1, 2023',
    'numOfLikes': 70000,
    'numOfComments': 4890,
    'numOfShares': 2100,
    'hasImage': true,
    'profileImage': 'assets/images/logan.jpg',
    'postImage': 'assets/images/captain_america.jpg',
  },
  {
    'userName': 'Cristiano Ronaldo',
    'postContent':
        'Only 13 goals left until 1,000 career goals. The hard work never stops, and the hunger for more is still the same. We keep pushing! ⚽🔥 #CR7 #RoadTo1000',
    'date': 'November 26, 2026',
    'numOfLikes': 1540000,
    'numOfComments': 40812,
    'numOfShares': 212,
    'hasImage': true,
    'profileImage': 'assets/images/ronaldo.png',
    'postImage': 'assets/images/ronaldo-goal.jpg',
  },
  {
    'userName': 'Tony Stark',
    'postContent':
        'Late night in the workshop again. Coffee count is officially past double digits. #StarkIndustries #Tech',
    'date': '5 hours ago',
    'numOfLikes': 48200,
    'numOfComments': 2310,
    'numOfShares': 890,
    'hasImage': false,
    'profileImage': 'assets/images/iron_man.jpg',
    'postImage': null,
  },
  {
    'userName': 'Natasha Romanoff',
    'postContent':
        'Keep your circle small, your plans quiet, and your focus sharp. #Mindset',
    'date': '8 hours ago',
    'numOfLikes': 35600,
    'numOfComments': 1180,
    'numOfShares': 640,
    'hasImage': false,
    'profileImage': 'assets/images/natasha-romanoff.jpg',
    'postImage': null,
  },
  {
    'userName': 'Bruce Banner',
    'postContent':
        'Deep breaths and steady pacing today. Progress is still progress even when it feels slow.',
    'date': '1 day ago',
    'numOfLikes': 14300,
    'numOfComments': 620,
    'numOfShares': 195,
    'hasImage': false,
    'profileImage': 'assets/images/bruce-banner.jpg',
    'postImage': null,
  },
  {
    'userName': 'Wanda Maximoff',
    'postContent':
        'Some quiet evenings say more than a thousand words. #Reflections',
    'date': '2 days ago',
    'numOfLikes': 61900,
    'numOfComments': 3450,
    'numOfShares': 1520,
    'hasImage': false,
    'profileImage': 'assets/images/wanda-maximoff.jpg',
    'postImage': null,
  },
  {
    'userName': 'Peter Parker',
    'postContent':
        'Midterms are brutal, traffic across Queens is worse, and I still have to be on time tonight. Wish me luck!',
    'date': '3 days ago',
    'numOfLikes': 28400,
    'numOfComments': 1940,
    'numOfShares': 410,
    'hasImage': false,
    'profileImage': 'assets/images/peter-parker.jpg',
    'postImage': null,
  },
  {
    'userName': 'Luka Doncic',
    'postContent':
        'Locked in for the road trip. Every possession matters from tip-off to the final buzzer. #Hoops #GameDay',
    'date': '4 days ago',
    'numOfLikes': 192000,
    'numOfComments': 5730,
    'numOfShares': 1840,
    'hasImage': false,
    'profileImage': 'assets/images/luka-doncic.jpg',
    'postImage': null,
  },
  {
    'userName': 'Maya Lin',
    'postContent':
        'Finished shipping the release ahead of schedule. Grateful to everyone who tested and gave honest feedback.',
    'date': '5 days ago',
    'numOfLikes': 4210,
    'numOfComments': 285,
    'numOfShares': 94,
    'hasImage': false,
    'profileImage': 'assets/images/maya-lin.png',
    'postImage': null,
  },
];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsfeedCard(
          userName: post['userName'],
          postContent: post['postContent'],
          date: post['date'],
          numOfLikes: post['numOfLikes'],
          numOfComments: post['numOfComments'],
          numOfShares: post['numOfShares'],
          hasImage: post['hasImage'],
          profileImage: post['profileImage'],
          postImage: post['postImage'],
        );
      },
    );
  }
}
