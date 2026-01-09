import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:userscreen/provider/advisory_provider.dart';
import 'package:userscreen/screens/advisory_list_screens.dart';

void main() {
  runApp(const BullsAssetsApp());
}

class BullsAssetsApp extends StatelessWidget {
  const BullsAssetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AdvisoryProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BullsAssets',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.blue,
          scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        ),
        home: const AdvisoryListScreen(),
      ),
    );
  }
}
