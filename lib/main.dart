import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ResponsiveScreen(),
    );
  }
}

class ResponsiveScreen extends StatelessWidget {
  const ResponsiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth < 600) {
      return buildCompactScreen();
    } else if (screenWidth < 840) {
      return buildMediumScreen();
    } else if (screenWidth < 1200) {
      return buildExpandedScreen();
    } else {
      return buildLargeScreen();
    }
  }

  Widget buildCompactScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compact Screen'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.blue[100],
              child: const Center(
                child: Text(
                  'Main Content',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          Container(
            height: 80,
            color: Colors.orange[200],
            child: const Center(
              child: Text(
                'Bottom Navigation',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMediumScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medium Screen'),
        centerTitle: true,
      ),
      body: Row(
        children: [
          Container(
            width: 200,
            color: Colors.orange[200],
            child: const Center(
              child: Text(
                'Navigation Rail',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.blue[100],
              child: const Center(
                child: Text(
                  'Main Content',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildExpandedScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expanded Screen'),
        centerTitle: true,
      ),
      body: Row(
        children: [
          Container(
            width: 220,
            color: Colors.orange[200],
            child: const Center(
              child: Text(
                'Navigation Panel',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.blue[100],
              child: const Center(
                child: Text(
                  'Main Content',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.green[100],
              child: const Center(
                child: Text(
                  'Extra Panel',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildLargeScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Large Screen'),
        centerTitle: true,
      ),
      body: Row(
        children: [
          Container(
            width: 250,
            color: Colors.orange[300],
            child: const Center(
              child: Text(
                'Side Menu',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              color: Colors.blue[100],
              child: const Center(
                child: Text(
                  'Main Dashboard',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.purple[100],
              child: const Center(
                child: Text(
                  'Details Panel',
                  style: TextStyle(fontSize: 22),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}