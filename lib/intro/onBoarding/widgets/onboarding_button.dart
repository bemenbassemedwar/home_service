import 'package:flutter/material.dart';

class OnboardingButton extends StatefulWidget {
  const OnboardingButton({super.key});

  @override
  State<OnboardingButton> createState() => _OnboardingButtonState();
}

class _OnboardingButtonState extends State<OnboardingButton> {
  @override
  Widget build(BuildContext context) {
    return Column(
      
      children: [
        TextButton(onPressed: (){
          
       
        }, child:  Container(
          width: 327,
          height: 50,
          color: Color(0xff0054A5),
            child: Center(
              child: Text('Next',style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xffFFFFFF)
              ),),
            ),
          ),)
      ],
    );
  }
}