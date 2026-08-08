import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/routes.dart';
import '../../../core/utils/prediction_display.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/prediction_repository.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../widgets/cards.dart';
import '../../../widgets/custome_button_withIcon.dart';
import '../../../widgets/ScanResultCard.dart';
import '../../../widgets/main_bottom_nav.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const id = Routes.home;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(
        authRepository: context.read<AuthRepository>(),
        userRepository: context.read<UserRepository>(),
        predictionRepository: context.read<PredictionRepository>(),
      ),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            scrolledUnderElevation: 0,
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            title: Text(
              state.status == HomeStatus.loading
                  ? 'Welcome...'
                  : 'Welcome, ${state.userName ?? ''}!',
              style: const TextStyle(fontFamily: 'Lato'),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 10),
                child: IconButton(
                  icon: Image.asset('assets/profile-picture.png', height: 35),
                  onPressed: () =>
                      Navigator.pushNamed(context, Routes.profile),
                ),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
            child: ListView(
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Detection Types',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Lato',
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildCard1(
                      color1: const Color.fromARGB(255, 40, 139, 196),
                      color2: const Color(0xFF306da2),
                      ontap: () =>
                          Navigator.pushNamed(context, Routes.legDefDetect),
                      title: 'Leg Deformities',
                      subtitle: 'Detect structural abnormalities',
                      icon: 'assets/leg.png',
                    ),
                    buildCard1(
                      color1: const Color.fromARGB(255, 76, 109, 255),
                      color2: const Color(0xFF37bca6),
                      ontap: () =>
                          Navigator.pushNamed(context, Routes.aclDetect),
                      title: 'ACL Analysis',
                      subtitle: 'Assess ligament condition',
                      icon: 'assets/broken-bone.png',
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Quick Access',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Lato',
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: CustomeButtonWithicon(
                    title: 'Detection History',
                    subtitle: 'View past analyses',
                    icon: Icons.history,
                    iconcolor: const Color.fromARGB(255, 213, 90, 238),
                    ontab: () => Navigator.pushNamed(context, Routes.history),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: CustomeButtonWithicon(
                    title: 'Practice Exercises',
                    subtitle: 'Rehabilitation guides',
                    icon: Icons.fitness_center,
                    iconcolor: const Color.fromARGB(255, 226, 178, 55),
                    ontab: () => Navigator.pushNamed(context, Routes.practice),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: CustomeButtonWithicon(
                    title: 'Medical Information',
                    subtitle: 'Learn about conditions',
                    icon: Icons.info_outline,
                    iconcolor: Colors.blue,
                    ontab: () =>
                        Navigator.pushNamed(context, Routes.information),
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Row(
                    children: [
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Recent Results',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Lato',
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () =>
                            Navigator.pushNamed(context, Routes.history),
                        child: const Text(
                          'View All',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                            fontFamily: 'Lato',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                if (state.status == HomeStatus.loading)
                  const Center(child: CircularProgressIndicator())
                else if (state.status == HomeStatus.error)
                  const Center(child: Text('Error fetching predictions'))
                else if (state.recentScans.isEmpty)
                  const Center(child: Text('No predictions found'))
                else
                  Column(
                    children: state.recentScans.map((scan) {
                      return ScanResultCard(
                        title: scan.category,
                        resultText: PredictionDisplay.label(scan.topClass),
                        timeAgo: scan.timestamp != null
                            ? PredictionDisplay.timeAgo(scan.timestamp!)
                            : '',
                        dotColor: PredictionDisplay.dotColor(scan.topClass),
                      );
                    }).toList(),
                  ),
              ],
            ),
          ),
          bottomNavigationBar: const MainBottomNav(currentIndex: 0),
        );
      },
    );
  }
}
