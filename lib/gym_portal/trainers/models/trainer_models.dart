class TrainerPost {
  final String trainerName;
  final String trainerAvatar;
  final String timeAgo;
  final String content;
  final String? image;
  final int likes;
  final int comments;

  TrainerPost({
    required this.trainerName,
    required this.trainerAvatar,
    required this.timeAgo,
    required this.content,
    this.image,
    required this.likes,
    required this.comments,
  });
}

class Trainer {
  final String name;
  final String specialty;
  final String avatar;
  final double rating;
  final String bio;

  Trainer({
    required this.name,
    required this.specialty,
    required this.avatar,
    required this.rating,
    required this.bio,
  });
}
