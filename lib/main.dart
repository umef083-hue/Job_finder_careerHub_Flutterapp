import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'screens/splash_screen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://kzzgdgtjwuwelareoodj.supabase.co",
    anonKey: "sb_publishable_SlxhhjpE3zpNSpk5orPOZg_LRDGgPNl",
  );
  runApp(
      const CareerHubApp()
  );
}
class CareerHubApp extends StatelessWidget {
  const CareerHubApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      title:"CareerHub",
      theme: ThemeData(
        scaffoldBackgroundColor:
        const Color(0xffF8FAFC),
        primaryColor:
        const Color(0xff2563EB),
      ),
      home:
      const SplashScreen(),
    );

  }


}