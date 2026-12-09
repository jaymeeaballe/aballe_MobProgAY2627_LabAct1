import 'package:material_ui/material_ui.dart';

import '../models/post_data.dart';
import '../widgets/post_card.dart';

typedef NewsFeedCard = PostCard;

const sampleNewsFeedPosts = <PostData>[
  PostData(
    userName: 'Jungkook Jeon',
    postContent: 'Hi army! I miss you all so much! <3',
    numOfLikes: 1000000,
    date: 'December 7',
    hasImage: true,
    imageAsset: 'assets/images/jungkook.jpg',
    avatarAsset: 'assets/images/jk.jpg',
  ),
  PostData(
    userName: 'Jungwon Garden',
    postContent: 'Engene let\'s go! ♡',
    numOfLikes: 900067,
    date: 'December 2',
    hasImage: true,
    imageAsset: 'assets/images/jungwon.jpg',
    avatarAsset: 'assets/images/jw.jpg',
  ),
  PostData(
    userName: 'Jimin Park',
    postContent: 'Hey army!',
    numOfLikes: 900590,
    date: 'December 2',
    hasImage: false,
    avatarAsset: 'assets/images/jimin.jpeg',
  ),
  PostData(
    userName: 'Kim Namjoon',
    postContent: 'Wassup Army ♡',
    numOfLikes: 100059,
    date: 'September 15',
    hasImage: false,
    avatarAsset: 'assets/images/rm.jpeg',
  ),
  PostData(
    userName: 'Jennie Kim',
    postContent: 'Hi Blinks! How are you all doing? Miss you so much <3',
    numOfLikes: 900067,
    date: 'December 2',
    hasImage: true,
    imageAsset: 'assets/images/jen.jpg',
    avatarAsset: 'assets/images/jenn.jpg',
  ),
  PostData(
    userName: 'Chou Tzuyu',
    postContent: 'Bleh',
    numOfLikes: 600045,
    date: 'November 18',
    hasImage: false,
    avatarAsset: 'assets/images/tzuyu.jpg',
  ),
  PostData(
    userName: 'Jisoo Rabbit Kim',
    postContent: 'Do yall want carrots',
    numOfLikes: 95637,
    date: 'January 16',
    hasImage: false,
    avatarAsset: 'assets/images/jichu.jpeg',
  ),
  PostData(
    userName: 'Love, Karina',
    postContent: '아 보고싶다아아아아아아아!!!!!!!!!',
    numOfLikes: 80937,
    date: 'October 28',
    hasImage: true,
    imageAsset: 'assets/images/kar2.jpg',
    avatarAsset: 'assets/images/kar.jpeg',
  ),
  PostData(
    userName: 'Minjeong Kim',
    postContent: 'Hi, we are aespo',
    numOfLikes: 76067,
    date: 'December 2',
    hasImage: false,
    avatarAsset: 'assets/images/wint.jpeg',
  ),
  PostData(
    userName: 'Minji Kim',
    postContent: 'Hi Bunnies! Miss you all, hope to see you all again soon <3',
    numOfLikes: 68090,
    date: 'April 21',
    hasImage: true,
    imageAsset: 'assets/images/minji.jpg',
    avatarAsset: 'assets/images/min.jpeg',
  ),
  PostData(
    userName: 'Hanni Bar',
    postContent: '<3',
    numOfLikes: 967788,
    date: 'March 17',
    hasImage: true,
    imageAsset: 'assets/images/han.jpg',
    avatarAsset: 'assets/images/hanni.jpg',
  ),
];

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
            return PostCard(
              key: _postKeys[index],
              userName: post.userName,
              postContent: post.postContent,
              numOfLikes: post.numOfLikes,
              date: post.date,
              hasImage: post.hasImage,
              imageAsset: post.imageAsset,
              imageUrl: post.imageUrl,
              avatarAsset: post.avatarAsset,
              avatarUrl: post.avatarUrl,
            );
          }),
        ),
      ),
    );
  }
}
