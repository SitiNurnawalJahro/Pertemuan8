import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  final List<Map<String, dynamic>> mahasiswaList = [
    {'nama': 'Raka Pratama', 'nim': '20241011', 'kelas': '01SIFP001'},
    {'nama': 'Nanda Putri', 'nim': '20241012', 'kelas': '01SIFP001'},
    {'nama': 'Yoga Saputra', 'nim': '20241013', 'kelas': '01SIFP002'},
    {'nama': 'Salsa Amalia', 'nim': '20241014', 'kelas': '01SIFP002'},
    {'nama': 'Dimas Aditya', 'nim': '20241015', 'kelas': '01SIFP003'},
    {'nama': 'Aulia Rahma', 'nim': '20241016', 'kelas': '01SIFP003'},
    {'nama': 'Farhan Akbar', 'nim': '20241017', 'kelas': '01SIFP001'},
    {'nama': 'Lia Oktaviani', 'nim': '20241018', 'kelas': '01SIFP002'},
    {'nama': 'Bagas Kurniawan', 'nim': '20241019', 'kelas': '01SIFP003'},
    {'nama': 'Putri Maharani', 'nim': '20241020', 'kelas': '01SIFP001'},
  ];

  ListViewPage({super.key});

  final LinearGradient mainGradient = const LinearGradient(
    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      /// APPBAR MODERN
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'List Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: mainGradient),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
      ),

      /// BODY
      body: ListView.builder(
        itemCount: mahasiswaList.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final mahasiswa = mahasiswaList[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 14),

            /// CARD MODERN
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                colors: [Colors.white, Colors.grey.shade50],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            child: ListTile(
              contentPadding: const EdgeInsets.all(16),

              /// AVATAR NOMOR
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: Colors.transparent,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: mainGradient,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              /// NAMA
              title: Text(
                mahasiswa['nama'],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              /// SUBTITLE
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NIM: ${mahasiswa['nim']}',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    Text(
                      'Kelas: ${mahasiswa['kelas']}',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),

              /// ICON PANAH
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),

              /// TAP ACTION (DIALOG)
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => Dialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: mainGradient,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 40,
                          ),
                          const SizedBox(height: 12),

                          Text(
                            mahasiswa['nama'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            'NIM: ${mahasiswa['nim']}',
                            style: const TextStyle(color: Colors.white),
                          ),
                          Text(
                            'Kelas: ${mahasiswa['kelas']}',
                            style: const TextStyle(color: Colors.white),
                          ),

                          const SizedBox(height: 20),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Tutup"),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
