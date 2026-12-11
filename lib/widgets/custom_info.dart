import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';
import '../screens/detail_screen.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl; // avatar: asset path or http url (person icon if null)
  final Widget? icon;
  // Added for the DetailScreen (all optional so old usages still work)
  final String date;
  final int numOfLikes;
  final String? postImageUrl; // big photo shown on the DetailScreen
  final bool atProfile;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
    this.date = '',
    this.numOfLikes = 0,
    this.postImageUrl,
    this.atProfile = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget image;
    // Enhancement 2: image avatar, person icon when there is no image
    if (imageUrl == null || imageUrl!.isEmpty) {
      image = const Icon(Icons.person);
    } else if (imageUrl!.startsWith('http')) {
      image = Image.network(
        imageUrl!,
        width: ScreenUtil().setWidth(40),
        height: ScreenUtil().setHeight(40),
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const Icon(Icons.person),
      );
    } else {
      image = Image.asset(
        imageUrl!,
        width: ScreenUtil().setWidth(40),
        height: ScreenUtil().setHeight(40),
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const Icon(Icons.person),
      );
    }

    return ListTile(
      // Clickable: opens the DetailScreen (same behavior as the PostCard)
      onTap: atProfile
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    userName: name,
                    postContent: description,
                    date: date,
                    numOfLikes: numOfLikes,
                    imageUrl: postImageUrl ?? '',
                    profileImageUrl: imageUrl ?? '',
                  ),
                ),
              );
            },
      contentPadding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(16),
        vertical: ScreenUtil().setHeight(6),
      ),
      leading: icon ??
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: image,
          ),
      title: CustomText(
        text: '$name • $post',
        fontSize: ScreenUtil().setSp(14),
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      subtitle: CustomText(
        text: description,
        fontSize: ScreenUtil().setSp(12),
        color: Colors.grey[700]!,
      ),
    );
  }
}