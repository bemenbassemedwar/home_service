import 'package:flutter/material.dart';

class OnboardingBody extends StatefulWidget {
  final String title;
  final String body;
  final String image;
  const OnboardingBody({super.key,required, required this.title, required this.body, required this.image });

  @override
  State<OnboardingBody> createState() => _OnboardingBodyState();
}

class _OnboardingBodyState extends State<OnboardingBody> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Column(
              children: [
                Container(
                  width: 277,
                  height: 318.489,
                 decoration:  BoxDecoration(color: Color(0xff0054A5),
                 borderRadius: BorderRadius.circular(19.5))
        
                ),
              ],
            ),
            Image.asset(widget.image)
          ],
        ),
        SizedBox(height: 40,),
        Column(children: [
          Text(widget.title,
          
          style: TextStyle(
              fontFamily: 'Poppins',
  fontSize: 28,
  fontWeight: FontWeight.bold,
  color: Color(0xffFFFFFF)

            ),)
          ],),
          SizedBox(height: 16,),
          Column(children: [
            Text(widget.body
            ,textAlign: TextAlign.center
            ,style: TextStyle(
              fontFamily: 'Poppins',
  fontSize: 16,
  fontWeight: FontWeight.w400,
  color: Color(0xffFFFFFF)

          ),)
        ],)
      ],
    );
    
  }
}