import 'package:flutter/material.dart';

import 'water_model.dart';
import 'water_service.dart';

class WaterWidget extends StatefulWidget {
  const WaterWidget({super.key});

  @override
  State<WaterWidget> createState() => _WaterWidgetState();
}

class _WaterWidgetState extends State<WaterWidget> {
  late Future<WaterTodayModel> future;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() {
    future = WaterService().fetchToday();
  }

  Future<void> refresh() async {
    setState(() {
      load();
    });
  }

  Future<void> add(int amount) async {
    await WaterService().addWater(amount);

    setState(() {
      load();
    });
  }

  Future<void> undo() async {
    await WaterService().undoLast();

    setState(() {
      load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<WaterTodayModel>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(snapshot.error.toString()),
            ),
          );
        }

        final water = snapshot.data!;

        return Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Row(
                  children: [
                    Icon(
                      Icons.water_drop,
                      color: Colors.blue,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Today's Water",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                LinearProgressIndicator(
                  value: water.percentage / 100,
                  minHeight: 12,
                  borderRadius: BorderRadius.circular(20),
                ),

                const SizedBox(height: 12),

                Text(
                  "${water.total} ml / ${water.goal} ml",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "${water.remaining} ml remaining",
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [

                    ElevatedButton(
                      onPressed: () => add(250),
                      child: const Text("+250 ml"),
                    ),

                    ElevatedButton(
                      onPressed: () => add(500),
                      child: const Text("+500 ml"),
                    ),

                    ElevatedButton(
                      onPressed: () => add(1000),
                      child: const Text("+1000 ml"),
                    ),

                    OutlinedButton.icon(
                      onPressed: undo,
                      icon: const Icon(Icons.undo),
                      label: const Text("Undo"),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                const Text(
                  "Today's History",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 10),

                if (water.history.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: Text("No water intake today"),
                    ),
                  )
                else
                  ...water.history.map(
                    (e) => ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.water_drop),
                      ),
                      title: Text("${e.amount} ml"),
                      subtitle: Text(e.intakeTime),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}