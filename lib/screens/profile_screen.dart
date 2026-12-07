import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:espiritu_mobprog/constants.dart';
import 'package:espiritu_mobprog/widgets/custom_button.dart';
import 'package:espiritu_mobprog/widgets/custom_info.dart';
import 'package:espiritu_mobprog/widgets/custom_text.dart';
import 'package:espiritu_mobprog/widgets/newsfeed_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  double _currentTabHeight() {
    switch (_tabController.index) {
      case 1: // About
        return ScreenUtil().setHeight(420);
      case 2: // Photos
        return ScreenUtil().setHeight(560);
      case 0: // Posts
      default:
        return ScreenUtil().setHeight(1400);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGJzaBcQxjwNxGNqLORBAQEd5nHnlf8mozT6qiQWpOb7a0tK6WLtN1R6g9&s=10',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -50,
                  left: ScreenUtil().setWidth(20),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircleAvatar(
                        radius: ScreenUtil().setWidth(50),
                        backgroundColor: Colors.grey[300],
                        backgroundImage: const AssetImage(
                          'assets/images/profile_pic.jpg',
                        ),
                        onBackgroundImageError: (exception, stackTrace) {},
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.grey[300],
                          child: const Icon(
                            Icons.camera_alt,
                            size: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(55)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: 'Mustafa Qureshi Al-Sawairi',
                    fontSize: ScreenUtil().setSp(16),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  Row(
                    children: [
                      CustomText(
                        text: '140.2K',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomText(
                        text: 'Followers',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                        fontWeight: FontWeight.w100,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      Icon(
                        Icons.circle,
                        size: ScreenUtil().setSp(5),
                        color: Colors.grey,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(5)),
                      CustomText(
                        text: '340',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomText(
                        text: 'Following',
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.grey,
                        fontWeight: FontWeight.w100,
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  Row(
                    children: [
                      CustomButton(
                        buttonName: 'Follow',
                        onPressed: () {},
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomButton(
                        buttonName: 'Message',
                        onPressed: () {},
                        buttonType: 'outlined',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            TabBar(
              controller: _tabController,
              indicatorColor: fbDarkPrimary,
              tabs: [
                Tab(
                  child: CustomText(
                    text: 'Posts',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'About',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
                Tab(
                  child: CustomText(
                    text: 'Photos',
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: _currentTabHeight(),
              child: TabBarView(
                controller: _tabController,
                children: [_posts(), _about(), _photos()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _posts() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          NewsfeedCard(
            userName: 'Mustafa Qureshi Al-Sawairi',
            postContent:
                'على شاشة جهاز الروح فتّحت، وبفلاتر كل سطر بالعين فتّحت، ونشر منشور والبروفايل فتّحت، و لگيت الناس تحچي بشوگ ويّاي',
            date: 'Today at 10:30 AM',
            numOfLikes: 142,
            numOfComments: 18,
            numOfShares: 4,
            hasImage: false,
            profileImage: 'assets/images/profile_pic.jpg',
          ),
          NewsfeedCard(
            userName: 'Mustafa Qureshi Al-Sawairi',
            postContent:
                'Checking on the Colocasia and shade garden after a rainy afternoon in Manila. 🌱',
            date: 'Yesterday at 4:15 PM',
            numOfLikes: 98,
            numOfComments: 12,
            numOfShares: 2,
            hasImage: true,
            profileImage: 'assets/images/profile_pic.jpg',
            postImage: 'assets/images/colocasia-red.jpg',
          ),
          NewsfeedCard(
            userName: 'Mustafa Qureshi Al-Sawairi',
            postContent:
                'İmkânın sınırını görmek için imkânsızı denemek lazım.',
            date: '3 days ago',
            numOfLikes: 215,
            numOfComments: 27,
            numOfShares: 9,
            hasImage: false,
            profileImage: 'assets/images/profile_pic.jpg',
          ),
        ],
      ),
    );
  }

  Widget _about() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: const [
          CustomInfo(
            name: 'From',
            post: 'KirKuk, Iraq',
            description:
                'مدينة في شمال العراق، تشتهر بتاريخها الغني وثقافتها المتنوعة',
            avatarImage:
                'https://dckurd.org/wp-content/uploads/2018/12/IMG_6857.jpg',
          ),
          CustomInfo(
            name: 'Lives in',
            post: 'Manila, Philippines',
            description: 'Metro Manila, National Capital Region',
            avatarImage:
                'https://cdn.britannica.com/81/196781-050-CA29F2C8/Manila.jpg',
          ),
          CustomInfo(
            name: 'Relationship Status',
            post: 'in a relationship with Rawan Ali',
            description: 'since july 2025',
            avatarImage:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDsaMh_n6v7tR4DB1okzchFijkPVsB1PDJ8f-4RX9btwHPhWz4N6cfNuY&s=10',
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    final List<String> photoUrls = [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmBkv_eKDDu2i66_KcZ8FnJeL0PsRpuwnMPR_ujQ8Vy-UW1ec4O7rCXnU&s=10',
      'https://irandoostan.com/dostcont/uploads/2016/02/Iran-Bird-1.jpg',
      'https://i.pinimg.com/736x/34/cb/f6/34cbf64aa4e0a10062e779a6107db1a8.jpg',
      'https://i.pinimg.com/736x/da/9f/bc/da9fbc93e6902bb4a7c930fdbaf8d369.jpg',
      'https://i.pinimg.com/736x/3a/f4/00/3af400225528d48eb717f6492a0066c0.jpg',
      'https://i.pinimg.com/736x/31/89/0f/31890f0c798202cd2ec3ce46bca7bda7.jpg',
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      primary: false,
      padding: const EdgeInsets.all(16),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: photoUrls.map((url) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            url,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                color: Colors.grey[200],
                alignment: Alignment.center,
                child: const CircularProgressIndicator(strokeWidth: 2),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[300],
                alignment: Alignment.center,
                child: const Icon(Icons.broken_image, color: Colors.grey),
              );
            },
          ),
        );
      }).toList(),
    );
  }
}