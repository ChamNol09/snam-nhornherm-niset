// lib/screens/delete_account_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  bool _confirmed = false;
  String? _reason;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
                Expanded(
                  child: Text(
                    'លុបគណនី',
                    style: GoogleFonts.bayon(
                      fontSize: 20,
                      color: const Color(0xFF0D2A5C),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEE2E2),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFFECACA)),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.warning_rounded,
                          color: Color(0xFFA32020),
                          size: 28,
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            'សកម្មភាពនេះមិនអាចត្រឡប់មកវិញបានទេ។ ទិន្នន័យទាំងអស់នឹងត្រូវបានលុបចោលជារៀងរហូត។',
                            style: TextStyle(
                              color: Color(0xFFA32020),
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  Text(
                    'មូលហេតុលុបគណនី',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      _buildReasonTile('ខ្ញុំមិនពេញចិត្តនឹងសេវាកម្ម'),
                      _buildReasonTile('ខ្ញុំរក្សាទុកគណនីមួយផ្សេងទៀត'),
                      _buildReasonTile('ខ្ញុំមិនប្រើប្រាស់ទៀតទេ'),
                      _buildReasonTile('ផ្សេងៗ'),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Confirmation Checkbox
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: _confirmed,
                        onChanged: (v) => setState(() => _confirmed = v ?? false),
                        activeColor: const Color(0xFFA32020),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _confirmed = !_confirmed),
                          child: const Text.rich(
                            TextSpan(
                              text: 'ខ្ញុំយល់ព្រមថា ការលុបគណនីនេះជាស្ថាពរ ហើយខ្ញុំនឹងមិនអាចយកទិន្នន័យត្រឡប់មកវិញបានទេ។',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B6B6B),
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'លុបគណនីរបស់ខ្ញុំ',
              backgroundColor: const Color(0xFFA32020),
              onPressed: _confirmed && _reason != null
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('គណនីត្រូវបានលុប សូមអរគុណ'),
                          backgroundColor: Color(0xFFA32020),
                        ),
                      );
                      Navigator.pushReplacementNamed(context, '/login');
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReasonTile(String reason) {
    final bool selected = _reason == reason;
    return GestureDetector(
      onTap: () => setState(() => _reason = reason),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFA32020).withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFFA32020) : const Color(0xFFE5E5E5),
          ),
        ),
        child: Text(
          reason,
          style: GoogleFonts.kantumruyPro(
            fontSize: 15,
            color: selected ? const Color(0xFFA32020) : const Color(0xFF1C1C1C),
          ),
        ),
      ),
    );
  }
}