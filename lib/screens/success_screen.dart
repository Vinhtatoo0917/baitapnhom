import 'package:flutter/material.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade50,
        elevation: 0,
        title: const Text('Payment Complete', style: TextStyle(color: Color(0xFFC62828))),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Payment Successful', style: TextStyle(color: Colors.lightGreen, fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              Image.asset('images/check.png', height: 150),
              const SizedBox(height: 30),
              const Text('Your payment has been approved!', style: TextStyle(color: Colors.green, fontSize: 18)),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                   Text('₹ ', style: TextStyle(fontSize: 24, color: Colors.blueGrey)),
                   Text('1147', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                   Text('.08', style: TextStyle(fontSize: 24, color: Colors.blueGrey)),
                ],
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC62828),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
                  ),
                  child: const Text('Back to Home', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
