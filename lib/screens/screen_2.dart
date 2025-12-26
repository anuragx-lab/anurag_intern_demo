import 'package:anurag_intern_demo/screens/screen_3.dart';
import 'package:anurag_intern_demo/widgets/animated_character.dart';
import 'package:flutter/material.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pngFade; //png opacity control
  late Animation<double> _pngTranslate; // png verticle  movement control


  @override
  void initState() {
    super.initState();

    // animation controller for png fade and translate
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    //fade in animation
    _pngFade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    // slide up animation
    _pngTranslate = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose(); // using dispose to free memory
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF061A2D),
      body: LayoutBuilder(builder: (context, constraints) {
        const double visibleCircleHeight = 80.0;
        const double arrowButtonSize = 60.0;

        return Stack(
          children: [
            Column(
              // for alignment purpose
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(flex: 2),
                //text1
                const Text(
                  'FOCUS!\nYour Mind!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 30),
                //text2
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'Master words, unlock treasures and level up your journey.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                //animated character widget for screen used here
                AnimatedBuilder(
                  animation: _controller,
                  child: const AnimatedCharacter(
                    image: 'assets/images/monk.png',
                  ),
                  builder: (context, child) {
                    return Opacity(
                      opacity: _pngFade.value,
                      child: Transform.translate(
                        offset: Offset(
                          0,
                          // slide up animation from bottom of screen
                          (1 - _pngTranslate.value) * screenHeight,
                        ),
                        child: child,
                      ),
                    );
                  },
                ),

                const SizedBox(height: 12),
                //text3 name of character
                const Text(
                  'RIKU',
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

            //bottom screen circle
            Positioned(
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

            //nevigation button
            Positioned(
              bottom: visibleCircleHeight - (arrowButtonSize / 2),
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const Screen3(),
                      ),
                    );
                  },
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
      }),
    );
  }
}
