
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:janitrapas_14/Controller/listteam_controller.dart';

class FeatPage extends StatelessWidget {
  FeatPage({super.key});

  final controller = Get.put(ListTeamController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("English Premier League"),
      ),

      body: Container(
        margin: const EdgeInsets.all(10),

        child: Obx(
          () {
            if (controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return ListView.builder(
              itemCount: controller.listTeam.length,
              itemBuilder: (context, index) {
                final team = controller.listTeam[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),

                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(10),

                      child: Row(
                        children: [
                          Image.network(
                            team.strBadge,
                            width: 60,
                            height: 60,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.sports_soccer,
                                size: 60,
                              );
                            },
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  team.strTeam,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(team.strStadium),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
