import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_info.dart' as info;
import 'newsfeed_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key, required this.onPostTap});

  final ValueChanged<int> onPostTap;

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
            return info.CustomInfo(
              onTap: () => widget.onPostTap(index),
              name: post.userName,
              post: post.postContent,
              description: post.date,
              avatarAsset: post.avatarAsset,
              avatarUrl: post.avatarUrl,
            );
          },
          separatorBuilder: (context, index) => const Divider(height: 1),
        ),
      ),
    );
  }
}
