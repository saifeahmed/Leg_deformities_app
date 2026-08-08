import 'package:flutter/material.dart';

import '../../../data/models/exercise.dart';
import 'exercise_detail_screen.dart';

class AclExercisesScreen extends StatelessWidget {
  const AclExercisesScreen({super.key});

  static final List<Exercise> _exercises = [
    Exercise(
      title: 'walking',
      videoPath: 'assets/videos/1.mp4',
      description:
          'Walking is a fundamental exercise that helps improve mobility and strength in the knee after ACL surgery. Start with short distances and gradually increase as tolerated.',
      target: 'Quadriceps',
    ),
    Exercise(
      title: 'bilateral squats',
      videoPath: 'assets/videos/2.mp4',
      description: '''
1. Stand with your feet shoulder-width apart and your arms extended in front of you for balance.
2. Slowly lower your body by bending your knees and pushing your hips back, as if sitting in a chair.
3. Keep your back straight and your chest up throughout the movement. ''',
      target: 'Hamstrings',
    ),
    Exercise(
      title: 'single leg squat',
      videoPath: 'assets/videos/4.mp4',
      description: '''
1. Stand on one leg with the other leg lifted slightly off the ground.
2. Slowly lower your body by bending the knee of the standing leg, keeping your back straight. 
3. Push through the heel of the standing leg to return to the starting position.
''',
      target: 'Quadriceps, Hamstrings',
    ),
    Exercise(
      title: 'bilateral Landings',
      videoPath: 'assets/videos/3.mp4',
      description: '''
1. Stand with your feet shoulder-width apart and arms at your sides.
2. Jump off both feet and land softly, bending your knees to absorb the impact.
3. Focus on keeping your knees aligned with your toes and your body balanced.
''',
      target: 'Quadriceps, Hamstrings',
    ),
    Exercise(
      title: 'bilateral plyometric jumps',
      videoPath: 'assets/videos/5.mp4',
      description: '''
1. Stand with your feet shoulder-width apart and arms at your sides.
2. Bend your knees slightly and jump off both feet, aiming to land softly.  
3. Focus on landing with your knees aligned over your toes and your body balanced.
''',
      target: 'Quadriceps, Hamstrings',
    ),
    Exercise(
      title: 'single leg plyometric jumps ',
      videoPath: 'assets/videos/6.mp4',
      description: '''
1. Stand on one leg with the other leg lifted slightly off the ground.
2. Bend the knee of the standing leg slightly and jump off that foot, aiming to land softly.    
3. Focus on landing with your knee aligned over your toes and your body balanced.
''',
      target: 'Quadriceps, Hamstrings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ACL Recovery Exercises')),
      body: ListView.builder(
        itemCount: _exercises.length,
        itemBuilder: (context, index) {
          final exercise = _exercises[index];
          return Card(
            child: ListTile(
              title: Text(exercise.title),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseDetailScreen(exercise: exercise),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
