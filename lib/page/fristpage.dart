import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab07/providers/counter_notifier.dart';
import 'package:lab07/providers/theme_notifier.dart';

class Fristpage extends ConsumerWidget {
  const Fristpage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counter = ref.watch(counterProvider);
    final  themeMode = ref.watch(themePorvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Frist Page 888"),
        actions: [
          IconButton(onPressed: (){
            ref.read(themePorvider.notifier).toggleTheme();
          }, 
          icon: Icon(
            themeMode == ThemeMode.dark
            ? Icons.light_mode_outlined
            : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: Center(child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //ปุ่ม -
          IconButton(onPressed: (){
            //สามารถ + - ได้ .increment()
            ref.read(counterProvider.notifier).decreement();
          }, icon: Icon(Icons.remove_circle, size: 32)),

          const SizedBox(width: 16,),
          //กล่องตัวเลขที่แสดง
          Text(counter.toString(),style: const TextStyle(fontSize: 24)),

          const SizedBox(width: 16,),

          //ปุ่ม + 
          IconButton(onPressed: (){
            //สามารถ + - ได้ .increment()
            ref.read(counterProvider.notifier).increment();
          }, icon: Icon(Icons.add_circle, size: 32,))
        ],
      ),),
    );
  }
}