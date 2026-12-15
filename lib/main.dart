import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/calculator_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/rc_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set system UI navigation bar and status bar to blend into deep navy theme
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: RcTheme.backgroundNavy,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const QuickFdrApp());
}

class QuickFdrApp extends StatelessWidget {
  const QuickFdrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quick FDR',
      debugShowCheckedModeBanner: false,
      theme: RcTheme.themeData,
      builder: (context, child) => _MobileWidthFrame(child: child),
      home: const _AppNavigator(),
    );
  }
}

/// Keeps the UI at a phone-like width on wide screens (desktop / tablet web).
/// Applied via [MaterialApp.builder], so every route, dialog and bottom sheet
/// is constrained too.
class _MobileWidthFrame extends StatelessWidget {
  const _MobileWidthFrame({required this.child});

  static const double maxWidth = 480;

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final content = child ?? const SizedBox.shrink();
    final isWide = MediaQuery.sizeOf(context).width > maxWidth;

    // Phones / narrow windows: render the app untouched.
    if (!isWide) return content;

    return ColoredBox(
      color: RcTheme.backgroundNavy,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxWidth),
          child: ClipRect(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                border: Border.symmetric(
                  vertical: BorderSide(color: Color(0xFF1C2541)),
                ),
              ),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

class _AppNavigator extends StatefulWidget {
  const _AppNavigator();

  @override
  State<_AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<_AppNavigator> {
  bool _showSplash = true;

  @override
  Widget build(BuildContext context) {
    if (_showSplash) {
      return SplashScreen(
        duration: const Duration(milliseconds: 1600),
        onTimeout: () {
          if (mounted) {
            setState(() {
              _showSplash = false;
            });
          }
        },
      );
    }
    return const CalculatorScreen();
  }
}
