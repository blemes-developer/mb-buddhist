import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  final String backgroundImage;
  final String avatarImage;
  final String title;
  final String subtitle;
  final IconData actionIcon;
  final VoidCallback onActionPressed;
  final double height;

  const HomeHeader({
    super.key,
    required this.backgroundImage,
    required this.avatarImage,
    required this.title,
    required this.subtitle,
    required this.onActionPressed,
    this.actionIcon = Icons.translate,
    this.height = 140,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background
          Image.asset(
            backgroundImage,
            fit: BoxFit.cover,
          ),

          // Gradient overlay
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromARGB(140, 0, 0, 0),
                  Color.fromARGB(40, 0, 0, 0),
                ],
              ),
            ),
          ),

          // Content
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage(avatarImage),
                  ),

                  const SizedBox(width: 12),

                  // Title + Subtitle
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Action button
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(actionIcon, color: Colors.white),
                      onPressed: onActionPressed,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
