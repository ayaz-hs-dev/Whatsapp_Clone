import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_pin_code_fields/flutter_pin_code_fields.dart';
import 'package:wapp/features/app/const/app_const.dart';
import 'package:wapp/features/app/theme/style.dart';
import 'package:wapp/features/user/preasentation/cubit/credential/cubit/credeintial_cubit.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final TextEditingController _otpController = TextEditingController();
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    "Enter OTP",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: tabColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Log In in Wapp .",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  _pinCodeWidget(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            GestureDetector(
              onTap: _submitSmsCode,
              child: Container(
                width: 200,
                height: 40,
                margin: const EdgeInsets.only(top: 20),
                decoration: BoxDecoration(
                  color: tabColor,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Center(
                  child: Text(
                    "Next",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pinCodeWidget() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          PinCodeFields(
            onComplete: (value) {
              // Handle OTP completion
            },
            length: 6,
            keyboardType: TextInputType.number,
            activeBorderColor: tabColor,
            controller: _otpController,
          ),
          const SizedBox(height: 20),
          const Text(
            "Didn't receive the code? Resend",
            style: TextStyle(color: tabColor, fontSize: 16),
          ),
        ],
      ),
    );
  }

  void _submitSmsCode() {
    toast("otpCode ${_otpController.text}");
    if (_otpController.text.isNotEmpty) {
      BlocProvider.of<CredeintialCubit>(
        context,
      ).submitSmsCode(smsCode: _otpController.text);
    }
  }
}
