import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

/// Formerly `Notification` (Lab 2/3). Tapping it opens the [DetailScreen]
/// unless [atProfile] is true.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    required this.numOfLikes,
    this.icon = const Icon(Icons.person, color: APP_PRIMARY_DARK),
    this.profileImageUrl = '',
    this.imageUrl = '',
    this.atProfile = false,
  });

  final String name;
  final String post; // shown as "Posted: ..."
  final String description; // the post content
  final Icon icon; // fallback when there is no profile image
  final String profileImageUrl;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final bool atProfile;

  @override
  Widget build(BuildContext context) {
    final avatar = imageProviderFor(profileImageUrl);

    return InkWell(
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
                    imageUrl: imageUrl,
                    profileImageUrl: profileImageUrl,
                  ),
                ),
              );
            },
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            // Enhancement 2: the notification icon is an image,
            // and falls back to a person icon when there is no image.
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: APP_PRIMARY_LIGHT,
              backgroundImage: avatar,
              onBackgroundImageError: avatar == null ? null : (_, _) {},
              child: avatar == null ? icon : null,
            ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: APP_TEXT,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: APP_TEXT,
                  ),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: ScreenUtil().setSp(12),
                      color: APP_MUTED_TEXT,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz, color: APP_TEXT),
          ],
        ),
      ),
    );
  }
}
