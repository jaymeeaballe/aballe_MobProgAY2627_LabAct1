import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'newsfeed_screen.dart';
import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: APP_BACKGROUND,
      width: ScreenUtil().screenWidth,
      child: Scrollbar(
        thumbVisibility: true,
        child: ListView.separated(
          itemCount: sampleNewsFeedPosts.length,
          itemBuilder: (context, index) {
            final post = sampleNewsFeedPosts[index];
            return notif.Notification(
              name: post.userName,
              post: post.postContent,
              description: post.date,
              avatarAsset: post.avatarAsset,
            );
          },
          separatorBuilder: (context, index) => const Divider(height: 1),
        ),
      ),
    );
  }
}
