import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: Homepage()),
  );
}

class Homepage extends StatelessWidget {
  const Homepage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter - Animation in Route Transition'),
        backgroundColor: const Color.fromARGB(255, 113, 82, 51),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 4, 83, 7),
              ),
              onPressed: () {
                // Navigate to Page 2 with a custom transition (Bottom to Top)
                Navigator.of(context).push(
                  _createRoute(Offset(0.0, 1.0), Offset.zero, const Page2()),
                );
              },
              child: const Text(
                'Go to Page 2',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 4, 37, 63),
              ),
              onPressed: () {
                // Navigate to Page 3 with a custom transition (Left to Right)
                Navigator.of(context).push(
                  _createRoute(Offset(-1.0, 0.0), Offset.zero, const Page3()),
                );
              },
              child: const Text(
                'Go to Page 3',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 151, 11, 11),
              ),
              onPressed: () {
                // Navigate to Page 4 with a custom transition (Right to Left)
                Navigator.of(context).push(
                  _createRoute(Offset(1.0, 0.0), Offset.zero, const Page4()),
                );
              },
              child: const Text(
                'Go to Page 4',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Route _createRoute(Offset begin, Offset end, Widget page) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      var curve = Curves.ease;
      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

// Page 2
class Page2 extends StatelessWidget {
  const Page2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 2'),
        backgroundColor: Color.fromARGB(255, 4, 83, 7),
        foregroundColor: Colors.white,
      ),
      body: const Center(child: Text('This is Page 2')),
    );
  }
}

// Page 3
class Page3 extends StatelessWidget {
  const Page3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 3'),
        backgroundColor: Color.fromARGB(255, 4, 37, 63),
        foregroundColor: Colors.white,
      ),
      body: const Center(child: Text('This is Page 3')),
    );
  }
}

// Page 4
class Page4 extends StatelessWidget {
  const Page4({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 4'),
        backgroundColor: Color.fromARGB(255, 151, 11, 11),
        foregroundColor: Colors.white,
      ),
      body: const Center(child: Text('This is Page 4')),
    );
  }
}
