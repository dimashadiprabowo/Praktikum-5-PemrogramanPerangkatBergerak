import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Berita',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DaftarBerita(),
    );
  }
}

class DaftarBerita extends StatelessWidget {
  const DaftarBerita({super.key});

  // Data dummy berita dengan 6 item dan link gambar valid
  final List<Map<String, String>> berita = const [
    {
      "judul": "Akhir Tahun Dilandai Bencana Alam",
      "deskripsi":
          "Karena ulah dan keserakahan nya manusia menyebabkan kerusakan Alam.",
      "gambar":
          "https://images.unsplash.com/photo-1600336153113-d66c79de3e91?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "judul": "Banjir sumatra di sebabkan oleh perusahaan penebang pohon",
      "deskripsi":
          "Hanya karena orang yang mementingkan keperluan pribadi, orang yang tidak bersalah harus merasakannya.",
      "gambar":
          "https://images.unsplash.com/photo-1726312714450-c26d584d2b23?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "judul": "Banjir di Sulawesi Tenggara, Sekolah Terpaksa Ditutup",
      "deskripsi":
          "Akibat banjir yang merendam wilayah Sulawesi Tenggara, sejumlah sekolah terpaksa ditutup sementara, menyebabkan gangguan pada kegiatan belajar mengajar.",
      "gambar":
          "https://plus.unsplash.com/premium_photo-1733342648363-81cd437f9e43?q=80&w=1171&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "judul": "Longsor di Jawa Barat",
      "deskripsi":
          "Tanah longsor menutup jalan utama di Jawa Barat, menghambat akses transportasi.",
      "gambar":
          "https://images.unsplash.com/photo-1621315898086-0e940d7a221e?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "judul": "Gempa di Bali",
      "deskripsi":
          "Gempa berkekuatan 5,4 SR mengguncang Bali, menyebabkan kerusakan ringan di beberapa wilayah.",
      "gambar":
          "https://images.unsplash.com/photo-1677233861362-c3aa97f11638?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "judul": "Puting Beliung di Sumatera Utara",
      "deskripsi":
          "Puting beliung merusak atap rumah di Sumatera Utara, menyebabkan kerugian material.",
      "gambar":
          "https://images.unsplash.com/photo-1693711836001-99859bb7185a?q=80&w=1257&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Berita")),
      body: ListView.builder(
        itemCount: berita.length,
        itemBuilder: (context, index) {
          final item = berita[index];
          return ListTile(
            leading: Image.network(
              item["gambar"]!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(item["judul"]!),
            subtitle: Text(item["deskripsi"]!),
            trailing: const Icon(Icons.bookmark_border),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Mengalihkan ke halaman berita"),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
