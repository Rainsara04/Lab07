import 'package:flutter_riverpod/flutter_riverpod.dart';


// ignore: unused_element
class CounterNotifier extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void increment() {
    if (state < 25) {
      state++;}
  } 
  void decreement() {
    if (state >0) { 
      state--;}
  }
  //void decreement() => state--;
}

final counterProvider = 
    NotifierProvider<CounterNotifier, int>(CounterNotifier.new);
  
 