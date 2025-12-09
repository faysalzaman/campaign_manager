import 'package:campaign_manager/presentation/modules/auth/cubit/auth_cubit.dart';
import 'package:campaign_manager/presentation/modules/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://vuhnchczawzvzwaivbxa.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZ1aG5jaGN6YXd6dnp3YWl2YnhhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjUxOTk0ODcsImV4cCI6MjA4MDc3NTQ4N30.gnaqGVX_Ag-0bVUH7advlkDbSmGpuaVqWS9YBxDg2gE',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return buildMaterialApp();
  }

  MultiBlocProvider buildMaterialApp() {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => AuthCubit())],
      child: MaterialApp(
        title: 'Campaign Manager',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        home: const SplashScreen(),
      ),
    );
  }
}
