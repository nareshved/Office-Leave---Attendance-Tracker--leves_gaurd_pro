import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/di/service_locator.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';
import 'features/attendance/presentation/pages/attendance_page.dart';
import 'features/leaves/presentation/pages/leaves_page.dart';
import 'features/salary/presentation/pages/salary_page.dart';
import 'features/settings/presentation/pages/settings_page.dart';
import 'features/setup/presentation/pages/setup_page.dart';
import 'features/salary/domain/repositories/salary_repository.dart';

class LeaveGuardApp extends StatefulWidget {
  const LeaveGuardApp({super.key});

  @override
  State<LeaveGuardApp> createState() => _LeaveGuardAppState();
}

class _LeaveGuardAppState extends State<LeaveGuardApp> {
  bool _isCheckingSetup = true;
  bool _setupComplete = false;

  @override
  void initState() {
    super.initState();
    _checkSetup();
  }

  Future<void> _checkSetup() async {
    try {
      final complete = await getIt<SalaryRepository>().isSetupComplete();
      if (mounted) {
        setState(() {
          _setupComplete = complete;
          _isCheckingSetup = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _setupComplete = false;
          _isCheckingSetup = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isCheckingSetup) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    if (!_setupComplete) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: SetupPage(onComplete: () {
          setState(() => _setupComplete = true);
        }),
      );
    }

    return MaterialApp(
      title: 'LeaveGuard Pro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const MainNavigation(),
      onGenerateRoute: (settings) {
        if (settings.name == '/settings') {
          return _buildSlideTransition(const SettingsPage());
        }
        return null;
      },
    );
  }

  static PageRouteBuilder _buildSlideTransition(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOutCubic,
          )),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DashboardPage(),
    AttendancePage(),
    LeavesPage(),
    SalaryPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: KeyedSubtree(
          key: ValueKey(_currentIndex),
          child: _pages[_currentIndex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Attendance',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event_note),
            label: 'Leaves',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.currency_rupee),
            label: 'Salary',
          ),
        ],
      ),
    );
  }
}
