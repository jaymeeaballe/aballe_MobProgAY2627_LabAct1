class PostData {
  const PostData({
    required this.userName,
    required this.postContent,
    required this.numOfLikes,
    required this.date,
    required this.hasImage,
    this.imageAsset,
    this.imageUrl,
    this.avatarAsset,
    this.avatarUrl,
  });

  final String userName;
  final String postContent;
  final int numOfLikes;
  final String date;
  final bool hasImage;
  final String? imageAsset;
  final String? imageUrl;
  final String? avatarAsset;
  final String? avatarUrl;
}
