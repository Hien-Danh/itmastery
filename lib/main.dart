import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'models/user_role.dart';
import 'models/language_provider.dart';

// --- AUTH & ONBOARDING ---
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/auth/onboarding_persona_screen.dart';
import 'screens/auth/goal_selection_screen.dart';
import 'screens/auth/onboarding_commitment_screen.dart';
import 'screens/auth/success_screen.dart';
import 'screens/auth/access_denied_screen.dart';

// --- MOBILE SCREENS ---
import 'screens/mobile/home_screen.dart';
import 'screens/mobile/profile_screen.dart';
import 'screens/mobile/library_screen.dart';
import 'screens/mobile/subscription_screen.dart';
import 'screens/mobile/course_detail_screen.dart';
import 'screens/mobile/learning_workspace_screen.dart';
import 'screens/mobile/settings_screen.dart';

// --- ADMIN SCREENS ---
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/admin/course_manager_screen.dart';
import 'screens/admin/user_management_screen.dart';
import 'screens/admin/learning_analytics_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => LanguageProvider(),
      child: const ITMasteryApp(),
    ),
  );
}

class ITMasteryApp extends StatelessWidget {
  const ITMasteryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, langProvider, child) {
        return MaterialApp(
          title: 'IT Mastery',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark,

          // LUỒNG CHUẨN: Bắt đầu từ Login
          initialRoute: '/login',

          onGenerateRoute: (settings) {
            final String? name = settings.name;

            // 1. Route Guard cho Admin
            if (name != null && name.startsWith('/admin')) {
              if (AppSession.currentUserRole == UserRole.admin) {
                return MaterialPageRoute(builder: (_) => _getAdminScreen(name));
              } else {
                return MaterialPageRoute(builder: (_) => const AccessDeniedScreen());
              }
            }

            // 2. Điều phối luồng Student & Auth
            return MaterialPageRoute(
              builder: (_) => _getStudentScreen(name ?? '/login'),
            );
          },
        );
      },
    );
  }

  Widget _getAdminScreen(String routeName) {
    switch (routeName) {
      case '/admin-dashboard': return const AdminDashboardScreen();
      case '/admin-courses':   return const CourseManagerScreen();
      case '/admin-users':     return const UserManagementScreen();
      case '/admin-analytics': return const LearningAnalyticsScreen();
      default:                 return const AdminDashboardScreen();
    }
  }

  Widget _getStudentScreen(String routeName) {
    switch (routeName) {
      case '/login':              return const LoginScreen();
      case '/register':           return const RegisterScreen();
      case '/onboarding-persona': return const OnboardingPersonaScreen();
      case '/goal-selection':     return const GoalSelectionScreen();
      case '/commitment':         return const OnboardingCommitmentScreen();
      case '/success':            return const SuccessScreen();
      case '/home':               return const MobileHomeScreen();
      case '/library':            return const LibraryScreen();
      case '/course-detail':      return const CourseDetailScreen();
      case '/workspace':          return const LearningWorkspaceScreen();
      case '/profile':            return const ProfileScreen();
      case '/subscription':       return const SubscriptionScreen();
      case '/settings':           return const SettingsScreen();
      default:                    return const LoginScreen();
    }
  }
}