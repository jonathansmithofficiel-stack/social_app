import '../models/post_model.dart';
import '../models/story_model.dart';

List<PostModel> posts = [
  PostModel(
    username: "John Doe",
    content: "Behind the scenes ✨",
    image: "https://picsum.photos/400/300",
    likes: 120,
    comments: 40,
  ),
  PostModel(
    username: "Sarah",
    content: "New product launch 🚀",
    image: "https://picsum.photos/400/301",
    likes: 300,
    comments: 80,
  ),
];

List<StoryModel> stories = [
  StoryModel(username: "Instagram", image: "https://picsum.photos/200"),
  StoryModel(username: "Facebook", image: "https://picsum.photos/201"),
  StoryModel(username: "TikTok", image: "https://picsum.photos/202"),
];
