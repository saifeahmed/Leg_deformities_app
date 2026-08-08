import 'package:flutter/material.dart';

import '../../../core/constants/routes.dart';
import '../../../widgets/infocard.dart';

class InfoSection {
  final String title;
  final String fullText;

  InfoSection({required this.title, required this.fullText});
}

class InformationScreen extends StatelessWidget {
  InformationScreen({super.key});

  static const id = Routes.information;

  final Map<String, List<InfoSection>> _categories = {
    'Leg Deformities': [
      InfoSection(
        title: 'Causes',
        fullText:
            'Leg deformities can be caused by genetic or congenital conditions present at birth. They may also develop during growth due to diseases like rickets or Blount’s disease, or from injuries affecting bone development. In some cases, they result from acquired conditions such as arthritis or cerebral palsy.',
      ),
      InfoSection(
        title: 'Symptoms',
        fullText: '''
Leg deformities may cause abnormal leg shapes like bow legs or knock knees.
Patients often feel pain, difficulty walking, or notice limping.
In some cases, joint stiffness or uneven shoe wear appears due to poor alignment.
''',
      ),
      InfoSection(
        title: 'Prevention Tips',
        fullText: '''
Ensure children get enough vitamin D and calcium to support healthy bone growth.
Treat injuries and infections early to avoid affecting bone development.
Encourage good posture and proper walking habits during childhood.
''',
      ),
    ],
    'ACL Issues': [
      InfoSection(
        title: 'Causes',
        fullText: '''
ACL injuries often happen during sudden stops, pivots, or changes in direction, especially in sports like football or basketball.
They can also occur from direct impact to the knee, such as a fall or collision.
Weak muscles, poor technique, or improper footwear may increase the risk of tearing the ACL.
''',
      ),
      InfoSection(
        title: 'Symptoms',
        fullText: '''
Common symptoms include a "popping" sound at the time of injury, followed by swelling, pain, and instability in the knee.
Patients may find it difficult to bear weight on the affected leg or experience a feeling of the knee giving way.
''',
      ),
      InfoSection(
        title: 'Prevention Tips',
        fullText: '''
Strengthening exercises for the quadriceps and hamstrings can help stabilize the knee.  
Proper warm-up and stretching before physical activity reduce the risk of injury.
Using appropriate footwear and practicing good technique in sports can also prevent ACL injuries.
''',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Medical Information'),
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: _categories.entries.map((entry) {
          final categoryTitle = entry.key;
          final sections = entry.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                categoryTitle,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
              ),
              const SizedBox(height: 8),
              ...sections.map(
                (section) => InfoCard(
                  title: section.title,
                  content: section.fullText,
                ),
              ),
              const SizedBox(height: 24),
            ],
          );
        }).toList(),
      ),
    );
  }
}
