import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:espiritu_mobprog/widgets/custom_text.dart';

class CustomInfo extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String avatarImage;

  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.avatarImage,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: ScreenUtil().setSp(20),
        backgroundColor: Colors.grey[300],
        backgroundImage: NetworkImage(avatarImage),
      ),
      title: CustomText(
        text: '$name — $post',
        fontSize: ScreenUtil().setSp(14),
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      subtitle: CustomText(
        text: description,
        fontSize: ScreenUtil().setSp(12),
        color: Colors.grey,
      ),
    );
  }
}