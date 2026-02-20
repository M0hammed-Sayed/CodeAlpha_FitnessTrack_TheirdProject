import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../database/fitness_db.dart';
import '../Model/activity_model.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController durationController = TextEditingController();
  final TextEditingController caloriesController = TextEditingController();
  final TextEditingController stepsController = TextEditingController();

  String selectedType = "Running";

  final List<String> activityTypes = [
    "Running",
    "Walking",
    "Cycling",
    "Gym",
    "Swimming",
  ];

  @override
  void dispose() {
    durationController.dispose();
    caloriesController.dispose();
    stepsController.dispose();
    super.dispose();
  }

  void saveActivity() async {
    if (_formKey.currentState!.validate()) {
      final activity = Activity(
        type: selectedType,
        duration: int.parse(durationController.text),
        calories: int.parse(caloriesController.text),
        steps: int.parse(stepsController.text),
        date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
      );

      await FitnessDB.instance.insert(activity);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Activity Added Successfully!"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    }
  }

  InputDecoration colorfulDecoration(String label, Color color) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.bold),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      filled: true,
      fillColor: color.withOpacity(0.1),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: color, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Full-page gradient background
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Add Activity"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.tealAccent, Colors.lightBlueAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Text(
                    "Add New Activity",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Dropdown
                  DropdownButtonFormField<String>(
                    value: selectedType,
                    decoration: colorfulDecoration(
                      "Exercise Type",
                      Colors.orange,
                    ),
                    dropdownColor: Colors.orange[100],
                    items: activityTypes
                        .map(
                          (type) => DropdownMenuItem(
                            value: type,
                            child: Text(
                              type,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedType = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  // Duration
                  TextFormField(
                    controller: durationController,
                    keyboardType: TextInputType.number,
                    decoration: colorfulDecoration(
                      "Duration (minutes)",
                      Colors.purple,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return "Enter duration";
                      if (int.tryParse(value) == null)
                        return "Enter valid number";
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Calories
                  TextFormField(
                    controller: caloriesController,
                    keyboardType: TextInputType.number,
                    decoration: colorfulDecoration(
                      "Calories Burned",
                      Colors.red,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return "Enter calories";
                      if (int.tryParse(value) == null)
                        return "Enter valid number";
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),

                  // Steps
                  TextFormField(
                    controller: stepsController,
                    keyboardType: TextInputType.number,
                    decoration: colorfulDecoration("Steps", Colors.green),
                    validator: (value) {
                      if (value == null || value.isEmpty) return "Enter steps";
                      if (int.tryParse(value) == null)
                        return "Enter valid number";
                      return null;
                    },
                  ),

                  const SizedBox(height: 30),

                  // Save Button with gradient
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: saveActivity,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 5,
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.teal, Colors.cyan],
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: const Text(
                            "Save Activity",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
