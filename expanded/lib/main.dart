import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pemutar Musik',
      theme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(
         
        ),
        body: const Center(
          child: Text(
            'Pemutar Musik',
            style: TextStyle(fontSize: 20),
          ),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          color: Colors.black54,
          child: Row(
            children: [
              // Tombol Shuffle
              Expanded(
                child: IconButton(
                  icon: const Icon(Icons.shuffle, color: Colors.white),
                  onPressed: () {
                    debugPrint("Shuffle ditekan");
                  },
                ),
              ),
              // Tombol Previous
              Expanded(
                child: IconButton(
                  icon: const Icon(Icons.skip_previous, color: Colors.white),
                  onPressed: () {
                    debugPrint("Previous ditekan");
                  },
                ),
              ),
              // Tombol Play (lebih besar)
              Flexible(
                flex: 2,
                fit: FlexFit.tight,
                child: IconButton(
                  icon: const Icon(Icons.play_circle_fill,
                      color: Colors.white, size: 60), // diperbesar
                  onPressed: () {
                    debugPrint("Play ditekan");
                  },
                ),
              ),
              // Tombol Next
              Expanded(
                child: IconButton(
                  icon: const Icon(Icons.skip_next, color: Colors.white),
                  onPressed: () {
                    debugPrint("Next ditekan");
                  },
                ),
              ),
              // Tombol Repeat
              Expanded(
                child: IconButton(
                  icon: const Icon(Icons.repeat, color: Colors.white),
                  onPressed: () {
                    debugPrint("Repeat ditekan");
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
