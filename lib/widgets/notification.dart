import 'package:material_ui/material_ui.dart';
import 'package:espiritu_mobprog/screens/detail_screen.dart';
import '../constants.dart';

class NotificationItem extends StatelessWidget {
  final String name;
  final String postContent;
  final String timeAgo;
  final String? profileImage;
  final String? postImage;
  final int numOfLikes;
  final bool isRead;

  const NotificationItem({
    super.key,
    required this.name,
    required this.postContent,
    required this.timeAgo,
    this.profileImage,
    this.postImage,
    this.numOfLikes = 0,
    this.isRead = false,
  });

  void _openDetailScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: name,
          postContent: postContent,
          date: timeAgo,
          numOfLikes: numOfLikes,
          imageUrl: postImage ?? '',
          profileImageUrl: profileImage ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool hasAvatar = profileImage != null && profileImage!.isNotEmpty;
    final ImageProvider? avatarProvider = !hasAvatar
        ? null
        : (profileImage!.startsWith('http://') ||
                profileImage!.startsWith('https://'))
            ? NetworkImage(profileImage!)
            : AssetImage(profileImage!) as ImageProvider;

    return InkWell(
      onTap: () => _openDetailScreen(context),
      child: Container(
        color: isRead ? Colors.white : fbLightPrimary.withValues(alpha: 0.15),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.grey[300],
              backgroundImage: avatarProvider,
              onBackgroundImageError:
                  hasAvatar ? (exception, stackTrace) {} : null,
              child: !hasAvatar
                  ? const Icon(Icons.person, color: Colors.black54)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style:
                          const TextStyle(color: Colors.black87, fontSize: 14),
                      children: [
                        TextSpan(
                          text: '$name ',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: postContent),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    timeAgo,
                    style: TextStyle(
                      fontSize: 12,
                      color: isRead ? Colors.grey : fbPrimary,
                      fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}