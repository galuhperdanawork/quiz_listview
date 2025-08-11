import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz 1',
      debugShowCheckedModeBanner: false,
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  final String nama = "Galuh Stya Perdana";
  final String nim = "202511002";
  final String kelas = "TI22K1";

  final List<Map<String, String>> soalJawaban = const [
    {
      "soal": "1. Jelaskan perbedaan antara DART dan FLUTTER !",
      "jawaban":
          "Dart adalah bahasa pemrograman yang digunakan untuk menulis kode Flutter, sedangkan Flutter adalah framework UI untuk membuat aplikasi multiplatform."
    },
    {
      "soal": "2. Jelaskan Sejarah Flutter ?",
      "jawaban":
          "Flutter pertama kali dirilis oleh Google pada tahun 2017, dirancang untuk membuat aplikasi mobile, web, dan desktop dengan satu basis kode."
    },
    {
      "soal":
          "3. Sebutkan Komponen Layout pada flutter yang biasa digunakan dan jelaskan kegunaannya ?",
      "jawaban":
          "Beberapa komponen layout: Row (membuat layout horizontal), Column (layout vertikal), Container (membungkus widget dengan padding/margin), ListView (daftar scrollable)."
    },
    {
      "soal": "4. Sebutkan elemen child pada list ?",
      "jawaban":
          "Elemen child pada List biasanya berupa widget seperti ListTile, Container, Card, atau widget lain yang ingin ditampilkan berulang."
    },
    {
      "soal":
          "5. Menurut anda, apa saja yang perlu diperhatikan oleh seorang desainer saat ingin merancang desain aplikasi mobile ?",
      "jawaban":
          "Desainer harus memperhatikan user experience, konsistensi tampilan, warna, tipografi, navigasi yang jelas, dan responsivitas antar perangkat."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quiz 1"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          // Bagian Nama dan NIM
          Card(
            color: Colors.blue[50],
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Nama: $nama",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "NIM: $nim",
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Kelas: $kelas",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),

          // List Soal & Jawaban
          ...soalJawaban.map((item) {
            return Card(
              elevation: 2,
              margin: const EdgeInsets.symmetric(vertical: 5),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item["soal"]!,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item["jawaban"]!,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
