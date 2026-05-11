class PostModel {
  final String username;
  final String content;
  final String image;
  final int likes;
  final int comments;

  PostModel({
    required this.username,
    required this.content,
    required this.image,
    required this.likes,
    required this.comments,
  });
}
