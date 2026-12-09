import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.onTap,
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
    this.avatarUrl,
  });

  final VoidCallback onTap;
  final String name;
  final String post;
  final String description;
  final String? avatarAsset;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    final asset = avatarAsset?.trim();
    final url = avatarUrl?.trim();

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundColor: APP_PRIMARY_LIGHT,
              child: asset != null && asset.isNotEmpty
                  ? ClipOval(
                      child: Image.asset(
                        asset,
                        width: ScreenUtil().setWidth(50),
                        height: ScreenUtil().setHeight(50),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.person,
                          size: ScreenUtil().setSp(30),
                          color: APP_PRIMARY_DARK,
                        ),
                      ),
                    )
                  : url != null && url.isNotEmpty
                  ? ClipOval(
                      child: Image.network(
                        url,
                        width: ScreenUtil().setWidth(50),
                        height: ScreenUtil().setHeight(50),
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.person,
                          size: ScreenUtil().setSp(30),
                          color: APP_PRIMARY_DARK,
                        ),
                      ),
                    )
                  : Icon(
                      Icons.person,
                      size: ScreenUtil().setSp(30),
                      color: APP_PRIMARY_DARK,
                    ),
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
