import 'package:flutter/material.dart';
import 'package:anurag_intern_demo/screens/screen_2.dart';
import 'package:anurag_intern_demo/widgets/animated_character.dart';


class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //BG color
      backgroundColor: const Color(0xFF061A2D),
      body: LayoutBuilder(
        // for screen size constraints
        builder: (context, constraints) {
          // height of visible circle
          const double visibleCircleHeight = 80.0;
          const double arrowButtonSize = 60.0;
          return Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(flex: 2),
                  //this one is title text
                  const Text(
                    'AHOY!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const Text(
                    'Welcome aboard!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      //fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  //sizebox for spacing
                  const SizedBox(height: 25),
                  //subtitle text for screen
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      'Learn Language as you sail\nthrough islands of adventure!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ),
                  //sizebox for spacing
                  const SizedBox(height: 40),
                  //animated character widget for screen used here
                  const AnimatedCharacter(
                    image: 'assets/images/pirate_frog.png',
                  ),
                  //sizebox for spacing
                  const SizedBox(height: 12),
                  // text for name
                  const Text(
                    'HOPPIE',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      letterSpacing: 2,
                      fontSize: 14,
                    ),
                  ),
                  const Spacer(flex: 3),
                ],
              ),

              // this is for Bottom green circle
              Positioned(
                // this is used to see required part of circle
                bottom: -(constraints.maxWidth - visibleCircleHeight),
                left: 0,
                right: 0,
                child: Container(
                  width: constraints.maxWidth,
                  height: constraints.maxWidth,
                  decoration: const BoxDecoration(
                    color: Color(0xFF7ED957),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // this is for navigation button
              Positioned(
                //position button  on top of greencircle
                bottom: visibleCircleHeight - (arrowButtonSize / 2),
                left: 0,
                right: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      // custom page transition code
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration:
                          const Duration(milliseconds: 1000),
                          // target screen for transition here we have screen 2
                          pageBuilder: (_, animation, __) =>
                          const Screen2(),
                          transitionsBuilder:
                              (_, animation, __, child) {
                            return Stack(
                              children: [
                                // screen sucked in from left side of screen
                                AnimatedBuilder(
                                  animation: animation,
                                  builder: (context, _) {
                                    return ClipPath(
                                      clipper: LeftHalfCircleClipper(
                                        progress: 1 - animation.value,
                                      ),
                                      child: this, // this is for current screen
                                    );
                                  },
                                ),

                                // screen 2fade in transition  code here
                                FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    },
                    // ui for the arrow button
                    child: Container(
                      width: arrowButtonSize,
                      height: arrowButtonSize,
                      decoration: BoxDecoration(
                        color: const Color(0xFF7ED957),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF061A2D),
                            spreadRadius: 7,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_forward,
                        size: 28,
                        color: Color(0xFF061A2D),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
// this is for left half circle clipper code
class LeftHalfCircleClipper extends CustomClipper<Path> {
  final double progress;

  LeftHalfCircleClipper({required this.progress});

  @override
  Path getClip(Size size) {
    final radius = size.height * progress;
    final centerY = size.height / 2;

    return Path()
      ..addOval(
        Rect.fromCircle(
          center: Offset(0, centerY),
          radius: radius,
        ),
      );
  }

  @override
  bool shouldReclip(covariant LeftHalfCircleClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}
