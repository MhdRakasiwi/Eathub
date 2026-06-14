import 'package:flutter/material.dart';
import 'package:pemesanan_makanan/pages/signup.dart';
import 'package:pemesanan_makanan/widget/content_model.dart';
import 'package:pemesanan_makanan/widget/widget_support.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  int currentIndex = 0;
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Mengaktifkan resize untuk mencegah overflow saat keyboard muncul
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        // Membungkus konten dalam SingleChildScrollView untuk memungkinkan scrolling
        child: Column(
          children: [
            // Membatasi tinggi PageView agar sesuai dengan layar
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.75,
              child: PageView.builder(
                controller: _controller,
                itemCount: contents.length,
                onPageChanged: (int index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (_, i) {
                  return Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Membatasi ukuran gambar agar responsif
                        Image.asset(
                          contents[i].image,
                          height: MediaQuery.of(context).size.height * 0.4,
                          width: MediaQuery.of(context).size.width,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 40.0),
                        Text(
                          contents[i].title,
                          style: AppWidget.semiBoldTextFeildStyle(),
                        ),
                        const SizedBox(height: 20.0),
                        // Menambahkan textAlign untuk teks deskripsi agar rapi
                        Text(
                          contents[i].description,
                          style: AppWidget.LightTextFeildStyle(),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indikator (dot) untuk menunjukkan halaman aktif
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                contents.length,
                (index) => buildDot(index, context),
              ),
            ),

            // Tombol "Next" dengan logika navigasi
            GestureDetector(
              onTap: () {
                if (currentIndex == contents.length - 1) {
                  // Navigasi ke halaman SignUp jika di halaman terakhir
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const SignUp()),
                  );
                } else {
                  // Berpindah ke halaman berikutnya
                  _controller.nextPage(
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.bounceIn,
                  );
                }
              },
              child: Container(
                // Menambahkan dekorasi dan membuat tombol responsif
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                height: 60,
                margin: const EdgeInsets.all(40.0),
                width: double.infinity,
                alignment: Alignment.center,
                child: Center(
                  child: Text(
                    currentIndex == contents.length - 1 ? "Start" : "Next",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk membangun indikator (dot) halaman
  Container buildDot(int index, BuildContext context) {
    return Container(
      height: 10.0,
      width: currentIndex == index ? 18 : 7,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: Colors.black38,
      ),
    );
  }
}
