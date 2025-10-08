import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:home_service/core/router/routes.dart';
import 'package:home_service/core/theme/theme_extension.dart';
import 'package:pinput/pinput.dart';

class EmailVerify extends StatefulWidget {
  const EmailVerify({super.key});

  @override
  State<EmailVerify> createState() => _EmailVerifyState();
}

class _EmailVerifyState extends State<EmailVerify> {
  String pinCode = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          child: const Icon(Icons.arrow_back),
          onTap: () {
            context.pop();
          },
        ),
        title: Image.asset(
          'assets/Logo.png',
          width: 28,
          height: 24,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'Enter 5-digit PIN code sent to your Email address',
              style: TextStyle(
                fontSize: 18,
                color: context.appTheme.black,
              ),
            ),
          ),
          const SizedBox(
            height: 35,
          ),
          Pinput(
            length: 5,
            onChanged: (value) {
              setState(() {
                pinCode = value;
              });
            },
            onCompleted: (value) {
              print('Completed PIN: $value');
            },
            defaultPinTheme: PinTheme(
              width: 56,
              height: 56,
              textStyle: const TextStyle(
                  fontSize: 20,
                  color: Color.fromRGBO(30, 60, 87, 1),
                  fontWeight: FontWeight.w600),
              decoration: BoxDecoration(
                border: Border.all(color: context.appTheme.black),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            submittedPinTheme: PinTheme(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                border: Border.all(color: context.appTheme.primaryBlue),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(
            height: 57,
          ),
          SizedBox(
            height: 56,
            width: 325,
            child: ElevatedButton(
              onPressed: () {
                context.push(AppRoutes.home);
              },
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  context.appTheme.primaryBlue,
                ),
              ),
              child: Text(
                'Verify',
                style: TextStyle(
                    color: context.appTheme.primarywhite,
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Did not received code?',
                style: TextStyle(
                    color: context.appTheme.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500),
              ),
              InkWell(
                onTap: () {},
                child: Text(
                  'send again',
                  style: TextStyle(
                      color: context.appTheme.primaryBlue,
                      fontSize: 16,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
