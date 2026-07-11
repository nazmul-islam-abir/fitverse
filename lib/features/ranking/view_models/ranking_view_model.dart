import 'package:flutter/material.dart';
import '../models/ranking_model.dart';

class RankingViewModel extends ChangeNotifier {
  final List<RankUser> topRankers = [
    RankUser(
      name: 'Marcus Thorne',
      avatar: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvvTvR-3YspP4hqBCFpypqsYGaAwa5TnTKL9VKp4nZZ9eZDoZ3hLUimtg&s=10',
      level: 98,
      xp: 125400,
      rank: 1,
    ),
    RankUser(
      name: 'Sarah Dracos',
      avatar: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRYfv0AqCTUw_SQ2C1HcQKyVaUHl5zFddIuOMyyv7PeWUKZLBmd9PhTNg8&s=10',
      level: 95,
      xp: 118200,
      rank: 2,
    ),
    RankUser(
      name: 'Alex (You)',
      avatar: 'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=200',
      level: 42,
      xp: 2450,
      rank: 12,
    ),
    RankUser(
      name: 'Elite Mark',
      avatar: 'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=200',
      level: 38,
      xp: 22100,
      rank: 15,
    ),
  ];
}
