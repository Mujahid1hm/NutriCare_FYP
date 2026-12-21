import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/common_widgets.dart';
import 'result_screen.dart';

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
