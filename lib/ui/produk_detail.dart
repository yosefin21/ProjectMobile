import 'package:flutter/material.dart';

class ProdukDetail extends StatelessWidget {
  final String kode;
  final String nama;
  final String harga;

  ProdukDetail({
    required this.kode,
    required this.nama,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Produk")),
      body: Container(
        width: double.infinity, // wajib
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // rata kiri
          children: [
            Text("Kode: $kode"),
            SizedBox(height: 10),
            Text("Nama: $nama"),
            SizedBox(height: 10),
            Text("Harga: $harga"),
          ],
        ),
      ),
    );
  }
}