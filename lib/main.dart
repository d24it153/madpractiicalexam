import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:loyalty_app/providers/card_provider.dart';
import 'package:loyalty_app/screens/home_screen.dart';
import 'package:loyalty_app/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CardProvider()..loadCards()),
      ],
      child: MaterialApp(
        title: 'Everyday Rewards',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
