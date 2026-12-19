import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/post_card.dart';

// Sample posts. imageUrl / profileImageUrl can be an asset path or a network
// link; an empty string means "no image" (PostCard falls back to a person icon).
const List<Map<String, dynamic>> sampleNewsFeedPosts = [
  {
    'userName': 'Jungkook Jeon',
    'postContent': 'Hi army! I miss you all so much! <3',
    'numOfLikes': 1000000,
    'date': 'December 7',
    'imageUrl': 'assets/images/jungkook.jpg',
    'profileImageUrl': 'assets/images/jk.jpg',
  },
  {
    'userName': 'Jungwon Garden',
    'postContent': 'Engene let\'s go! ♡',
    'numOfLikes': 900067,
    'date': 'December 2',
    'imageUrl': 'assets/images/jungwon.jpg',
    'profileImageUrl': 'assets/images/jw.jpg',
  },
  {
    'userName': 'Jimin Park',
    'postContent': 'Hey army!',
    'numOfLikes': 900590,
    'date': 'December 2',
    'imageUrl': '',
    'profileImageUrl': 'assets/images/jimin.jpeg',
  },
  {
    'userName': 'Kim Namjoon',
    'postContent': 'Wassup Army ♡',
    'numOfLikes': 100059,
    'date': 'September 15',
    'imageUrl': '',
    'profileImageUrl': 'assets/images/rm.jpeg',
  },
  {
    'userName': 'Jennie Kim',
    'postContent': 'Hi Blinks! How are you all doing? Miss you so much <3',
    'numOfLikes': 900067,
    'date': 'December 2',
    'imageUrl': 'assets/images/jen.jpg',
    'profileImageUrl': 'assets/images/jenn.jpg',
  },
  {
    'userName': 'Chou Tzuyu',
    'postContent': 'Bleh',
    'numOfLikes': 600045,
    'date': 'November 18',
    'imageUrl': '',
    'profileImageUrl': 'assets/images/tzuyu.jpg',
  },
  {
    'userName': 'Jisoo Rabbit Kim',
    'postContent': 'Do yall want carrots',
    'numOfLikes': 95637,
    'date': 'January 16',
    'imageUrl': '',
    'profileImageUrl': 'assets/images/jichu.jpeg',
  },
  {
    'userName': 'Love, Karina',
    'postContent': '아 보고싶다아아아아아아아!!!!!!!!!',
    'numOfLikes': 80937,
    'date': 'October 28',
    'imageUrl': 'assets/images/kar2.jpg',
    'profileImageUrl': 'assets/images/kar.jpeg',
  },
  {
    'userName': 'Minjeong Kim',
    'postContent': 'Hi, we are aespo',
    'numOfLikes': 76067,
    'date': 'December 2',
    'imageUrl': '',
    'profileImageUrl': 'assets/images/wint.jpeg',
  },
  {
    'userName': 'Minji Kim',
    'postContent':
        'Hi Bunnies! Miss you all, hope to see you all again soon <3',
    'numOfLikes': 68090,
    'date': 'April 21',
    'imageUrl': 'assets/images/minji.jpg',
    'profileImageUrl': 'assets/images/min.jpeg',
  },
  {
    'userName': 'Hanni Bar',
    'postContent': '<3',
    'numOfLikes': 967788,
    'date': 'March 17',
    'imageUrl': 'assets/images/han.jpg',
    'profileImageUrl': 'assets/images/hanni.jpg',
  },
];

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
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
      child: Scrollbar(
        controller: _scrollController,
        thumbVisibility: true,
        child: ListView.builder(
          controller: _scrollController,
          primary: false,
          itemCount: sampleNewsFeedPosts.length,
          itemBuilder: (context, index) {
            final post = sampleNewsFeedPosts[index];
            return PostCard(
              userName: post['userName'] as String,
              postContent: post['postContent'] as String,
              numOfLikes: post['numOfLikes'] as int,
              date: post['date'] as String,
              imageUrl: post['imageUrl'] as String,
              profileImageUrl: post['profileImageUrl'] as String,
            );
          },
        ),
      ),
    );
  }
}
