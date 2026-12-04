import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.onTap,
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
  });

  final VoidCallback onTap;
  final String name;
  final String post;
  final String description;
  final String? avatarAsset;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: APP_PRIMARY_LIGHT,
              backgroundImage: avatarAsset == null
                  ? null
                  : AssetImage(avatarAsset!),
              child: avatarAsset == null
                  ? Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(30),
                      color: APP_PRIMARY_DARK,
                    )
                  : null,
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
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: APP_MUTED_TEXT,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            const Spacer(),
            const Icon(Icons.more_horiz, color: APP_TEXT),
          ],
        ),
      ),
    );
  }
}
