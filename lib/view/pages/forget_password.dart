import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(color: Colors.green[50]),
        padding:  EdgeInsets.only(left: 16.0, right: 16.0, top: 60.0, bottom: 16.0),
        
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/appIcon.jpg", width: 50, height: 50),
                  const SizedBox(width: 10),
                  Text(
                    "FarmConnection",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[700],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.0),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Email address',
                  suffixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 16.0),
               ElevatedButton(
                onPressed: () {
                  // Handle password reset logic here
                },
                child: Text('Reset Password'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}