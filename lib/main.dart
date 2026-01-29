import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab07/page/Fristpage.dart';
import 'package:lab07/providers/theme_notifier.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themePorvider);

    return MaterialApp(
      title: 'Flutter Demo',
      themeMode: theme,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
        darkTheme: ThemeData.dark(),
      home: const Fristpage(),
    );
  }
}
