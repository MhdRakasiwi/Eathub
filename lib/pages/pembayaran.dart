import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pemesanan_makanan/pages/bottomnav.dart';
import 'package:pemesanan_makanan/service/shared_pref.dart';

class Pembayaran extends StatefulWidget {
  const Pembayaran({super.key});

  @override
  State<Pembayaran> createState() => _PembayaranState();
}

class _PembayaranState extends State<Pembayaran> {
  TextEditingController amountController = TextEditingController();
  TextEditingController paymentNumberController = TextEditingController();
  String walletBalance = "0";
  String? userId;
  String selectedPaymentMethod = "e-Wallet";

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  void fetchUserData() async {
    SharedPreferenceHelper prefs = SharedPreferenceHelper();
    String? savedUserId = await prefs.getUserId();
    String? savedWallet = await prefs.getUserWallet();

    setState(() {
      userId = savedUserId;
      walletBalance = savedWallet ?? "0";
    });
  }

  void addOrUpdateWalletBalance(double amount) async {
    try {
      if (userId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("User ID tidak ditemukan!"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final userDoc =
          FirebaseFirestore.instance.collection('users').doc(userId);

      final docSnapshot = await userDoc.get();
      double currentBalance =
          docSnapshot.exists ? double.parse(docSnapshot['Wallet']) : 0.0;

      double newBalance = currentBalance + amount;

      await userDoc.set(
        {'Wallet': newBalance.toString()},
        SetOptions(merge: true),
      );

      SharedPreferenceHelper prefs = SharedPreferenceHelper();
      await prefs.saveUserWallet(newBalance.toString());

      setState(() {
        walletBalance = newBalance.toString();
      });
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Bottomnav()),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text("Saldo berhasil diperbarui! Saldo baru: Rp $newBalance"),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      print("Error updating wallet balance: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Terjadi kesalahan saat memperbarui saldo!"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Money"),
        backgroundColor: const Color(0xFF008080),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 137, 209, 209),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Text(
                "Your Money: Rp $walletBalance",
                style: const TextStyle(
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF008080),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            TextFormField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Total Balance",
                labelStyle: const TextStyle(color: Color(0xFF008080)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF008080)),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            DropdownButtonFormField<String>(
              value: selectedPaymentMethod,
              decoration: InputDecoration(
                labelText: "Payment Method",
                labelStyle: const TextStyle(color: Color(0xFF008080)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              items: [
                "e-Wallet",
                "Transfer Bank",
                "Kartu Kredit",
              ].map((method) {
                return DropdownMenuItem(
                  value: method,
                  child: Text(method),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedPaymentMethod = value!;
                });
              },
            ),
            const SizedBox(height: 20.0),
            TextFormField(
              controller: paymentNumberController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Account Number",
                labelStyle: const TextStyle(color: Color(0xFF008080)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF008080)),
                ),
              ),
            ),
            const SizedBox(height: 20.0),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  double? amount = double.tryParse(amountController.text);

                  if (amount != null && amount > 0) {
                    addOrUpdateWalletBalance(amount);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Enter a valid balance amount!"),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF008080),
                  padding: const EdgeInsets.symmetric(vertical: 15.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text(
                  "Add Money",
                  style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
