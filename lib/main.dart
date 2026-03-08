import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Aplikasi Flutter Sederhana",
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int like = 0;

  void tambahLike() {
    setState(() {
      like++;
    });
  }

  void pesan(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Terima kasih sudah klik"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Cantika Flutter App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Selamat Datang",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            const Icon(
              Icons.favorite,
              color: Color.fromARGB(255, 247, 20, 95),
              size: 50,
            ),

            const SizedBox(height: 20),

            const Icon(
              Icons.school,
              size: 100,
              color: Color.fromARGB(255, 33, 215, 243),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "Ini adalah Container",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                pesan(context);
              },
              child: const Text("Klik Saya"),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                IconButton(
                  icon: const Icon(Icons.thumb_up),
                  onPressed: tambahLike,
                ),

                const SizedBox(width: 20),

                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {
                    pesan(context);
                  },
                ),

              ],
            ),

            const SizedBox(height: 10),

            Text(
              "Jumlah Like: $like",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Buka Halaman Kedua"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HalamanDua(),
                  ),
                );
              },
            )

          ],
        ),
      ),
    );
  }
}

class HalamanDua extends StatelessWidget {
  const HalamanDua({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman Kedua"),
        centerTitle: true,
      ),

      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 125, 232, 251),
            borderRadius: BorderRadius.circular(15),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [

              Icon(
                Icons.person,
                size: 80,
                color: Color.fromARGB(255, 3, 96, 162),
              ),

              SizedBox(height: 15),

              Text(
                "Cantika Tby",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Text(
                "Jurusan Sistem Informasi",
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 10),

              Text(
                "...",
                textAlign: TextAlign.center,
              ),

            ],
          ),
        ),
      ),
    );
  }
}