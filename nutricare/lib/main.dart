import 'package:flutter/material.dart';

void main() {
  runApp(const NutriCareApp());
}

// colors used everywhere
const navy = Color(0xFF0B1F8F);
const red = Color(0xFFE5254B);
const green = Color(0xFF1E8A4C);
const brown = Color(0xFFB4540A);
const bgGrey = Color(0xFFF1F3F8);
const borderGrey = Color(0xFFE2E5EC);

class NutriCareApp extends StatelessWidget {
  const NutriCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NutriCare',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
      ),
      home: const HomeScreen(),
    );
  }
}

// ---------- small reusable widgets ----------

Widget badge(String text, Color bg, Color fg) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      text,
      style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.bold),
    ),
  );
}

Widget bar(double value, Color color) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(5),
    child: LinearProgressIndicator(
      value: value,
      minHeight: 5,
      backgroundColor: borderGrey,
      color: color,
    ),
  );
}

Widget card({required Widget child, Color? color}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(12),
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      color: color ?? Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: borderGrey),
    ),
    child: child,
  );
}

Widget sectionTitle(String title, [String? right]) {
  return Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 8),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        if (right != null)
          Text(right, style: const TextStyle(fontSize: 11, color: navy)),
      ],
    ),
  );
}

// ---------- HOME ----------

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

class ScreeningScreen extends StatefulWidget {
  const ScreeningScreen({super.key});

  @override
  State<ScreeningScreen> createState() => _ScreeningScreenState();
}

class _ScreeningScreenState extends State<ScreeningScreen> {
  String sex = 'Female';
  String breastfeeding = 'Yes';
  String diarrhea = 'Yes';
  String fever = 'No';
  String cough = 'No';
  String area = 'Rural';

  String motherEdu = 'No Education';
  String fatherEdu = 'Primary';
  String wealth = 'Poorest';
  String water = 'Unimproved (Unprotected Well)';
  String sanitation = 'Unimproved (Open Pit)';
  String fuel = 'Solid Biomass (Wood / Dung)';

  Widget header(String title, String count) {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          Text(count, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, top: 6),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, color: Colors.grey),
      ),
    );
  }

  Widget numberField(String text, String value) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            label(text),
            TextFormField(
              initialValue: value,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                filled: true,
                fillColor: bgGrey,
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Yes/No or Female/Male style switch
  Widget toggle(
    List<String> options,
    String selected,
    Function(String) onPick,
  ) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: bgGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: options.map((o) {
          final isOn = o == selected;
          return GestureDetector(
            onTap: () => onPick(o),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: isOn ? navy : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                o,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isOn ? Colors.white : Colors.black87,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // row with a question on left and yes/no on right
  Widget yesNoRow(String text, String value, Function(String) onPick) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text, style: const TextStyle(fontSize: 12)),
          toggle(['Yes', 'No'], value, onPick),
        ],
      ),
    );
  }

  Widget dropdown(
    String text,
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label(text),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: bgGrey,
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            style: const TextStyle(fontSize: 12, color: Colors.black),
            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'New Screening',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          header('1. Child & Illness', '9 fields'),
          card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    numberField('Child Age (mo)', '18'),
                    numberField('Birth Weight (kg)', '2.6'),
                  ],
                ),
                label('Child Sex'),
                Center(
                  child: toggle(
                    ['Female', 'Male'],
                    sex,
                    (v) => setState(() => sex = v),
                  ),
                ),
                Row(
                  children: [
                    numberField('Birth Order', '4'),
                    numberField('Birth Interval (mo)', '22'),
                  ],
                ),
                const SizedBox(height: 6),
                yesNoRow(
                  'Current Breastfeeding',
                  breastfeeding,
                  (v) => setState(() => breastfeeding = v),
                ),
                yesNoRow(
                  'Diarrhea (past 2 weeks)',
                  diarrhea,
                  (v) => setState(() => diarrhea = v),
                ),
                yesNoRow(
                  'Fever (past 2 weeks)',
                  fever,
                  (v) => setState(() => fever = v),
                ),
                yesNoRow(
                  'Cough (past 2 weeks)',
                  cough,
                  (v) => setState(() => cough = v),
                ),
              ],
            ),
          ),
          header('2. Parents & Care', '4 fields'),
          card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    numberField("Mother's Age (yr)", '29'),
                    numberField('ANC Visits', '2'),
                  ],
                ),
                dropdown("Mother's Education", motherEdu, [
                  'No Education',
                  'Primary',
                  'Secondary',
                  'Higher',
                ], (v) => setState(() => motherEdu = v!)),
                dropdown("Father's Education", fatherEdu, [
                  'No Education',
                  'Primary',
                  'Secondary',
                  'Higher',
                ], (v) => setState(() => fatherEdu = v!)),
              ],
            ),
          ),
          header('3. Household', '7 fields'),
          card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    numberField('Household Size', '7'),
                    numberField('Children Under 5', '2'),
                  ],
                ),
                label('Residence Area'),
                Center(
                  child: toggle(
                    ['Rural', 'Urban'],
                    area,
                    (v) => setState(() => area = v),
                  ),
                ),
                dropdown('Wealth Index', wealth, [
                  'Poorest',
                  'Poorer',
                  'Middle',
                  'Richer',
                  'Richest',
                ], (v) => setState(() => wealth = v!)),
                dropdown('Water Source', water, [
                  'Unimproved (Unprotected Well)',
                  'Improved (Piped)',
                  'Improved (Tube Well)',
                ], (v) => setState(() => water = v!)),
                dropdown('Sanitation Facility', sanitation, [
                  'Unimproved (Open Pit)',
                  'Improved (Flush)',
                ], (v) => setState(() => sanitation = v!)),
                dropdown('Cooking Fuel', fuel, [
                  'Solid Biomass (Wood / Dung)',
                  'Gas',
                  'Electricity',
                ], (v) => setState(() => fuel = v!)),
              ],
            ),
          ),
          const SizedBox(height: 70),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: SizedBox(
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
              MaterialPageRoute(builder: (_) => const ResultScreen()),
            ),
            icon: const Icon(Icons.memory, size: 18),
            label: const Text('Run Offline AI Screening'),
          ),
        ),
      ),
    );
  }
}

