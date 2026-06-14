import 'package:flutter/material.dart';
import 'package:pemesanan_makanan/pages/pembayaran.dart';
import 'package:pemesanan_makanan/service/shared_pref.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Firebase
// Import kelas SharedPreferenceHelper

class Wallet extends StatefulWidget {
  const Wallet({super.key});

  @override
  State<Wallet> createState() => _WalletState();
}

class _WalletState extends State<Wallet> {
  String? wallet;
  String? userId;

  final SharedPreferenceHelper _sharedPrefHelper = SharedPreferenceHelper();

  @override
  void initState() {
    super.initState();
    getUserIdAndWallet();
  }

  // Mendapatkan userId dan saldo wallet dari SharedPreferences
  Future<void> getUserIdAndWallet() async {
    userId = await _sharedPrefHelper
        .getUserId(); // Ambil userId dari SharedPreferences

    if (userId != null) {
      // Jika userId ditemukan, ambil saldo dompet dari Firestore
      wallet = await _sharedPrefHelper.getUserWallet();
      if (wallet == null) {
        // Ambil data dari Firebase jika tidak ada di SharedPreferences
        await getWalletFromFirebase();
      }
      setState(() {});
    } else {
      print("User tidak ditemukan di SharedPreferences");
    }
  }

  // Mendapatkan saldo dompet dari Firestore
  Future<void> getWalletFromFirebase() async {
    if (userId == null) return;

    try {
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      if (userDoc.exists) {
        setState(() {
          wallet = userDoc['Wallet'] ?? "0";
        });

        // Simpan wallet ke SharedPreferences
        await _sharedPrefHelper.saveUserWallet(wallet!);
      } else {
        print("Dokumen tidak ditemukan di Firebase untuk userId: $userId");
      }
    } catch (e) {
      print("Gagal mendapatkan saldo dari Firebase: $e");
    }
  }

  // Memperbarui saldo dompet di Firestore
  Future<void> updateWalletInFirebase(int amount) async {
    if (userId == null) return;

    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).set({
        'Wallet': amount.toString(),
      }, SetOptions(merge: true));

      // Perbarui wallet di SharedPreferences
      await _sharedPrefHelper.saveUserWallet(amount.toString());
    } catch (e) {
      print("Gagal memperbarui saldo di Firebase: $e");
    }
  }

  // Menambahkan uang ke dompet
  void addMoney(int amount) async {
    int currentBalance = int.parse(wallet!);
    int newBalance = currentBalance + amount;

    await updateWalletInFirebase(newBalance);

    setState(() {
      wallet = newBalance.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: wallet == null
          ? const Center(child: CircularProgressIndicator())
          : Container(
              margin: const EdgeInsets.only(top: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Material(
                    elevation: 2.0,
                    child: Container(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: const Center(
                        child: Text(
                          "Wallet",
                          style: TextStyle(
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30.0),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10.0, horizontal: 10.0),
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(color: Color(0xFFF2F2F2)),
                    child: Row(
                      children: [
                        Image.asset(
                          "images/dompet.png",
                          height: 60,
                          width: 60,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(width: 40.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Your Wallet",
                              style:
                                  TextStyle(fontSize: 16.0, color: Colors.grey),
                            ),
                            const SizedBox(height: 5.0),
                            Text(
                              "Rp$wallet",
                              style: const TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  const Padding(
                    padding: EdgeInsets.only(left: 20.0),
                    child: Text(
                      "Add Money",
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const Pembayaran()));
                        },
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFE9E2E2)),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            "Rp. 25000",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16.0,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const Pembayaran()));
                        },
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFE9E2E2)),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            "Rp. 50000",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16.0,
                            ),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const Pembayaran()));
                        },
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFE9E2E2)),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: const Text(
                            "Rp. 100000",
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 50.0),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Pembayaran()));
                    }, // Tambahkan logika tambahan di sini
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20.0),
                      padding: const EdgeInsets.symmetric(vertical: 12.0),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: const Color(0xFF008080),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Text(
                          "Add Money",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.0,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
