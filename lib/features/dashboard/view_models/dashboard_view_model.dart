import 'package:flutter/material.dart';

class GymEvent {
  final String title;
  final String date;
  final String imageUrl;
  final String location;
  final bool isClass;

  GymEvent({
    required this.title,
    required this.date,
    required this.imageUrl,
    required this.location,
    this.isClass = false,
  });
}

class FitnessNews {
  final String title;
  final String author;
  final String imageUrl;
  final String timeAgo;

  FitnessNews({required this.title, required this.author, required this.imageUrl, required this.timeAgo});
}

class DashboardViewModel extends ChangeNotifier {
  String get userName => 'Alex';
  double get dailyGoalProgress => 0.75;
  int get kcalBurned => 840;
  int get activeMinutes => 42;
  
  String get workoutTitle => 'HYPERTROPHY PEAK';
  int get workoutDay => 12;
  String get workoutFocus => 'Focus on explosive movements and time-under-tension for the posterior chain.';

  final List<GymEvent> events = [
    GymEvent(
      title: 'Powerlifting Meet 2024',
      date: 'Dec 15, 2024',
      location: 'Main Arena',
      imageUrl: 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=600',
    ),
    GymEvent(
      title: 'Power Lifting Class',
      date: 'Today • 16:00',
      location: 'Studio A • Coach Sarah',
      imageUrl: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=600',
      isClass: true,
    ),
    GymEvent(
      title: 'HIIT Blitz Class',
      date: 'Today • 18:00',
      location: 'Main Floor • Coach Mike',
      imageUrl: 'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?q=80&w=600',
      isClass: true,
    ),
    GymEvent(
      title: 'Yoga by the Beach',
      date: 'Jan 05, 2025',
      location: 'Miami Beach',
      imageUrl: 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=600',
    ),
  ];

  final List<FitnessNews> news = [
    FitnessNews(
      title: 'Science of Muscle Hypertrophy',
      author: 'Dr. Mike Isratel',
      timeAgo: '2h ago',
      imageUrl: 'https://images.meesho.com/images/products/906145264/wac9h_512.webp?width=512',
    ),
    FitnessNews(
      title: 'Top 5 Supplements for 2024',
      author: 'Elite Nutrition',
      timeAgo: '5h ago',
      imageUrl: 'https://media.istockphoto.com/id/1346093951/photo/shot-of-boxing-gloves-ready-to-be-used.jpg?s=612x612&w=0&k=20&c=Wq2XcJIRLh4lVlVI2MQzrfBjrpxMIe1emS01NnSvx7U=',
    ),
  ];
}
