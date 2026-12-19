import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_info.dart';
import 'newsfeed_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: APP_BACKGROUND,
      width: ScreenUtil().screenWidth,
      child: Scrollbar(
        controller: _scrollController,
        thumbVisibility: true,
        child: ListView.separated(
          controller: _scrollController,
          primary: false,
          itemCount: sampleNewsFeedPosts.length,
          itemBuilder: (context, index) {
            final post = sampleNewsFeedPosts[index];
            return CustomInformation(
              name: post['userName'] as String,
              post: post['date'] as String,
              description: post['postContent'] as String,
              date: post['date'] as String,
              numOfLikes: post['numOfLikes'] as int,
              imageUrl: post['imageUrl'] as String,
              profileImageUrl: post['profileImageUrl'] as String,
            );
          },
          separatorBuilder: (context, index) => const Divider(height: 1),
        ),
      ),
    );
  }
}
