import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilCard extends StatelessWidget {
  const ProfilCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 255, 255),
        border: Border(
          bottom: BorderSide(
            color: const Color.fromARGB(255, 206, 204, 204),
            width: 2.0,
          ),
        ),
      ),

      child: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 40.0,
              horizontal: 24.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color.fromARGB(255, 124, 189, 242),
                      width: 2,
                    ),
                  ),
                  child: const CircleAvatar(
                    radius: 83,
                    backgroundImage: AssetImage('assets/images/akmal.jpg'),
                    onBackgroundImageError: null,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Akmaliyah Hidayatul Jannah',
                  style: GoogleFonts.poppins(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 6),
                Text(
                  'Mahasiswa Sistem Informasi',
                  style: GoogleFonts.baloo2(
                    fontSize: 16,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Text(
                    'Universitas Ahmad Dahlan',
                    style: GoogleFonts.poppins(
                      color: Colors.blue.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 32),
                Text(
                  'Hallo semuanya, saat ini saya adalah mahasiswa semester 4 program studi Sistem Informasi. Kesibukan saya saat ini sealain menjadi mahasiswa aktif, saya juga menjadi Google Student Ambassador di Universitas Ahmad Dahlan Yogyakarta.',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    color: Colors.grey.shade600,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
