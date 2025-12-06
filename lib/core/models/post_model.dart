class PostModel {
  final String id;
  final String userName;
  final String userAvatar;
  final String content;
  final String? imageUrl;
  final int likes;
  final int comments;
  final DateTime timestamp;

  PostModel({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.content,
    this.imageUrl,
    this.likes = 0,
    this.comments = 0,
    required this.timestamp,
  });
}
