import 'package:flutter/material.dart';
import 'package:tic_tac_toe/colors/app_colors.dart';
import 'package:tic_tac_toe/game_boarding.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/background (1).png'),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColors.transparentColor,
          appBar: AppBar(backgroundColor: AppColors.transparentColor),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Pick who goes first?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w400,
                  color: AppColors.whiteColor,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // زر X
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                GameBoarding(playerSymbol: 'X'),
                          ),
                        );
                      },
                      child: Container(
                        height: 130,
                        margin: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: AppColors.whiteColor,
                        ),
                        padding: EdgeInsets.all(16),
                        child: Image.asset(
                          'assets/images/X.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  // زر O
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                GameBoarding(playerSymbol: 'O'),
                          ),
                        );
                      },
                      child: Container(
                        height: 130,
                        margin: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: AppColors.whiteColor,
                        ),
                        padding: EdgeInsets.all(16),
                        child: Image.asset(
                          'assets/images/O.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
