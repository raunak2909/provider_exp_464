import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier{


  int _counter = 0;
  ///List<Map>
  ///add
  ///update
  ///delete

  ///get data
  ///Database -> Notes2

  ///getter
  int getCount() => _counter;

  /// increment
  void incrementCount(){
    _counter++; /// data is getting changed
    notifyListeners();
  }

  void decrementCount(){
    if(_counter>0){
      _counter--; /// data is getting changed
      notifyListeners();
    }
  }


}