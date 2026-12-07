import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:espiritu_mobprog/constants.dart';
import 'package:espiritu_mobprog/screens/detail_screen.dart';
import 'package:espiritu_mobprog/widgets/custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int? numOfLikes;
  final int? numOfComments;
  final int? numOfShares;
  final bool? hasImage;
  final String? profileImage;
  final String? postImage;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.numOfComments = 0,
    this.numOfShares = 0,
    this.hasImage,
    this.profileImage,
    this.postImage,
  });

  bool _isNetworkPath(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  ImageProvider? _resolveProfileImage() {
    if (profileImage == null || profileImage!.isEmpty) return null;
    if (_isNetworkPath(profileImage!)) {
      return NetworkImage(profileImage!);
    }
    return AssetImage(profileImage!);
  }

  Widget _buildPostImage(String path) {
    final fallback = Container(
      height: ScreenUtil().setHeight(150),
      width: double.infinity,
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: Icon(
        Icons.broken_image,
        color: Colors.grey[600],
        size: ScreenUtil().setSp(30),
      ),
    );

    if (_isNetworkPath(path)) {
      return Image.network(
        path,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
      );
    }

    return Image.asset(
      path,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }

  void _openDetailScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes ?? 0,
          imageUrl: (hasImage ?? true) ? (postImage ?? '') : '',
          profileImageUrl: profileImage ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    final bool hasProfileAvatar =
        profileImage != null && profileImage!.isNotEmpty;
    final ImageProvider? profileAvatarProvider = _resolveProfileImage();
    final bool shouldShowImage =
        (hasImage ?? true) && postImage != null && postImage!.isNotEmpty;

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: InkWell(
        onTap: () => _openDetailScreen(context),
        child: Padding(
          padding: EdgeInsets.all(screenUtilSp),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(18),
                    backgroundColor: Colors.grey[300],
                    backgroundImage: profileAvatarProvider,
                    onBackgroundImageError:
                        hasProfileAvatar ? (exception, stackTrace) {} : null,
                    child: !hasProfileAvatar
                        ? const Icon(Icons.person, color: Colors.black54)
                        : null,
                  ),
                  SizedBox(width: screenUtilWidth),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: screenUtilFontUserNameSize,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: screenUtilIconSize,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              shouldShowImage
                  ? Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: ScreenUtil().setHeight(5),
                      ),
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.circular(ScreenUtil().setSp(8)),
                        child: _buildPostImage(postImage!),
                      ),
                    )
                  : const SizedBox.shrink(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.thumb_up, color: fbPrimary),
                    label: CustomText(
                      text: '${numOfLikes ?? 0}',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.comment, color: fbDarkPrimary),
                    label: CustomText(
                      text:
                          '${numOfComments ?? 0} Comment${(numOfComments ?? 0) == 1 ? '' : 's'}',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.redo, color: fbDarkPrimary),
                    label: CustomText(
                      text:
                          '${numOfShares ?? 0} Share${(numOfShares ?? 0) == 1 ? '' : 's'}',
                      fontSize: ScreenUtil().setSp(12),
                      color: fbDarkPrimary,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(12),
                    backgroundColor: Colors.grey[300],
                    child: Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(15),
                      color: Colors.black54,
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.fromLTRB(
                        ScreenUtil().setWidth(10),
                        0,
                        0,
                        0,
                      ),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(25),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(10)),
                        ),
                      ),
                      child: CustomText(
                        text: "Write a comment...",
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all ${numOfComments ?? 0} comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
