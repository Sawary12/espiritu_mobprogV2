import 'package:material_ui/material_ui.dart';
import '../constants.dart';

class NotificationItem extends StatelessWidget {
  final String name;
  final String postContent;
  final String timeAgo;
  final String profileImage;
  final bool isRead;

  const NotificationItem({
    super.key,
    required this.name,
    required this.postContent,
    required this.timeAgo,
    required this.profileImage,
    this.isRead = false,
  });

  bool get _isNetworkImage {
    final lower = profileImage.toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  ImageProvider get _avatarProvider {
    return _isNetworkImage
        ? NetworkImage(profileImage)
        : AssetImage(profileImage) as ImageProvider;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Highlights unread notifications using your light primary color
      color: isRead ? Colors.white : fbLightPrimary.withValues(alpha: 0.15),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.grey[300],
            backgroundImage: _avatarProvider,
            onBackgroundImageError: (exception, stackTrace) {},
            child: profileImage.isEmpty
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
                    style: const TextStyle(color: Colors.black87, fontSize: 14),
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
    );
  }
}