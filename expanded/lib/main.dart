// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Expanded',
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text("Expanded"),
//         ),
//         body: Column(
//           children: [
//             _kotakUji(Colors.amber, 150, 'Normal'),
//             Flexible(
//               fit: FlexFit.loose,
//               flex: 1,
//               child: _kotakUji(Colors.green, 100, 'Flexible'),
//             ),
//             Expanded(
//               flex: 2,
//               child: _kotakUji(Colors.blue, 250, 'Expanded'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Container _kotakUji(Color warna, double tinggi, String teks) {
//     return Container(
//       width: double.infinity,
//       height: tinggi,
//       color: warna,
//       alignment: const Alignment(0.0, 0.0),
//       child: Text(
//         teks,
//         style: const TextStyle(fontSize: 30, color: Colors.white),
//       ),
//     );
//   }
// }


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
