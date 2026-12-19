import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../screens/detail_screen.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final String imageUrl; // asset path or http(s) link, '' = no image
  final String profileImageUrl; // asset path or http(s) link, '' = person icon

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  Widget buildAvatar() {
    final avatar = imageProviderFor(widget.profileImageUrl);

    return CircleAvatar(
      radius: 22,
      backgroundColor: APP_PRIMARY_LIGHT,
      backgroundImage: avatar,
      onBackgroundImageError: avatar == null ? null : (_, _) {},
      child: avatar == null
          ? const Icon(Icons.person, color: APP_PRIMARY_DARK)
          : null,
    );
  }

  Widget buildPostImage() {
    final provider = imageProviderFor(widget.imageUrl);
    if (provider == null) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 250, minHeight: 180),
      margin: const EdgeInsets.only(top: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image(
          image: provider,
          width: double.infinity,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => _imagePlaceholder(),
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return const SizedBox(
      height: 200,
      child: Center(
        child: Icon(Icons.image, size: 60, color: APP_PRIMARY_DARK),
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
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: widget.userName,
                postContent: widget.postContent,
                date: widget.date,
                numOfLikes: likes,
                imageUrl: widget.imageUrl,
                profileImageUrl: widget.profileImageUrl,
              ),
            ),
          );
        },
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
      ),
    );
  }
}
