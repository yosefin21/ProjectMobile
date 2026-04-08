import 'package:flutter/material.dart';
import 'produk_detail.dart';

class ProdukForm extends StatefulWidget {
  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {

  final TextEditingController _kodeController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _hargaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form Produk")),
      body: Column(
        children: [
          _textboxKodeProduk(),
          _textboxNamaProduk(),
          _textboxHarga(),
          _tombolSimpan(),
        ],
      ),
    );
  }

  Widget _textboxKodeProduk() {
    return TextField(
      controller: _kodeController,
      decoration: InputDecoration(labelText: "Kode Produk"),
    );
  }

  Widget _textboxNamaProduk() {
    return TextField(
      controller: _namaController,
      decoration: InputDecoration(labelText: "Nama Produk"),
    );
  }

  Widget _textboxHarga() {
    return TextField(
      controller: _hargaController,
      decoration: InputDecoration(labelText: "Harga"),
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      child: Text("Simpan"),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kode: _kodeController.text,
              nama: _namaController.text,
              harga: _hargaController.text,
            ),
          ),
        );
      },
    );
  }
}