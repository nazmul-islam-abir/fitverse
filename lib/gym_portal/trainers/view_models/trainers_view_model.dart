import 'package:flutter/material.dart';
import '../models/trainer_models.dart';

class TrainersViewModel extends ChangeNotifier {
  final List<Trainer> topTrainers = [
    Trainer(
      name: 'Sarah Dracos',
      specialty: 'Powerlifting Coach',
      avatar: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOGppZwyaRMYHggngWycMaZcR7HKAmpNmrp706j0Lo8xszfgQl_r2fzDo&s=10',
      rating: 4.9,
      bio: 'Helping athletes break records for over 10 years.',
    ),
    Trainer(
      name: 'Marcus Thorne',
      specialty: 'HIIT & Mobility',
      avatar: 'https://images.pexels.com/photos/16216617/pexels-photo-16216617/free-photo-of-man-and-jar-midair.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500',
      rating: 4.8,
      bio: 'Expert in functional movements and high intensity recovery.',
    ),
  ];

  final List<TrainerPost> posts = [
    TrainerPost(
      trainerName: 'Sarah Dracos',
      trainerAvatar: 'https://st2.depositphotos.com/1518767/8492/i/450/depositphotos_84922506-stock-photo-man-adding-supplement-from-tin.jpg',
      timeAgo: '2h ago',
      content: 'Explosive power day! Focus on that vertical drive. Remember, form is everything when you are pushing limits. 🚀',
      image: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=600',
      likes: 942,
      comments: 31,
    ),
    TrainerPost(
      trainerName: 'Marcus Thorne',
      trainerAvatar: 'https://st3.depositphotos.com/5311026/13626/i/450/depositphotos_136264870-stock-photo-muscular-man-with-protein-drink.jpg',
      timeAgo: '5h ago',
      content: 'New blog post: Why mobility is the secret to longevity. Check the link in my bio! #MusclePower',
      likes: 520,
      comments: 12,
    ),
  ];
}
