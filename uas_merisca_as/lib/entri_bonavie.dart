import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'globals.dart';
import 'bonavie.dart';

class EntriBonavie extends StatefulWidget {
  final Bonavie? data;
  const EntriBonavie({super.key, this.data});

  @override
  State<EntriBonavie> createState() => _EntriBonavieState();
}

class _EntriBonavieState extends State<EntriBonavie> {
  final formKey = GlobalKey<FormState>();
  final idC = TextEditingController();
  final namaC = TextEditingController();
  final hargaC = TextEditingController();
  final stokC = TextEditingController();
  final fotoC = TextEditingController();

  final List<String> fotoList = [
    "BL_La_Lune_Sacree.jpeg",
    "BL_Madeline_Et_Glace.jpeg",
    "BL_Maison_Du_Safran.jpeg",
    "BL_Marie_Antoinette.jpeg",
    "PB_Creme_Canele.jpeg",
    "PB_Fleur_Du_Jardin.jpeg",
    "PB_Marie_Antoinette.jpeg",
    "PF_Fleur_De_Jardin.jpeg",
    "PF_La_Belle_Etoile.jpeg",
    "PF_Mon_Petit_Soleil.jpeg",
  ];

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      idC.text = widget.data!.id;
      namaC.text = widget.data!.nama;
      hargaC.text = widget.data!.harga.toString();
      stokC.text = widget.data!.stok.toString();
      fotoC.text = widget.data!.foto;
    } else {
      generateIdBonavie();
    }
  }

  Future<void> generateIdBonavie() async {
    try {
      final res = await http.get(Uri.parse("$baseUrl?op=list"));
      if (res.statusCode == 200) {
        final List json = jsonDecode(res.body);
        final nextNumber = json.length + 1;
        final formatted = nextNumber.toString().padLeft(3, '0');
        idC.text = "BV$formatted";
      }
    } catch (e) {
      print("Gagal generate ID: $e");
      idC.text = "BV999";
    }
  }

  Future<void> simpan() async {
    final body = {
      'kode_produk': idC.text,
      'nama': namaC.text,
      'harga': hargaC.text,
      'stok': stokC.text,
      'foto': fotoC.text,
    };
    final op = widget.data == null ? 'insert' : 'update';
    print("Kirim ke PHP: $body");

    try {
      final res = await http.post(Uri.parse("$baseUrl?op=$op"), body: body);
      print("Respons dari PHP: ${res.body}");
      Navigator.pop(context);
    } catch (e) {
      print("Gagal kirim data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(224, 104, 172, 1),
        title: Text(widget.data == null ? "Tambah Produk" : "Edit Produk"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: idC,
                decoration: const InputDecoration(labelText: "Kode Produk"),
                readOnly: true,
              ),
              TextFormField(
                controller: namaC,
                decoration: const InputDecoration(labelText: "Nama Produk"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Nama Produk wajib diisi" : null,
              ),
              TextFormField(
                controller: hargaC,
                decoration: const InputDecoration(labelText: "Harga"),
                validator: (val) =>
                    val == null || val.isEmpty ? "Harga wajib diisi" : null,
              ),
              TextFormField(
                controller: stokC,
                decoration: const InputDecoration(labelText: "Stok"),
                keyboardType: TextInputType.number,
                validator: (val) =>
                    val == null || val.isEmpty ? "Stok wajib diisi" : null,
              ),
              DropdownButtonFormField<String>(
                value: fotoC.text.isNotEmpty ? fotoC.text : null,
                items: fotoList
                    .map((f) =>
                        DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (val) => setState(() => fotoC.text = val ?? ''),
                decoration:
                    const InputDecoration(labelText: "Pilih Foto Produk"),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                label: const Text("Simpan"),
                style:
                    ElevatedButton.styleFrom(backgroundColor: const Color.fromRGBO(224, 104, 172, 1)),
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    simpan();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}