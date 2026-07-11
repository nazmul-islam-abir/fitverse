import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/views/splash_view.dart';

// View Models
import 'features/dashboard/view_models/dashboard_view_model.dart';
import 'features/progress/view_models/progress_view_model.dart';
import 'features/profile/view_models/profile_view_model.dart';
import 'features/marketplace/view_models/marketplace_view_model.dart';
import 'features/tasks/view_models/tasks_view_model.dart';
import 'features/meals/view_models/meal_view_model.dart';
import 'features/workout_tracker/view_models/workout_tracker_view_model.dart';
import 'features/calorie_tracker/view_models/scanner_view_model.dart';
import 'gym_portal/trainers/view_models/trainers_view_model.dart';
import 'gym_portal/connected_gym/view_models/connected_gym_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://yqbomrpidosfhfmltgjm.supabase.co',
    publishableKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InlxYm9tcnBpZG9zZmhmbWx0Z2ptIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM2MjU5MTEsImV4cCI6MjA5OTIwMTkxMX0.ioTcfvkN4_5YH_sxohH6-iECm5Fzg8tdZZ5JH9LYwfA',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DashboardViewModel()),
        ChangeNotifierProvider(create: (_) => ProgressViewModel()),
        ChangeNotifierProvider(create: (_) => ProfileViewModel()),
        ChangeNotifierProvider(create: (_) => MarketplaceViewModel()),
        ChangeNotifierProvider(create: (_) => TasksViewModel()),
        ChangeNotifierProvider(create: (_) => MealViewModel()),
        ChangeNotifierProvider(create: (_) => WorkoutTrackerViewModel()),
        ChangeNotifierProvider(create: (_) => ScannerViewModel()),
        ChangeNotifierProvider(create: (_) => TrainersViewModel()),
        ChangeNotifierProvider(create: (_) => ConnectedGymViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Muscle Power',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      home: const SplashView(),
    );
  }
}
