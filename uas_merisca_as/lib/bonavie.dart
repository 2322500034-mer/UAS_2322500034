class Bonavie {
  String id;
  String nama;  
  int harga;
  int stok;
  String foto;

  Bonavie({
    required this.id,
    required this.nama,
    required this.harga,
    required this.stok,
    required this.foto,
  });

  factory Bonavie.fromJson(Map<String, dynamic> json) => Bonavie(
    id: json['kode_produk'] ?? '',
    nama: json['nama'] ?? '',   
    harga: int.tryParse(json['harga'].toString()) ?? 0,
    stok: int.tryParse(json['stok'].toString()) ?? 0,
    foto: json['foto'] ?? '',
  );

  Map<String, String> toForm() => {
    'kode_produk': id,
    'nama': nama,
    'harga': harga.toString(),
    'stok': stok.toString(),
    'foto': foto,
  };
}