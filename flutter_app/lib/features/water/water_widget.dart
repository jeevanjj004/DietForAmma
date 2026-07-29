import 'package:flutter/material.dart';

import 'water_model.dart';
import 'water_service.dart';

class WaterWidget extends StatefulWidget {
  const WaterWidget({super.key});

  @override
  State<WaterWidget> createState() => _WaterWidgetState();
}

class _WaterWidgetState extends State<WaterWidget> {

  late Future<WaterModel> water;

  @override
  void initState() {
    super.initState();
    water = WaterService().getToday();
  }

  Future<void> refresh() async {
    setState(() {
      water = WaterService().getToday();
    });
  }

  @override
  Widget build(BuildContext context) {

    return FutureBuilder<WaterModel>(
      future: water,
      builder: (context, snapshot) {

        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final data = snapshot.data!;

        double level = data.percentage / 100;

        return Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                const Text(
                  "Water Tracker 💧",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  height: 220,
                  width: 90,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [

                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: Colors.blue,
                            width: 3,
                          ),
                        ),
                      ),

                      AnimatedContainer(
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.easeInOut,
                        height: 220 * level,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(45),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "${data.todayMl} ml / ${data.goalMl} ml",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "${data.percentage}% Completed",
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [

                    ElevatedButton.icon(
                      onPressed: () async {

                        await WaterService().addWater(250);

                        refresh();

                      },
                      icon: const Icon(Icons.add),
                      label: const Text("250 ml"),
                    ),

                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      onPressed: () async {

                        await WaterService().undo();

                        refresh();

                      },
                      icon: const Icon(Icons.undo),
                      label: const Text("Undo"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}