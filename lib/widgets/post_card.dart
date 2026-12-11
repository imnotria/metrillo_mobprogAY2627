import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';
import '../screens/detail_screen.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
    );
  }
}

class LikeButton extends StatefulWidget {
  const LikeButton({super.key, required this.initialLikes});

  final int initialLikes;

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  late int likes = widget.initialLikes;
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return ActionButton(
      icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
      label: likes.toString(),
      onPressed: () {
        setState(() {
          isLiked = !isLiked;
          likes += isLiked ? 1 : -1;
        });
      },
    );
  }
}

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;
  final String? avatarPath;
  // Profile photo of account owner
  final String ownerAvatarPath;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.imagePath,
    this.avatarPath,
    this.ownerAvatarPath = 'assets/images/donkey.jpeg',
  });

  Widget _buildAvatar(String? path) {
    final ImageProvider? provider = path == null
        ? null
        : path.startsWith('http')
            ? NetworkImage(path)
            : AssetImage(path);

    return CircleAvatar(
      radius: ScreenUtil().setWidth(18),
      backgroundColor: Colors.grey[300],
      backgroundImage: provider,
      onBackgroundImageError: path != null
          ? (exception, stackTrace) {
              debugPrint('Failed to load avatar ($path): $exception');
            }
          : null,
      child: path == null
          ? const Icon(Icons.person, color: Colors.black54)
          : null,
    );
  }

  Widget _buildPostImage() {
    if (!hasImage) return const SizedBox.shrink();

    final double height = ScreenUtil().setHeight(250);

    if (imagePath == null) {
      return SizedBox(
        height: height,
        width: double.infinity,
        child: const Placeholder(),
      );
    }

    final Widget image = imagePath!.startsWith('http')
        ? Image.network(
            imagePath!,
            width: double.infinity,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Placeholder(),
          )
        : Image.asset(
            imagePath!,
            width: double.infinity,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Placeholder(),
          );

    return ClipRRect(
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
      child: image,
    );
  }

  // Enhancement 1: open the DetailScreen (same as CustomInformation)
  void _openDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes,
          imageUrl: hasImage ? (imagePath ?? '') : '',
          profileImageUrl: avatarPath ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      // Enhancement 1: whole card is clickable
      child: InkWell(
        onTap: () => _openDetail(context),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildAvatar(avatarPath),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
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
                            size: ScreenUtil().setSp(15),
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

              // Post content
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),

              SizedBox(height: ScreenUtil().setHeight(5)),

              _buildPostImage(),

              // Action buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  LikeButton(initialLikes: numOfLikes),
                  ActionButton(
                    icon: Icons.comment,
                    label: 'Comment',
                    onPressed: () {},
                  ),
                  ActionButton(
                    icon: Icons.redo,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ],
              ),

              Row(
                children: [
                  _buildAvatar(ownerAvatarPath),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(25),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius:
                            BorderRadius.circular(ScreenUtil().setSp(10)),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenUtil().setHeight(10)),

              CustomText(
                text: 'View comments',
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