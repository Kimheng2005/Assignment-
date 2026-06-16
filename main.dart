
import 'package:ecommerce_app/state_module/app_theme.dart';
import 'package:ecommerce_app/state_module/main_screen.dart';
import 'package:ecommerce_app/state_module/product_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state_module/theme_provider.dart';



void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: const FakeStoreApp(),
    ),
  );
}
 
class FakeStoreApp extends StatelessWidget {
  const FakeStoreApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (_, themeProvider, __) {
        return MaterialApp(
          title: 'FakeStore',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          home: const MainScreen(),
        );
      },
    );
  }
}