import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    Widget image;
    if (imageUrl == null) {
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