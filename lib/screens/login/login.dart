import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            colors: [
              AppColors.primary.withOpacity(1.0),
              AppColors.primary.withOpacity(0.8),
              AppColors.primary.withOpacity(0.9),
            ]
          )
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100,),
            Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeInUp(duration: Duration(milliseconds: 1000), child: Text("Login", style: TextStyle(color: Colors.white, fontSize: 40),)),
                  SizedBox(height: 10,),
                  FadeInUp(duration: Duration(milliseconds: 1200),child: Text("Welcome Back", style: TextStyle(fontSize: 18,color: Colors.white,),),)
                ],
              ),
            ),
            SizedBox(height: 20,),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(60),
                      topRight: Radius.circular(60)
                    )
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      SizedBox(height: 80,),
                      FadeInUp(duration: Duration(milliseconds: 1000),child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow:[
                            BoxShadow(
                                color: Colors.grey.shade300,
                                blurRadius: 20,
                                offset: Offset(0, 10)
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.only(left: 20, right: 20, top:10, bottom: 10),
                              decoration: BoxDecoration(
                                border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
                              ),
                              child: TextField(
                                decoration: InputDecoration(
                                    hint: Text("Enter your email", style: TextStyle(color: Colors.grey),),
                                    border: InputBorder.none
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 20, right: 20, top:10, bottom: 10),
                              child: TextField(
                                decoration: InputDecoration(
                                    hint: Text("Password", style: TextStyle(color: Colors.grey),),
                                    border: InputBorder.none
                                ),
                              ),
                            )
                          ],
                        ),
                      )),
                      SizedBox(height: 60,),
                      FadeInUp(duration: Duration(milliseconds: 1000),child: Text("Forgot Password?", style: TextStyle(color: Colors.grey),),),
                      SizedBox(height: 55,),
                      FadeInUp(duration: Duration(milliseconds: 1000), child: Container(
                        height: 50,
                        margin: EdgeInsets.symmetric(horizontal: 50),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: AppColors.primary
                        ),
                        child: Center(
                          child: Text("Login", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),),
                        ),
                      )),
                      SizedBox(height: 60,),
                      FadeInUp(duration: Duration(milliseconds: 1000), child: Text("Continue with Social Media", style: TextStyle(color: Colors.grey),),),
                      SizedBox(height: 20,),
                      FadeInUp(duration: Duration(milliseconds: 1000), child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: AppColors.primary
                              ),
                              child: Center(
                                child: Text("Google", style: TextStyle(color: Colors.white, fontSize: 16,),),
                              ),
                            ),
                          ),
                          SizedBox(width: 20,),
                          Expanded(
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: Colors.blue.shade700
                              ),
                              child: Center(
                                child: Text("Facebook", style: TextStyle(color: Colors.white, fontSize: 16,),),
                              ),
                            ),
                          ),
                        ],
                      ))
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
