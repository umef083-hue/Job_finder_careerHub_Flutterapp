import 'dart:async';

import 'package:careerhub/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';


class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState()
  => _SplashScreenState();

}



class _SplashScreenState
    extends State<SplashScreen>{


  @override

  void initState(){

    super.initState();


    Timer(
        const Duration(seconds:7),
            (){

          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder:(context)
                  => const OnboardingScreen()
              )
          );

        }
    );


  }



  @override

  Widget build(BuildContext context){

    return Scaffold(


        body:Center(

            child:Column(

                mainAxisAlignment:
                MainAxisAlignment.center,


                children:[


                  Container(

                    height:100,

                    width:100,


                    decoration:BoxDecoration(

                        color:AppColors.primary,

                        borderRadius:
                        BorderRadius.circular(25)

                    ),


                    child:const Icon(

                      Icons.work,

                      size:60,

                      color:Colors.white,

                    ),

                  ),


                  const SizedBox(height:20),


                  const Text(

                    "CareerHub",

                    style:TextStyle(

                      fontSize:32,

                      fontWeight:
                      FontWeight.bold,

                    ),

                  ),


                  const SizedBox(height:10),


                  const Text(

                    "Find your dream job",

                  )

                ]

            )

        )

    );

  }


}