import 'package:firebase_core/firebase_core.dart';
import 'package:firebasepractice/UI/login.dart';
import 'package:flutter/material.dart';
import 'repository/notification_services.dart';
import 'UI/message_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await NotificationServices.initialize();
  RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
  runApp(MyApp(initialMessage: initialMessage));
}

class MyApp extends StatelessWidget {
  final RemoteMessage? initialMessage;

  const MyApp({super.key, this.initialMessage});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Builder(builder: (context) {
        if (initialMessage != null && initialMessage!.notification != null) {
          return MessageScreen(
            appBarTitle: 'Notification',
            messageTitle: initialMessage!.notification!.title ?? '',
            messageBody: initialMessage!.notification!.body ?? '',
          );
        }
        return const Login();
      }),
    );
  }
}