// ---------- RESULT ----------

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  bool showShap = true;

  Widget riskCard(
    String title,
    String sub,
    int percent,
    String level,
    Color color,
    Color bg,
  ) {
    return card(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Row(
                children: [
                  Text(
                    '$percent%',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(width: 6),
                  badge(level, bg, color),
                ],
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              sub,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 6),
          bar(percent / 100, color),
        ],
      ),
    );
  }

  Widget factor(String name, String value, double amount, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontSize: 11)),
              Text(
                value,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          bar(amount, color),
        ],
      ),
    );
  }

  Widget tab(String text, bool on, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: on ? navy : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: on ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AI Risk Result',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              '#NC-1042 · On-Device LiteRT',
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: badge('High Risk', const Color(0xFFFDE2E7), red),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          card(
            color: const Color(0xFFEAF0FF),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ayesha Bibi',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      '18 months · Female · Saved on device',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
                badge('No Z-leakage', Colors.white, navy),
              ],
            ),
          ),
          sectionTitle('Multi-Task Risk', '3 Joint Outcomes'),
          riskCard(
            'Stunting',
            'Chronic growth delay risk',
            74,
            'High',
            red,
            const Color(0xFFFDE2E7),
          ),
          riskCard(
            'Underweight',
            'Composite weight deficit risk',
            68,
            'High',
            red,
            const Color(0xFFFDE2E7),
          ),
          riskCard(
            'Wasting',
            'Acute weight-for-height risk',
            38,
            'Moderate',
            brown,
            const Color(0xFFFFF0C9),
          ),
          card(
            color: const Color(0xFFE3E6FF),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Task Correlation',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      'r = +0.68',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Text(
                  'Positive correlation between Stunting and Underweight enabled shared feature transfer. Weak link to Wasting (-0.12) was gated to preserve accuracy.',
                  style: TextStyle(fontSize: 11),
                ),
              ],
            ),
          ),
          sectionTitle('Why This Score'),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderGrey),
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: bgGrey,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        tab(
                          'SHAP',
                          showShap,
                          () => setState(() => showShap = true),
                        ),
                        tab(
                          'LIME',
                          !showShap,
                          () => setState(() => showShap = false),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                factor('Unimproved water source', '+0.34', 0.8, red),
                factor("Mother's education: None", '+0.26', 0.6, red),
                factor('Birth order: 4th child', '+0.15', 0.4, brown),
                factor('Dietary diversity met', '-0.18', 0.5, green),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Key drivers: unimproved water source and maternal education. Recommend boiling drinking water and consulting a doctor if symptoms persist.',
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('New Screening'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: navy,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Saved to SQLite')),
                  );
                },
                child: const Text('Save to SQLite'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
