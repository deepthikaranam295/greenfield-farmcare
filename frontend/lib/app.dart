import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/farm_provider.dart';
import 'providers/notification_provider.dart';
import 'screens/auth/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/farms/farms_screen.dart';
import 'screens/farms/add_farm_screen.dart';
import 'screens/farm_updates/farm_updates_screen.dart';
import 'screens/farm_updates/add_farm_update_screen.dart';
import 'screens/users/users_screen.dart';
import 'screens/notifications/notifications_screen.dart';
import 'screens/cameras/cameras_screen.dart';

class GreenFieldApp extends StatelessWidget {
  const GreenFieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => FarmProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: MaterialApp(
        title: 'GreenField Farm Care',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: '/',
        onGenerateRoute: _generateRoute,
      ),
    );
  }

  Route<dynamic>? _generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/dashboard':
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case '/farms':
        return MaterialPageRoute(builder: (_) => const FarmsScreen());
      case '/farms/add':
        return MaterialPageRoute(builder: (_) => const AddFarmScreen());
      case '/farm-updates':
        return MaterialPageRoute(
            builder: (_) => const FarmUpdatesScreen());
      case '/farm-updates/add':
        return MaterialPageRoute(
            builder: (_) => const AddFarmUpdateScreen());
      case '/users':
        return MaterialPageRoute(builder: (_) => const UsersScreen());
      case '/notifications':
        return MaterialPageRoute(
            builder: (_) => const NotificationsScreen());
      case '/cameras':
        return MaterialPageRoute(builder: (_) => const CamerasScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Route not found: ${settings.name}'),
            ),
          ),
        );
    }
  }
}
