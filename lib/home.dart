import 'package:flutter/material.dart';
import 'onboarding_screens.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isOnboardingComplete = false;

  @override
  Widget build(BuildContext context) {
    if (!isOnboardingComplete) {
      return const OnboardingScreens();
    }

    return Scaffold(
      backgroundColor: const Color(0xFFfef1e4),
      appBar: AppBar(
        title: Text(
          'Luma',
          style: TextStyle(
            color: const Color(0xFF9e182b),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFFfef1e4),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFf2afbc).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite,
                size: 64,
                color: const Color(0xFF9e182b),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Bem-vinda ao seu espaço de cuidado!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF19070b),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Obrigada por confiar em nós. 💜',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: const Color(0xFF19070b).withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}