import 'package:flutter/material.dart';

class RadiobuttonPage extends StatefulWidget {
  const RadiobuttonPage({super.key});

  @override
  State<RadiobuttonPage> createState() => _RadiobuttonPageState();
}

class _RadiobuttonPageState extends State<RadiobuttonPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _umurController = TextEditingController();

  String? _gender;
  String? _job;
  String? _workType;

  final List<String> jobs = [
    "Admin",
    "Guru",
    "Programmer",
    "Pengusaha",
    "Desainer",
  ];

  final List<String> workTypes = [
    "Full Time",
    "Part Time",
    "Freelance",
    "Kontrak",
  ];

  /// 🔥 WARNA UTAMA (SAMA KAYAK LISTVIEW)
  final Color primaryColor = Colors.blue;

  Widget section(String title, Widget child) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  /// 🔥 GENDER CARD
  Widget genderCard(String title, IconData icon) {
    final selected = _gender == title;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _gender = title),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected ? primaryColor : Colors.grey[100],
            borderRadius: BorderRadius.circular(18),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.3),
                      blurRadius: 10,
                    ),
                  ]
                : [],
          ),
          child: Column(
            children: [
              AnimatedScale(
                scale: selected ? 1.2 : 1,
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  icon,
                  size: 30,
                  color: selected ? Colors.white : Colors.grey[700],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate() &&
        _gender != null &&
        _job != null &&
        _workType != null) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text("Data Berhasil Disimpan"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _infoRow("Nama", _nameController.text),
              _infoRow("Umur", _umurController.text),
              _infoRow("Gender", _gender!),
              _infoRow("Job", _job!),
              _infoRow("Tipe", _workType!),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Lengkapi semua data")));
    }
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      /// 🔥 APPBAR CLEAN
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text("Form Modern"),
        centerTitle: true,
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// DATA DIRI
            section(
              "Data Diri",
              Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: "Nama",
                      prefixIcon: Icon(Icons.person, color: primaryColor),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (v) => v!.isEmpty ? "Wajib diisi" : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _umurController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Umur",
                      prefixIcon: Icon(Icons.cake, color: primaryColor),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (v) => v!.isEmpty ? "Wajib diisi" : null,
                  ),
                ],
              ),
            ),

            /// GENDER
            section(
              "Jenis Kelamin",
              Row(
                children: [
                  genderCard("Laki-laki", Icons.male),
                  const SizedBox(width: 10),
                  genderCard("Perempuan", Icons.female),
                ],
              ),
            ),

            /// JOB
            section(
              "Pekerjaan",
              Wrap(
                spacing: 8,
                children: jobs.map((job) {
                  final selected = _job == job;
                  return ChoiceChip(
                    label: Text(job),
                    selected: selected,
                    selectedColor: primaryColor,
                    backgroundColor: Colors.grey[100],
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : Colors.black,
                    ),
                    onSelected: (val) =>
                        setState(() => _job = val ? job : null),
                  );
                }).toList(),
              ),
            ),

            /// WORK TYPE
            section(
              "Tipe Pekerjaan",
              Column(
                children: workTypes.map((wt) {
                  return Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: RadioListTile(
                      value: wt,
                      groupValue: _workType,
                      activeColor: primaryColor,
                      title: Text(wt),
                      onChanged: (val) =>
                          setState(() => _workType = val.toString()),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 10),

            /// BUTTON
            ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                "Submit",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
