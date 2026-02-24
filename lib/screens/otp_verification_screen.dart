// lib/screens/otp_verification_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/reusable_widgets.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  int _resendSeconds = 59;
  bool _isResendEnabled = false;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focusNodes[0].requestFocus());
  }

  void _startResendTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      setState(() {
        _resendSeconds--;
        if (_resendSeconds > 0) {
          _startResendTimer();
        } else {
          _isResendEnabled = true;
        }
      });
    });
  }

  void _onOtpChanged(int index, String value) {
    if (value.length == 1 && index < 3) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    if (_controllers.every((c) => c.text.length == 1)) {
      _verifyOtp();
    }
  }

  void _verifyOtp() {
    final otp = _controllers.map((c) => c.text).join();
    if (otp.length == 4) {
      // Get role from arguments
      final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
      final role = args?['role'] ?? 'student';

      if (role == 'landlord') {
        Navigator.pushReplacementNamed(context, '/landlord-dashboard');
      } else {
        Navigator.pushReplacementNamed(context, '/student-home');
      }
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) controller.dispose();
    for (var node in _focusNodes) node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(Icons.arrow_back_ios_new_rounded, size: 24),
                ),
              ),
              const SizedBox(height: 40),

              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF0D2A5C).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.verified_user_rounded,
                  size: 40,
                  color: Color(0xFF0D2A5C),
                ),
              ),
              const SizedBox(height: 32),

              Text(
                'ផ្ទៀងផ្ទាត់គណនី',
                style: GoogleFonts.bayon(
                  fontSize: 28,
                  color: const Color(0xFF0D2A5C),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'យើងបានផ្ញើលេខកូដ ៤ ខ្ទង់ទៅកាន់លេខ\n012 345 678',
                style: GoogleFonts.kantumruyPro(
                  fontSize: 15,
                  color: const Color(0xFF6B6B6B),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),

              // OTP Fields
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (index) {
                  return SizedBox(
                    width: 56,
                    height: 56,
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: GoogleFonts.kantumruyPro(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0D2A5C),
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(color: Color(0xFF0D2A5C), width: 2),
                        ),
                      ),
                      onChanged: (value) => _onOtpChanged(index, value),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 48),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'មិនទទួលបានលេខកូដ? ',
                    style: GoogleFonts.kantumruyPro(color: const Color(0xFF6B6B6B)),
                  ),
                  GestureDetector(
                    onTap: _isResendEnabled
                        ? () {
                            setState(() {
                              _resendSeconds = 59;
                              _isResendEnabled = false;
                            });
                            _startResendTimer();
                          }
                        : null,
                    child: Text(
                      _isResendEnabled
                          ? 'ផ្ញើម្តងទៀត'
                          : 'ផ្ញើម្តងទៀត (${_resendSeconds}s)',
                      style: GoogleFonts.kantumruyPro(
                        color: _isResendEnabled ? const Color(0xFF0D2A5C) : Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              PrimaryButton(
                text: 'បញ្ជាក់',
                onPressed: _verifyOtp,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}