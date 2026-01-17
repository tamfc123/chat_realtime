import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/chat/presentation/pages/chat_detail_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../injection_container.dart';

/// AppRouter - Centralized routing configuration
class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        // Initial route - check auth status
        return MaterialPageRoute(
          builder:
              (_) => BlocBuilder<AuthBloc, AuthState>(
                bloc: sl<AuthBloc>(),
                builder: (context, state) {
                  if (state is Authenticated) {
                    return const HomePage();
                  } else {
                    return const LoginPage();
                  }
                },
              ),
        );

      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterPage());

      case '/home':
        return MaterialPageRoute(builder: (_) => const HomePage());

      case '/chat':
        final args = settings.arguments as Map<String, dynamic>?;
        if (args == null) {
          return _errorRoute('Missing chat arguments');
        }
        return MaterialPageRoute(
          builder:
              (_) => ChatDetailPage(
                chatId: args['chatId'] as String,
                chatName: args['chatName'] as String,
                currentUserId: args['currentUserId'] as String,
              ),
        );

      default:
        return _errorRoute('Route not found: ${settings.name}');
    }
  }

  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder:
          (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(child: Text(message)),
          ),
    );
  }
}
