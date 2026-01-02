class PostEntity {
  final String userName;
  final String userImage;
  final String timeAgo;
  final List<String> postImages;
  final String likes;
  final String comments;

  PostEntity({
    required this.userName,
    required this.userImage,
    required this.timeAgo,
    required this.postImages,
    required this.likes,
    required this.comments,
  });
}
