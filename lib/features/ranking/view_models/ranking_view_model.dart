import 'package:flutter/material.dart';
import '../models/ranking_model.dart';

class RankingViewModel extends ChangeNotifier {
  final List<RankUser> topRankers = [
    RankUser(
      name: 'Marcus Thorne',
      avatar: 'https://images.unsplash.com/photo-1567013127542-490d757e51fe?q=80&w=200',
      level: 98,
      xp: 125400,
      rank: 1,
    ),
    RankUser(
      name: 'Sarah Dracos',
      avatar: 'https://images.unsplash.com/photo-1548690312-e3b507d8d110?q=80&w=200',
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
