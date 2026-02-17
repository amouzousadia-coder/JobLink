import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:joblink/pages/home-controller.dart';

import 'providers/user_provider.dart';
import 'providers/offer_provider.dart';
import 'providers/application_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => OfferProvider()),
        ChangeNotifierProvider(create: (_) => ApplicationProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Joblink',
      debugShowCheckedModeBanner: false,
      home: HomeController(),
    );
  }
}
