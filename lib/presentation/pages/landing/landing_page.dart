import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.terziaryColor, // Added background color
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blackColor, // Added button color
              ),
              onPressed: () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  "/home_page",
                      (route) => false,
                );
              },
              child: const Text(
                "Iniziamo la serata",
                style: TextStyle(color: AppColors.terziaryColor, fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}