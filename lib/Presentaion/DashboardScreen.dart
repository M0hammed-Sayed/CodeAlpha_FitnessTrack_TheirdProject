import 'package:flutter/material.dart';
import '../Model/activity_model.dart';
import '../database/fitness_db.dart';
import 'AddActivity.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Activity> activities = [];
  int totalSteps = 0;
  int totalCalories = 0;
  int totalDuration = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await FitnessDB.instance.getAll();
    int steps = 0;
    int calories = 0;
    int duration = 0;

    for (var activity in data) {
      steps += activity.steps;
      calories += activity.calories;
      duration += activity.duration;
    }

    setState(() {
      activities = data;
      totalSteps = steps;
      totalCalories = calories;
      totalDuration = duration;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Fitness Tracker"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddActivityScreen()),
          );
          loadData();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _summaryCard("Steps", totalSteps.toString(), Colors.orange),
            _summaryCard("Calories", totalCalories.toString(), Colors.red),
            _summaryCard("Workout Minutes", totalDuration.toString(), Colors.blue),
            const SizedBox(height: 20),
            const Text(
              "History",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: activities.length,
                itemBuilder: (context, index) {
                  final item = activities[index];
                  return Card(
                    color: Colors.white,
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      title: Text(item.type,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(
                          "Duration: ${item.duration} min | Calories: ${item.calories}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await FitnessDB.instance.delete(item.id!);
                          loadData();
                        },
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _summaryCard(String title, String value, Color color) {
    return Card(
      color: color.withOpacity(0.2),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        title: Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        trailing: Text(value,
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: color)),
      ),
    );
  }
}