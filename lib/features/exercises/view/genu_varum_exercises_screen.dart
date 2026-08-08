import 'package:flutter/material.dart';

import '../../../data/models/exercise.dart';
import 'exercise_detail_screen.dart';

class GenuVarumExercisesScreen extends StatelessWidget {
  const GenuVarumExercisesScreen({super.key});

  static final List<Exercise> _exercises = [
    Exercise(
      title: 'Side lunges',
      videoPath: 'assets/images/knessmo.gif',
      description: '''
1- Stand with the feet hip-width apart and place the arms in front of the chest.
2- Step widely sideways to the left.
3- Bend the knee as the foot touches the ground and push the hip backward.
4- Stand up and return to a neutral position.
5- Repeat 10–12 times and then switch legs.
''',
      target: 'Quadriceps, Hamstrings, Glutes',
    ),
    Exercise(
      title: 'Lying abduction',
      videoPath: 'assets/images/Lying abduction.gif',
      description: '''
 1-Lie on the left side with the legs one on top of the other.\n\n
 2-Lift the right leg at a 45-degree angle and hold for 1 second. Then lower the leg.\n\n
3-Repeat 10–12 times, and do the same with the other leg.\n\n
''',
      target: 'Hip Abductors',
    ),
    Exercise(
      title: 'Wall squat',
      videoPath: 'assets/images/WallSquat.gif',
      description: '''
1- Stand straight against a wall while keeping the body slightly away from the wall and the feet shoulder-width apart. \n\n
2-Squat to no more than 90 degrees and hold for 5–10 seconds while keeping the abdominal muscles contracted.\n\n
3-With more practice, a person may begin to hold the position for longer.\n\n
4-Adding a resistance band around the knees while doing this exercise may also help.\n\n
''',
      target: 'Quadriceps, Hamstrings, Glutes',
    ),
    Exercise(
      title: 'Standing Side Leg Raise',
      videoPath: 'assets/videos/ex4.mp4',
      description: '''
1-Stand up straight with your feet together.\n
2-Keep your hands clasped in front of you or on your waist for balance.\n
3-Slowly lift your right leg to the side while keeping your body straight.\n
4-Bring it back down next to the other leg.\n
5-Repeat the same movement with your left leg.\n
6-Keep your back straight throughout the exercise.\n
7-Alternate legs and repeat.\n''',
      target:
          'Strengthens outer thigh muscles and improves balance — helpful for genu varum (bow legs)',
    ),
    Exercise(
      title: 'Squat with Side-to-Side Knee Movement',
      videoPath: 'assets/videos/ex5.mp4',
      description: '''
1-Get into a squat position with your back straight.
2-Clasp your hands in front of you.
3-From the squat, shift your weight and bend slightly toward the right knee.
4-Return to the center, then shift toward the left knee.
5-Continue alternating right and left slowly and with control.
6-Breathe steadily throughout.
 ''',
      target:
          'Strengthens quadriceps, hamstrings, and glutes while promoting knee stability and alignment. This exercise can help improve the alignment of the knees in genu varum (bow legs)',
    ),
    Exercise(
      title: 'Heel Raises',
      videoPath: 'assets/videos/ex6.mp4',
      description: '''
1-Stand with your feet hip-width apart and your hands on your hips or a wall for balance. \n
2-Slowly raise your heels off the ground, standing on your toes. \n
3-Hold the position for a moment, then lower your heels back to the ground. \n
4-Repeat for 10-15 repetitions. ''',
      target:
          'Strengthens calf muscles and improves ankle stability, which can support knee alignment in genu varum (bow legs)',
    ),
    Exercise(
      title: 'Hip Flexor Stretch',
      videoPath: 'assets/videos/ex7.mp4',
      description: '''
1-Kneel on your right knee with your left foot in front, forming a 90-degree angle with both legs.\n
2-Shift your weight forward gently until you feel a stretch in the front of your right hip.\n
3-Hold the stretch for 15-30 seconds, then switch sides.\n
''',
      target:
          'Stretches hip flexors, which can help improve overall leg alignment and reduce tension around the knees',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Genu Varum Exercises')),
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
