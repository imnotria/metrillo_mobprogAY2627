import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

/// The main user's display name. Change this to your own name.
const String kMyName = 'NeoKyKiN';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Main user's profile picture: same donkey used in the newsfeed.
  static const String _donkey = 'assets/images/donkey.jpeg';
  // Cover photo: ilocos.
  static const String _cover = 'assets/images/IlocosN.png';

  static const List<String> _tabs = ['Posts', 'About', 'Photos'];
  int _tab = 0;

  /// Handles network, asset, and empty values with a fallback.
  Widget _img(String? path, {BoxFit fit = BoxFit.cover}) {
    final fallback = Container(
      color: Colors.grey[300],
      child: const Icon(Icons.image_not_supported, color: Colors.grey),
    );
    if (path == null || path.isEmpty) return fallback;
    if (path.startsWith('http')) {
      return Image.network(path,
          fit: fit, errorBuilder: (_, __, ___) => fallback);
    }
    return Image.asset(path, fit: fit, errorBuilder: (_, __, ___) => fallback);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  height: ScreenUtil().setHeight(200),
                  width: double.infinity,
                  child: _img(_cover),
                ),
                Positioned(
                  bottom: -40,
                  left: ScreenUtil().setWidth(16),
                  child: CircleAvatar(
                    radius: 44,
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: SizedBox(
                          width: 80, height: 80, child: _img(_donkey)),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(48)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: kMyName,
                    fontSize: ScreenUtil().setSp(20),
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(6)),
                  Row(
                    children: [
                      CustomText(
                        text: '1M',
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomText(
                        text: 'followers',
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(8)),
                      Icon(Icons.circle,
                          size: ScreenUtil().setSp(5), color: Colors.grey),
                      SizedBox(width: ScreenUtil().setWidth(8)),
                      CustomText(
                        text: '1',
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      SizedBox(width: ScreenUtil().setWidth(4)),
                      CustomText(
                        text: 'following',
                        fontSize: ScreenUtil().setSp(15),
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(12)),
                  Row(
                    children: [
                      CustomButton(
                        buttonType: 'elevated',
                        buttonName: 'Follow',
                        fontColor: Colors.black,
                        onPressed: () {},
                      ),
                      SizedBox(width: ScreenUtil().setWidth(10)),
                      CustomButton(
                        buttonType: 'outlined',
                        buttonName: 'Message',
                        fontColor: Colors.black,
                        outlineColor: Colors.grey,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            _tabBar(),
            const Divider(height: 1),
            _tabContent(),
          ],
        ),
      ),
    );
  }

  /// Simple custom tab bar. (Flutter's TabBar needs MaterialLocalizations,
  /// which caused the red error screen, so this avoids it.)
  Widget _tabBar() {
    return Row(
      children: List.generate(_tabs.length, (i) {
        final bool selected = i == _tab;
        return Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _tab = i),
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(
                vertical: ScreenUtil().setHeight(12),
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selected ? Colors.blue : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: CustomText(
                text: _tabs[i],
                fontSize: ScreenUtil().setSp(15),
                fontWeight: selected ? FontWeight.bold : FontWeight.w400,
                color: selected ? Colors.black : Colors.grey,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _tabContent() {
    switch (_tab) {
      case 1:
        return _about();
      case 2:
        return _photos();
      default:
        return _posts();
    }
  }

  Widget _posts() {
    return Column(
      children: [
        NewsFeedCard(
          userName: kMyName,
          postContent: 'Kamusta',
          numOfLikes: 100,
          date: 'October 11',
          avatarPath: _donkey,
        ),
        NewsFeedCard(
          userName: kMyName,
          postContent: 'Sunset by the bay never gets old.',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imagePath: 'assets/images/sunset.png',
          avatarPath: _donkey,
        ),
        NewsFeedCard(
          userName: kMyName,
          postContent: 'Roadtrip to Ilocos with the barkada!',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imagePath: 'assets/images/IlocosN.png',
          avatarPath: _donkey,
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Works',
          post: 'Krusty Crab',
          description: 'Description',
          imageUrl: 'https://picsum.photos/id/1062/200/200',
        ),
        CustomInformation(
          name: 'Graduated',
          post: 'National University',
          description: 'BSIT MWA',
          imageUrl: 'assets/images/NUCCITLogo_Black.png',
        ),
        CustomInformation(
          name: 'In a relationship',
          post: 'Manila',
          description: 'since 2001',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    const photos = [
      'assets/images/donkey.jpeg',
      'assets/images/Rabbit.png',
      'assets/images/sunset.png',
      'assets/images/ilocos.jpeg',
      'assets/images/IlocosN.png',
      'assets/images/que.png',
    ];
    return GridView.count(
      primary: false,
      shrinkWrap: true, // size to its content inside the scroll view
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: [for (final p in photos) _img(p)],
    );
  }
}