import 'package:flutter/material.dart';
import 'package:home_service/login/login_view.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: SmoothPageIndicator(    
            
             controller: PageController(),  // PageController    
             count:  3,    
             effect:  const ExpandingDotsEffect(dotColor:Color.fromRGBO(255, 255, 255, 0.50),activeDotColor: Colors.white,
             dotHeight: 6,
             spacing: 4,
             radius: 79,
             ),
             
             onDotClicked: (index){    
            }
          ),
        ),
const Spacer(),
TextButton(onPressed: (){
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginView()));
}, child: const Text('skip',textAlign: TextAlign.end,style: TextStyle(color: const Color(0xFFFFFFCC)),),)

      ],
      
    );
  }
}