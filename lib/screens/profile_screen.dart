import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

import '../constants.dart';

// Posts shown in the Posts and Photos tabs of the profile.
const List<Map<String, dynamic>> profilePosts = [
  {
    'userName': 'Jaymee Aballe',
    'postContent': 'my bangpink heart 🥹',
    'numOfLikes': 795236,
    'date': 'December 9',
    'imageUrl': 'assets/images/jk.jpeg',
    'profileImageUrl': 'assets/images/me.jpg',
  },
  {
    'userName': 'Jaymee Aballe',
    'postContent': 'lily 🐶',
    'numOfLikes': 113234,
    'date': 'December 8',
    'imageUrl': 'assets/images/lily.jpg',
    'profileImageUrl': 'assets/images/me.jpg',
  },
  {
    'userName': 'Jaymee Aballe',
    'postContent': 'missing jill, run free our angel. hope youre with mom, lala, jackson, and bella now. we love you and miss you so much. 💔',
    'numOfLikes': 124213,
    'date': 'December 6',
    'imageUrl': 'assets/images/jill.jpg',
    'profileImageUrl': 'assets/images/me.jpg',
  },
  {
    'userName': 'Jaymee Aballe',
    'postContent': 'when in boracay <3',
    'numOfLikes': 118722,
    'date': 'November 24',
    'imageUrl': 'assets/images/bora.jpg',
    'profileImageUrl': 'assets/images/me.jpg',
  },
  {
    'userName': 'Jaymee Aballe',
    'postContent': 'Happy birthday to me.',
    'numOfLikes': 993475,
    'date': 'October 24',
    'imageUrl': 'assets/images/bday.jpg',
    'profileImageUrl': 'assets/images/me.jpg',
  },
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _profileName = 'Jaymee Aballe';
  static const _followerCount = '1M';
  static const _followingCount = '1';
  static const _aboutText =
      'memento vivere, A kpop enthusiast, and an IT student.';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://picsum.photos/id/1018/800/400',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage('assets/images/me.jpg'),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: _followerCount,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: _followingCount,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: APP_PRIMARY_DARK,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    if (profilePosts.isEmpty) {
      return const Center(child: Text('No posts yet'));
    }

    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 8),
      children: profilePosts.map((post) {
        return PostCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          date: post['date'] as String,
          imageUrl: post['imageUrl'] as String,
          profileImageUrl: post['profileImageUrl'] as String,
        );
      }).toList(),
    );
  }

  Widget _about() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.person_outline),
            title: Text('Name'),
            subtitle: Text(_profileName),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.edit_note),
            title: Text('Bio'),
            subtitle: Text(_aboutText),
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    final photos = profilePosts
        .where((post) => (post['imageUrl'] as String).trim().isNotEmpty)
        .toList();

    if (photos.isEmpty) {
      return const Center(child: Text('No photos'));
    }

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) {
        final provider = imageProviderFor(photos[index]['imageUrl'] as String);

        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: provider == null
              ? _photoPlaceholder()
              : Image(
                  image: provider,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _photoPlaceholder(),
                ),
        );
      },
    );
  }

  Widget _photoPlaceholder() {
    return const ColoredBox(
      color: APP_PRIMARY_LIGHT,
      child: Center(child: Icon(Icons.image, color: APP_PRIMARY_DARK)),
    );
  }
}
