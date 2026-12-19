import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int numOfLikes;

  @override
  void initState() {
    super.initState();
    numOfLikes = widget.numOfLikes;
  }

  @override
  Widget build(BuildContext context) {
    final postImage = imageProviderFor(widget.imageUrl);
    final avatar = imageProviderFor(widget.profileImageUrl);

    return Scaffold(
      backgroundColor: APP_BACKGROUND,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: APP_PRIMARY_LIGHT,
        foregroundColor: APP_PRIMARY_DARK,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: APP_TEXT,
        ),
      ),
      body: Container(
        color: APP_SURFACE,
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (postImage != null)
                Image(
                  image: postImage,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => SizedBox(
                    height: ScreenUtil().setHeight(200),
                    child: const Center(
                      child: Icon(
                        Icons.image,
                        size: 60,
                        color: APP_PRIMARY_DARK,
                      ),
                    ),
                  ),
                ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil().setSp(25),
                      backgroundColor: APP_PRIMARY_LIGHT,
                      backgroundImage: avatar,
                      onBackgroundImageError: avatar == null ? null : (_, _) {},
                      child: avatar == null
                          ? const Icon(Icons.person, color: APP_PRIMARY_DARK)
                          : null,
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: widget.userName,
                            fontSize: ScreenUtil().setSp(20),
                            color: APP_TEXT,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              CustomText(
                                text: widget.date,
                                fontSize: ScreenUtil().setSp(15),
                                color: APP_MUTED_TEXT,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(3)),
                              Icon(
                                Icons.public,
                                color: APP_MUTED_TEXT,
                                size: ScreenUtil().setSp(18),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz, color: APP_TEXT),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                alignment: Alignment.centerLeft,
                child: CustomText(
                  text: widget.postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: APP_TEXT,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(30)),
              const Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Enhancement 3: the number of likes goes up on every tap.
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          numOfLikes++;
                        });
                      },
                      icon: const Icon(Icons.thumb_up, color: APP_PRIMARY_DARK),
                      label: CustomText(
                        text: (numOfLikes == 0)
                            ? 'Like'
                            : numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: APP_PRIMARY_DARK,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.comment, color: APP_PRIMARY_DARK),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: APP_PRIMARY_DARK,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.redo, color: APP_PRIMARY_DARK),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: APP_PRIMARY_DARK,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
