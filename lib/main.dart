import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'viewmodels/numbers_viewmodel.dart';
import 'views/dashboard_view.dart';

void main() {
  // Ensure status bar is transparent and styling matches our cosmic-dark theme
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFF0A0E1A),
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const PlayNumbersApp());
}

/// The main application bootstrap. Sets up Outfit typography, Material 3, and dark theme.
class PlayNumbersApp extends StatelessWidget {
  const PlayNumbersApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Instantiate numbers state viewModel at the root level of bootstrap
    final viewModel = NumbersViewModel();

    return MaterialApp(
      title: 'PlayNumbers',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0E1A),
        fontFamily: 'Outfit',
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00F0FF), // Cyber Cyan
          secondary: Color(0xFFE040FB), // Electric Purple
          surface: Color(0xFF1E293B),
        ),
        useMaterial3: true,
      ),
      home: DashboardView(viewModel: viewModel),
    );
  }
}
