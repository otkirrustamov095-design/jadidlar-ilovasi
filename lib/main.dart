import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/data_service.dart';
import 'domain/models/jadid.dart';
import 'theme/app_theme.dart';
import 'pages/home/home_page.dart';

typedef TimelineData = List<Map<String, dynamic>>;
typedef WorksData = List<Map<String, dynamic>>;
typedef FactsData = List<Map<String, dynamic>>;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dataService = DataService();

  final jadids = await dataService.loadJadids();
  final timeline = await dataService.loadTimeline();
  final works = await dataService.loadWorks();
  final facts = await dataService.loadFacts();

  runApp(
    MultiProvider(
      providers: [
        Provider<DataService>.value(value: dataService),

        Provider<List<Jadid>>.value(value: jadids),

        Provider<TimelineData>.value(
          value: timeline.map((e) => Map<String, dynamic>.from(e)).toList(),
        ),
        Provider<WorksData>.value(
          value: works.map((e) => Map<String, dynamic>.from(e)).toList(),
        ),
        Provider<FactsData>.value(
          value: facts.map((e) => Map<String, dynamic>.from(e)).toList(),
        ),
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
      title: 'Jadidlar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}
