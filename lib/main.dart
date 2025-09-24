import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(primarySwatch: Colors.blue),

      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  void _increment() {
    if (_counter < 100) {
      setState(() {
        _counter += 1;
      });
    }
  }

  void _decrement() {
    if (_counter > 0) {
      setState(() {
        _counter -= 1;
      });
    }
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    late final Color textColor;

    if (_counter == 0) {
      textColor = Colors.red;
    } else if (_counter > 50) {
      textColor = Colors.green;
    } else {
      textColor = Colors.yellow;
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Rocket Launch Controller')),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Visibility(
              maintainSize: true,
              maintainAnimation: true,
              maintainState: true,
              visible: _counter == 100,
              child: Text('LIFTOFF', style: TextStyle(fontSize: 25.0)),
            ),
          ),
          Center(
            child: Container(
              child: Text(
                '$_counter',
                style: TextStyle(fontSize: 50.0, color: textColor),
              ),
            ),
          ),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),
          OutlinedButton(onPressed: _increment, child: Text('Ignite')),
          OutlinedButton(onPressed: _decrement, child: Text('Decrement')),
          OutlinedButton(onPressed: _reset, child: Text('Reset')),
        ],
      ),
    );
  }
}
