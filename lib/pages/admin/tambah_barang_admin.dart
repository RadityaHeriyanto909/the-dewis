
import 'package:flutter/material.dart';

const Color coklatTambah = Color(0xFF592301);
const Color peachTambah = Color(0xFFFFD6B4);
const Color garisTambah = Color(0xFFE5C3A8);
const Color teksTambah = Color(0xFF35251B);
const Color sekunderTambah = Color(0xFF87624B);


class TambahBarangAdmin extends StatefulWidget {
  final List<String> daftarKategori;

  const TambahBarangAdmin({
    super.key,
    this.daftarKategori = const [
      'Alat Dapur',
      'Bahan Makanan',
      'Perlengkapan Sajian',
      'Kebersihan',
    ],
  });

  @override
  State<TambahBarangAdmin> createState() =>
      _TambahBarangAdminState();
}

class _TambahBarangAdminState
    extends State<TambahBarangAdmin> {
  final formKey = GlobalKey<FormState>();

  final kodeController = TextEditingController();
  final namaController = TextEditingController();
  final stokController = TextEditingController();
  final minimumController = TextEditingController();
  final hargaController = TextEditingController();

  String? kategoriDipilih;
  String satuanDipilih = 'pcs';

  final List<String> daftarSatuan = [
    'pcs',
    'kg',
    'gram',
    'liter',
    'ml',
    'kotak',
    'pak',
    'botol',
  ];

  @override
  void initState() {
    super.initState();

    final kategoriValid = widget.daftarKategori
        .where((item) => item != 'Semua kategori')
        .toList();

    if (kategoriValid.isNotEmpty) {
      kategoriDipilih = kategoriValid.first;
    }
  }

  @override
  void dispose() {
    kodeController.dispose();
    namaController.dispose();
    stokController.dispose();
    minimumController.dispose();
    hargaController.dispose();
    super.dispose();
  }

  InputDecoration dekorasi(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 12,
        color: Colors.grey,
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: garisTambah),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: garisTambah),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(
          color: coklatTambah,
          width: 1.5,
        ),
      ),
    );
  }

  Widget label(String teks) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        teks,
        style: const TextStyle(
          color: teksTambah,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget inputTeks({
    required String judul,
    required String hint,
    required TextEditingController controller,
    TextInputType keyboard = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label(judul),
        TextFormField(
          controller: controller,
          keyboardType: keyboard,
          decoration: dekorasi(hint),
          validator: validator ??
              (value) {
                if (value == null || value.trim().isEmpty) {
                  return '$judul wajib diisi';
                }
                return null;
              },
        ),
      ],
    );
  }

  Widget pilihanKategori() {
    final kategoriValid = widget.daftarKategori
        .where((item) => item != 'Semua kategori')
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label('Kategori Barang'),
        DropdownButtonFormField<String>(
          initialValue: kategoriDipilih,
          isExpanded: true,
          decoration: dekorasi('Pilih kategori'),
          items: kategoriValid.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(fontSize: 12),
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              kategoriDipilih = value;
            });
          },
          validator: (value) {
            if (value == null) {
              return 'Kategori wajib dipilih';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget pilihanSatuan() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label('Satuan'),
        DropdownButtonFormField<String>(
          initialValue: satuanDipilih,
          isExpanded: true,
          decoration: dekorasi('Pilih satuan'),
          items: daftarSatuan.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(fontSize: 12),
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                satuanDipilih = value;
              });
            }
          },
        ),
      ],
    );
  }

  void simpanBarang() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final stok = int.parse(stokController.text);
    final minimum = int.parse(minimumController.text);
    final harga = int.parse(hargaController.text);

    final barangBaru = <String, String>{
      'kode': kodeController.text.trim().toUpperCase(),
      'nama': namaController.text.trim(),
      'kategori': kategoriDipilih!,
      'stok': stok.toString(),
      'satuan': satuanDipilih,
      'min': minimum.toString(),
      'harga': harga.toString(),
      'status': stok > minimum ? 'Aman' : 'Menipis',
    };

    Navigator.pop(context, barangBaru);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: peachTambah,
      appBar: AppBar(
        backgroundColor: coklatTambah,
        foregroundColor: Colors.white,
        title: const Text(
          'THE DEWIS',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 750),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'TAMBAH BARANG',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: coklatTambah,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Lengkapi informasi barang yang akan ditambahkan.',
                      style: TextStyle(
                        fontSize: 12,
                        color: sekunderTambah,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: garisTambah),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          inputTeks(
                            judul: 'Kode Barang',
                            hint: 'Contoh: BK-003',
                            controller: kodeController,
                            validator: (value) {
                              if (value == null ||
                                  value.trim().isEmpty) {
                                return 'Kode barang wajib diisi';
                              }
                              if (!RegExp(r'^[A-Za-z0-9-]+$')
                                  .hasMatch(value.trim())) {
                                return 'Gunakan huruf, angka, atau tanda -';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 18),
                          inputTeks(
                            judul: 'Nama Barang',
                            hint: 'Masukkan nama barang',
                            controller: namaController,
                          ),
                          const SizedBox(height: 18),
                          pilihanKategori(),
                          const SizedBox(height: 18),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: inputTeks(
                                  judul: 'Jumlah Stok',
                                  hint: 'Contoh: 10',
                                  controller: stokController,
                                  keyboard: TextInputType.number,
                                  validator: (value) {
                                    final angka =
                                        int.tryParse(value ?? '');
                                    if (angka == null || angka < 0) {
                                      return 'Masukkan angka valid';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(child: pilihanSatuan()),
                            ],
                          ),
                          const SizedBox(height: 18),
                          inputTeks(
                            judul: 'Stok Minimum',
                            hint: 'Contoh: 5',
                            controller: minimumController,
                            keyboard: TextInputType.number,
                            validator: (value) {
                              final angka =
                                  int.tryParse(value ?? '');
                              if (angka == null || angka < 0) {
                                return 'Masukkan angka valid';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 18),
                          inputTeks(
                            judul: 'Harga Barang (Rp)',
                            hint: 'Contoh: 185000',
                            controller: hargaController,
                            keyboard: TextInputType.number,
                            validator: (value) {
                              final angka =
                                  int.tryParse(value ?? '');
                              if (angka == null || angka < 0) {
                                return 'Masukkan harga valid';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            height: 47,
                            child: ElevatedButton.icon(
                              onPressed: simpanBarang,
                              icon: const Icon(
                                Icons.save_outlined,
                                size: 18,
                              ),
                              label: const Text('SIMPAN BARANG'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: coklatTambah,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(9),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            height: 45,
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: coklatTambah,
                                side: const BorderSide(
                                  color: garisTambah,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(9),
                                ),
                              ),
                              child: const Text('BATAL'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Center(
                      child: Text(
                        'THE DEWIS • Sistem Informasi Persediaan Barang',
                        style: TextStyle(
                          color: sekunderTambah,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

