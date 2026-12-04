import 'package:material_ui/material_ui.dart';

import '../constants.dart';

class NewsFeedPost {
  const NewsFeedPost({
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    required this.hasImage,
    this.imageAsset,
    this.avatarAsset,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String? imageAsset;
  final String? avatarAsset;
}

const sampleNewsFeedPosts = <NewsFeedPost>[
  NewsFeedPost(
    userName: 'JK',
    postContent: '집에 갔다가 자고',
    numOfLikes: 1000000,
    date: 'October 11',
    hasImage: true,
    imageAsset: 'assets/images/jungkook.jpg',
    avatarAsset: 'assets/images/jk.jpg',
  ),
  NewsFeedPost(
    userName: 'Jungwon Yang',
    postContent: '날이 많이 찹니다 감기 조심하십시오♡',
    numOfLikes: 900067,
    date: 'December 2',
    hasImage: true,
    imageAsset: 'assets/images/jungwon.jpg',
    avatarAsset: 'assets/images/jw.jpg',
  ),
  NewsFeedPost(
    userName: 'Jimin Park',
    postContent: 'Hi Army! Miss you all ♡',
    numOfLikes: 900590,
    date: 'December 2',
    hasImage: false,
    avatarAsset: 'assets/images/jimin.jpeg',
  ),
  NewsFeedPost(
    userName: 'Kim Namjoon',
    postContent: 'Wassup Army ♡',
    numOfLikes: 100059,
    date: 'September 15',
    hasImage: false,
    avatarAsset: 'assets/images/rm.jpeg',
  ),
  NewsFeedPost(
    userName: 'Jennie Kim',
    postContent: 'Hi Blinks! How are you all doing? Miss you so much <3',
    numOfLikes: 900067,
    date: 'December 2',
    hasImage: true,
    imageAsset: 'assets/images/jen.jpg',
    avatarAsset: 'assets/images/jenn.jpg',
  ),
  NewsFeedPost(
    userName: 'Chou Tzuyu',
    postContent: 'Bleh',
    numOfLikes: 600045,
    date: 'November 18',
    hasImage: false,
    avatarAsset: 'assets/images/tzuyu.jpg',
  ),
  NewsFeedPost(
    userName: 'Jisoo Rabbit Kim',
    postContent: 'Do yall want carrots',
    numOfLikes: 95637,
    date: 'January 16',
    hasImage: false,
    avatarAsset: 'assets/images/jichu.jpeg',
  ),
  NewsFeedPost(
    userName: 'Love, Karina',
    postContent: '아 보고싶다아아아아아아아!!!!!!!!!',
    numOfLikes: 80937,
    date: 'October 28',
    hasImage: true,
    imageAsset: 'assets/images/kar2.jpg',
    avatarAsset: 'assets/images/kar.jpeg',
  ),
  NewsFeedPost(
    userName: 'Minjeong Kim',
    postContent: 'Hi, we are aespo',
    numOfLikes: 76067,
    date: 'December 2',
    hasImage: false,
    avatarAsset: 'assets/images/wint.jpeg',
  ),
  NewsFeedPost(
    userName: 'Minji Kim',
    postContent: 'Hi Bunnies! Miss you all, hope to see you all again soon <3',
    numOfLikes: 68090,
    date: 'April 21',
    hasImage: true,
    imageAsset: 'assets/images/minji.jpg',
    avatarAsset: 'assets/images/min.jpeg',
  ),
  NewsFeedPost(
    userName: 'Hanni Bar',
    postContent: '<3',
    numOfLikes: 967788,
    date: 'March 17',
    hasImage: true,
    imageAsset: 'assets/images/han.jpg',
    avatarAsset: 'assets/images/hanni.jpg',
  ),
];

class NewsFeedCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String? imageAsset;
  final String? avatarAsset;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.hasImage = false,
    this.imageAsset,
    this.avatarAsset,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  Widget buildAvatar() {
    return CircleAvatar(
      radius: 22,
      backgroundColor: APP_PRIMARY_LIGHT,
      backgroundImage: widget.avatarAsset != null
          ? AssetImage(widget.avatarAsset!)
          : null,
      child: widget.avatarAsset == null
          ? const Icon(Icons.person, color: APP_PRIMARY_DARK)
          : null,
    );
  }

  Widget buildPostImage() {
    if (!widget.hasImage) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 250, minHeight: 180),
      margin: const EdgeInsets.only(top: 12),
      child: widget.imageAsset != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                widget.imageAsset!,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(Icons.image, size: 60, color: APP_PRIMARY_DARK),
                  );
                },
              ),
            )
          : const SizedBox(
              height: 200,
              child: Center(
                child: Icon(Icons.image, size: 60, color: APP_PRIMARY_DARK),
              ),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      color: APP_SURFACE,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                buildAvatar(),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: const TextStyle(
                          color: APP_TEXT,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        widget.date,
                        style: TextStyle(color: APP_MUTED_TEXT, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: APP_TEXT),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              widget.postContent,
              style: const TextStyle(fontSize: 14, color: APP_TEXT),
            ),
            buildPostImage(),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.thumb_up, color: APP_PRIMARY_DARK, size: 17),
                const SizedBox(width: 5),
                Text('$likes', style: const TextStyle(color: APP_TEXT)),
                const Spacer(),
                const Text('Comments', style: TextStyle(color: APP_TEXT)),
              ],
            ),
            const Divider(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      setState(() {
                        if (isLiked) {
                          likes--;
                        } else {
                          likes++;
                        }
                        isLiked = !isLiked;
                      });
                    },
                    icon: Icon(
                      isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                      color: isLiked ? APP_PRIMARY_DARK : APP_MUTED_TEXT,
                    ),
                    label: Text(
                      'Like',
                      style: TextStyle(
                        color: isLiked ? APP_PRIMARY_DARK : APP_MUTED_TEXT,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Comment button clicked!'),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.comment_outlined,
                      color: APP_MUTED_TEXT,
                    ),
                    label: const Text(
                      'Comment',
                      style: TextStyle(color: APP_MUTED_TEXT),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.share_outlined,
                      color: APP_MUTED_TEXT,
                    ),
                    label: const Text(
                      'Share',
                      style: TextStyle(color: APP_MUTED_TEXT),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => NewsFeedScreenState();
}

class NewsFeedScreenState extends State<NewsFeedScreen> {
  late final ScrollController _scrollController = ScrollController();
  late final List<GlobalKey> _postKeys = List.generate(
    sampleNewsFeedPosts.length,
    (_) => GlobalKey(),
  );

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> scrollToPost(int index) async {
    final postContext = _postKeys[index].currentContext;
    if (postContext == null) {
      throw StateError('The requested post is not available.');
    }

    await Scrollable.ensureVisible(
      postContext,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      alignment: 0.05,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _scrollController,
      thumbVisibility: true,
      child: SingleChildScrollView(
        controller: _scrollController,
        primary: false,
        child: Column(
          children: List.generate(sampleNewsFeedPosts.length, (index) {
            final post = sampleNewsFeedPosts[index];
            return NewsFeedCard(
              key: _postKeys[index],
              userName: post.userName,
              postContent: post.postContent,
              numOfLikes: post.numOfLikes,
              date: post.date,
              hasImage: post.hasImage,
              imageAsset: post.imageAsset,
              avatarAsset: post.avatarAsset,
            );
          }),
        ),
      ),
    );
  }
}
