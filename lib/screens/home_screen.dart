import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/common_widgets.dart';
import 'screening_screen.dart';
import 'result_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // a mini bar with label and percent, used in recent list
  Widget miniBar(String label, int percent, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                Text(
                  '$percent%',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 3),
            bar(percent / 100, color),
          ],
        ),
      ),
    );
  }

  Widget statBox(String number, String label, String sub, Color subColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: borderGrey),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            Text(
              number,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(sub, style: TextStyle(fontSize: 10, color: subColor)),
          ],
        ),
      ),
    );
  }

  Widget childCard(
    BuildContext context,
    String name,
    String age,
    String risk,
    Color riskBg,
    Color riskFg,
    int s,
    int w,
    int u,
    String driver,
    String id,
    Color driverColor,
  ) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ResultScreen()),
      ),
      child: card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      TextSpan(
                        text: '  $age',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                badge(risk, riskBg, riskFg),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                miniBar('Stunt', s, s > 50 ? red : green),
                miniBar('Waste', w, w > 30 ? brown : green),
                miniBar('Under', u, u > 50 ? red : (u > 30 ? brown : green)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  driver,
                  style: TextStyle(fontSize: 10, color: driverColor),
                ),
                Text(id, style: const TextStyle(fontSize: 10, color: navy)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: navy,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.child_care,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NutriCare',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      'Local Device Storage',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              'Child Growth Screening',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            const Text(
              'On-device Multi-Task AI with SHAP factor explanations for children under 5.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 46,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: navy,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ScreeningScreen()),
                ),
                icon: const Icon(Icons.add_circle_outline, size: 18),
                label: const Text('Start New Screening'),
              ),
            ),
            sectionTitle('This Week (SQLite)', '18 screened'),
            Row(
              children: [
                statBox('5', 'Stunting', 'High risk', red),
                statBox('2', 'Wasting', 'Moderate', brown),
                statBox('4', 'Underweight', 'High deficit', red),
              ],
            ),
            sectionTitle('Recent Screenings', 'Local History'),
            childCard(
              context,
              'Ayesha Bibi',
              '18 mo',
              'High Risk',
              const Color(0xFFFDE2E7),
              red,
              74,
              38,
              68,
              'Top driver: Water source',
              '#NC-1042',
              Colors.grey,
            ),
            childCard(
              context,
              'Bilal Ahmad',
              '34 mo',
              'Moderate',
              const Color(0xFFFFF0C9),
              brown,
              41,
              18,
              36,
              'Top driver: Dietary diversity',
              '#NC-1041',
              Colors.grey,
            ),
            childCard(
              context,
              'Zainab Noor',
              '9 mo',
              'Low Risk',
              const Color(0xFFD9F4E3),
              green,
              14,
              11,
              16,
              'Protective: Maternal education',
              '#NC-1040',
              green,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: navy,
        onTap: (i) {
          if (i == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ScreeningScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.edit_note), label: 'Screen'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}

// ---------- NEW SCREENING ----------

