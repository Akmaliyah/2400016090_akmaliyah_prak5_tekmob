import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Kalkulator extends StatefulWidget {
  const Kalkulator({super.key});

  @override
  State<Kalkulator> createState() => _KalkulatorState();
}

class _KalkulatorState extends State<Kalkulator> {
  final TextEditingController _angka1Controller = TextEditingController();
  final TextEditingController _angka2Controller = TextEditingController();

  String _hasil = "0";
  String _errorMessage = "";

  void _hitung(String operasi) {
    if (_angka1Controller.text.isEmpty || _angka2Controller.text.isEmpty) {
      setState(() {
        _errorMessage = "Harap isi kedua angka!";
        _hasil = "0";
      });
      return;
    }

    double angka1 = double.tryParse(_angka1Controller.text) ?? 0;
    double angka2 = double.tryParse(_angka2Controller.text) ?? 0;
    double kalkulasi = 0;

    setState(() {
      _errorMessage = "";

      switch (operasi) {
        case '+':
          kalkulasi = angka1 + angka2;
          break;
        case '-':
          kalkulasi = angka1 - angka2;
          break;
        case 'x':
          kalkulasi = angka1 * angka2;
          break;
        case '/':
          if (angka2 == 0) {
            _errorMessage = "Tidak Bisa Dibagi dengan nol!";
            _hasil = "-";
            return;
          }
          kalkulasi = angka1 / angka2;
          break;
      }

      if (kalkulasi == kalkulasi.toInt()) {
        _hasil = kalkulasi.toInt().toString();
      } else {
        _hasil = kalkulasi.toStringAsFixed(2);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 20),
          TextField(
            controller: _angka1Controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Angka Pertama',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _angka2Controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Angka Kedua',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 10),
          if (_errorMessage.isNotEmpty)
            Center(
              child: Text(
                _errorMessage,
                style: GoogleFonts.poppins(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),

          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCalcButton('+', const Color.fromRGBO(33, 150, 243, 1)),
              _buildCalcButton('-', const Color.fromARGB(255, 251, 221, 85)),
              _buildCalcButton('x', const Color.fromARGB(255, 248, 131, 228)),
              _buildCalcButton('/', const Color.fromARGB(255, 225, 109, 246)),
            ],
          ),

          const SizedBox(height: 40),

          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 24.0,
              horizontal: 16.0,
            ),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.blue.shade200, width: 2),
            ),
            child: Column(
              children: [
                Text(
                  'Hasil Perhitungan',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.blue.shade400,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _hasil,
                  style: GoogleFonts.poppins(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade800,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalcButton(String label, Color color) {
    return ElevatedButton(
      onPressed: () => _hitung(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}
