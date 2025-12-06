import 'package:flutter/material.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final controller = PageController();
  int index = 0;
  final data = [
    {'img': '🛍️', 'header': 'Discover Fashion', 'desc': 'Browse best-selling products.'},
    {'img': '🚚', 'header': 'Fast Delivery', 'desc': 'Get orders at your doorstep.'},
    {'img': '💳', 'header': 'Easy Payments', 'desc': 'Checkout in seconds.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: controller,
              onPageChanged: (i) => setState(() => index = i),
              itemCount: data.length,
              itemBuilder: (c, i) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(data[i]['img']!, style: TextStyle(fontSize: 60)),
                    SizedBox(height: 28),
                    Text(data[i]['header']!, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    SizedBox(height: 16),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 28),
                      child: Text(data[i]['desc']!, style: TextStyle(fontSize: 16), textAlign: TextAlign.center),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(data.length, (i) => Container(
              margin: EdgeInsets.all(6),
              width: index == i ? 32 : 10,
              height: 10,
              decoration: BoxDecoration(
                color: index == i ? Color(0xFF7C32FF) : Colors.grey[400],
                borderRadius: BorderRadius.circular(8),
              ),
            )),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF7C32FF),
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                if (index == data.length - 1) {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
                } else {
                  controller.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
                }
              },
              child: Container(
                width: double.infinity,
                alignment: Alignment.center,
                child: Text(index == data.length - 1 ? 'Get Started' : 'Next', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
