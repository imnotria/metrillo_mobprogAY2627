import '../widgets/custom_info.dart' as notif;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Notifications now match the posts shown in the newsfeed:
// (name, post, description, avatar)
const List<(String, String, String, String)> _notifications = [
  ('Kyle Batumbakal', 'new SDG unlocked', 'liked your post',
      'assets/images/monkey.jpg'),
  ('NeoKim Gonzalez', 'For Sale! Ilocos Longgansa', 'commented on your post',
      'assets/images/goat.png'),
  ('Maria Marias', 'Finals week survival mode: ON', 'shared your post',
      'assets/images/Rabbit.png'),
  ('Juan Dela Cruz', 'Roadtrip to Ilocos with the barkada!',
      'tagged you in a post', 'assets/images/Horse.png'),
  ('Juju Mary', 'Milo Everyday', 'liked your comment',
      'assets/images/Dog.png'),
  ('Paolo never', 'Lab activity 2 done. Finally.', 'commented on your post',
      'assets/images/donkey.jpeg'),
  ('Bea who', 'Sunset by the bay never gets old.', 'liked your photo',
      'assets/images/Cat.png'),
  ('Carlo LOLO', 'Anyone have notes for Mobile Programming?',
      'replied to your comment', 'assets/images/Rabbit.png'),
  ('Koe Navarro', 'Merienda time! Banana cue for everyone.',
      'liked your post', 'assets/images/donkey.jpeg'),
  ('Miguel Lito', 'Everyday Stress.', 'mentioned you in a comment',
      'assets/images/Horse.png'),
  ('Kyle Batumbakal', 'new SDG unlocked', 'commented on your post',
      'assets/images/monkey.jpg'),
  ('NeoKim Gonzalez', 'For Sale! Ilocos Longgansa', 'liked your comment',
      'assets/images/goat.png'),
  ('Maria Marias', 'Finals week survival mode: ON', 'liked your post',
      'assets/images/Rabbit.png'),
  ('Juan Dela Cruz', 'Roadtrip to Ilocos with the barkada!',
      'liked your photo', 'assets/images/Horse.png'),
  ('Juju Mary', 'Milo Everyday', 'shared your post', 'assets/images/Dog.png'),
  ('Paolo never', 'Lab activity 2 done. Finally.', 'liked your comment',
      'assets/images/donkey.jpeg'),
  ('Bea who', 'Sunset by the bay never gets old.', 'tagged you in a photo',
      'assets/images/Cat.png'),
  ('Carlo LOLO', 'Anyone have notes for Mobile Programming?',
      'liked your post', 'assets/images/Rabbit.png'),
  ('Koe Navarro', 'Merienda time! Banana cue for everyone.',
      'commented on your photo', 'assets/images/donkey.jpeg'),
  ('Miguel Lito', 'Everyday Stress.', 'replied to your comment',
      'assets/images/Horse.png'),
];

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final (name, post, description, avatar) = _notifications[index];
          return notif.CustomInformation(
            name: name,
            post: post,
            description: description,
            imageUrl: avatar, // asset or network; falls back to an icon
          );
        },
      ),
    );
  }
}