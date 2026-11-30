import 'package:flutter/material.dart';
import 'auth_gateway_view.dart'; // Simple root-level import

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EnterpriseAuthPortal());
}

class EnterpriseAuthPortal extends StatelessWidget {
  const EnterpriseAuthPortal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nebula Enterprise Identity',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090D16),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF38BDF8),
          secondary: Color(0xFF818CF8),
          surface: Color(0xFF1E293B),
        ),
        fontFamily: 'Roboto',
      ),
      home: const AuthGatewayView(),
    );
  }
}