import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'counter_provider.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Page')),
      body: Center(
        child: IconButton(
          onPressed: () {
            /// increment is called
            /*Provider.of<CounterProvider>(
              context,
              listen: false,
            ).incrementCount();*/
            ///read and watch
            context.read<CounterProvider>().incrementCount();
            /// here we are providing the action which is actually making the changes in data
          },
          icon: Icon(Icons.add),
        ),
      ),
    );
  }
}
