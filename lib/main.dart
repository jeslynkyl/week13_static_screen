import 'package:material_ui/material_ui.dart';

const Color kBlock = Color(0xFFD9D9D9);

void main() {
  runApp(const StudyPlannerApp());
}

class StudyPlannerApp extends StatelessWidget {
  const StudyPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study Planner',
      theme: ThemeData(colorSchemeSeed: Colors.grey, useMaterial3: true),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Study Planner (Hot Reload)'),
        centerTitle: true,
        backgroundColor: kBlock,
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              HeaderCard(),
              SizedBox(height: 16),
              ProgressBanner(),
              SizedBox(height: 16),
              TaskRow(
                title:
                    'Mathematics in the Modern World/BSIT/Chapters 5-6 Review',
                subtitle: '1:00 PM',
              ),
              SizedBox(height: 12),
              TaskRow(
                title: 'Understanding the Self/BSIT/Chapters 8-9 Activities',
                subtitle: '3:00 PM',
              ),
              SizedBox(height: 12),
              TaskRow(
                title: 'Object Oriented Programming/BSIT/Modules 1-4 Reading',
                subtitle: '11: AM',
              ),
              SizedBox(height: 12),
              MoreRowsBar(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: kBlock,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}

class HeaderCard extends StatelessWidget {
  const HeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: kBlock,
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFF5F5F5),
              border: Border.all(color: Colors.grey),
            ),
            child: const Text('Logo\nPlacement', textAlign: TextAlign.center),
          ),
          const SizedBox(height: 16),
          const Text('Study Planner Dashboard'),
          const SizedBox(height: 8),
          const Text('Today, November 28'),
        ],
      ),
    );
  }
}

class ProgressBanner extends StatelessWidget {
  const ProgressBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: kBlock,
      child: const Text('Progress: 2 out of 5 tasks done'),
    );
  }
}

class TaskRow extends StatelessWidget {
  const TaskRow({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      color: kBlock,
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFFFFBE6),
              border: Border.all(color: Colors.grey),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                const SizedBox(height: 4),
                Text(subtitle),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MoreRowsBar extends StatelessWidget {
  const MoreRowsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      alignment: Alignment.center,
      color: kBlock,
      child: const Text('+ more task rows below'),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        color: kBlock,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text('Calendar'),
            Text('Planner'),
            Text('Stats'),
            Text('Profile'),
          ],
        ),
      ),
    );
  }
}
