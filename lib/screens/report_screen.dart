// lib/screens/report_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  String? _selectedReason;
  final TextEditingController _descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dynamic args = ModalRoute.of(context)?.settings.arguments;
    final String title = args is Map ? args['title'] ?? 'បន្ទប់ជួលទំនើប តែកែវ' : 'បន្ទប់ជួលទំនើប តែកែវ';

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
                    'រាយការណ៍',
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
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Reported Item
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5E5E5)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.report_problem_rounded, color: Color(0xFFA32020), size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'កំពុងរាយការណ៍',
                                style: GoogleFonts.kantumruyPro(fontSize: 13, color: const Color(0xFF6B6B6B)),
                              ),
                              Text(
                                title,
                                style: GoogleFonts.bayon(fontSize: 16),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  Text(
                    'ជ្រើសរើសមូលហេតុ',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      _buildReasonOption('ព័ត៌មានមិនត្រឹមត្រូវ'),
                      _buildReasonOption('រូបភាពមិនពិត'),
                      _buildReasonOption('តម្លៃខុស'),
                      _buildReasonOption('មានឥរិយាបថមិនល្អ'),
                      _buildReasonOption('ផ្សេងៗ'),
                    ],
                  ),

                  const SizedBox(height: 32),

                  Text(
                    'ព័ត៌មានបន្ថែម (ជាជម្រើស)',
                    style: GoogleFonts.kantumruyPro(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _descriptionController,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      hintText: 'សូមពន្យល់បន្ថែមអំពីបញ្ហា...',
                      alignLabelWithHint: true,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Submit Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE5E5E5))),
            ),
            child: PrimaryButton(
              text: 'ផ្ញើរាយការណ៍',
              onPressed: _selectedReason != null
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('រាយការណ៍ត្រូវបានផ្ញើ សូមអរគុណ')),
                      );
                      Navigator.pop(context);
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReasonOption(String reason) {
    final bool selected = _selectedReason == reason;
    return GestureDetector(
      onTap: () => setState(() => _selectedReason = reason),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF0D2A5C) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF0D2A5C) : const Color(0xFFE5E5E5),
          ),
        ),
        child: Text(
          reason,
          style: GoogleFonts.kantumruyPro(
            fontSize: 15,
            color: selected ? Colors.white : const Color(0xFF1C1C1C),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}