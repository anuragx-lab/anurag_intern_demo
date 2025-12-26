import 'package:flutter/material.dart';

class AnimatedCharacter extends StatefulWidget {
  final String image; // png path
  const AnimatedCharacter({super.key, required this.image});

  @override
  State<AnimatedCharacter> createState() => _AnimatedCharacterState();
}

class _AnimatedCharacterState extends State<AnimatedCharacter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller; // this control the animation timing
  late final Animation<Offset> _animation; // the is for movement offset

  @override
  void initState() {
    super.initState();
    //animation controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _animation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(0, 0.1),
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut, // animation curve
    ));
  }

  @override
  void dispose() {
    _controller.dispose(); // dispose controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation, // applies vertical movemen
      child: Image.asset(
        widget.image, //character image
        height: 160, // height
      ),
    );
  }
}
