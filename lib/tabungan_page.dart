import 'package:flutter/material.dart';

class TabunganPage extends StatefulWidget {
  const TabunganPage({super.key});

  @override
  State<TabunganPage> createState() => _TabunganPageState();
}

class _TabunganPageState extends State<TabunganPage> {
  int saldo = 0;

  void tambahSaldo(int jumlah) {
    setState(() {
      saldo += jumlah;
    });
  }

  void resetSaldo() {
    setState(() {
      saldo = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Celengan Saya",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 50),
          const Text("Total Tabungan Kamu:", style: TextStyle(fontSize: 18)),
          Text(
            "Rp $saldo",
            style: const TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          const Divider(height: 60, indent: 50, endIndent: 50),
          const Text(
            "Klik untuk Menabung:",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              children: [
                _buildTombol(1000),
                _buildTombol(2000),
                _buildTombol(5000),
                _buildTombol(10000),
                _buildTombol(20000),
                _buildTombol(50000),
                _buildTombol(100000),
                const SizedBox(height: 20),

                TextButton.icon(
                  onPressed: resetSaldo, 
                  icon: const Icon(Icons.refresh, color: Colors.redAccent),
                  label: const Text(
                    "Mulai dari Nol Lagi",
                    style: TextStyle(color: Colors.redAccent),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTombol(int jumlah) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple[50],
          foregroundColor: Colors.deepPurple,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: () => tambahSaldo(jumlah),
        child: Text(
          "+ Rp $jumlah",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
