
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Set<int> highlightedNumbers = {};

  bool isPrime(int n) {
    if (n < 2) return false;
    for (int i = 2; i <= n ~/ 2; i++) {
      if (n % i == 0) return false;
    }
    return true;
  }

  Set<int> fibonacciUpTo(int max) {
    Set<int> fibs = {};
    int a = 0, b = 1;
    while (a <= max) {
      fibs.add(a);
      int temp = a + b;
      a = b;
      b = temp;
    }
    return fibs;
  }

  void highlightEven() {
    setState(() {
      highlightedNumbers =
      {for (int i = 1; i <= 100; i++) if (i % 2 == 0) i};
    });
  }

  void highlightOdd() {
    setState(() {
      highlightedNumbers =
      {for (int i = 1; i <= 100; i++) if (i % 2 != 0) i};
    });
  }

  void highlightPrime() {
    setState(() {
      highlightedNumbers =
      {for (int i = 1; i <= 100; i++) if (isPrime(i)) i};
    });
  }

  void highlightFibonacci() {
    setState(() {
      highlightedNumbers = fibonacciUpTo(100);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("NUMBERS")),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 10,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                ),
                itemCount: 100,
                itemBuilder: (context, index) {
                  int number = index + 1;
                  bool isHighlighted = highlightedNumbers.contains(number);
                  return Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isHighlighted ? Colors.redAccent : Colors.blueAccent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '$number',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            flex: 1,
            child: Column(
              children: [
                ElevatedButton(onPressed: highlightEven, child: Text("Even Numbers")),
                SizedBox(height: 10),
                ElevatedButton(onPressed: highlightOdd, child: Text("Odd Numbers")),
                SizedBox(height: 10),
                ElevatedButton(onPressed: highlightPrime, child: Text("Prime Numbers")),
                SizedBox(height: 10),
                ElevatedButton(onPressed: highlightFibonacci, child: Text("Fibonacci Numbers")),
              ],
            ),
          )
        ],
      ),
    );
  }
}
