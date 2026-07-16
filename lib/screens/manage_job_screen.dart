import 'package:flutter/material.dart';
import '../services/job_services.dart';
import '../theme/app_colors.dart';
import 'add_job_screen.dart';

class ManageJobsScreen extends StatefulWidget {
  const ManageJobsScreen({super.key});

  @override
  State<ManageJobsScreen> createState() => _ManageJobsScreenState();
}

class _ManageJobsScreenState extends State<ManageJobsScreen> {
  final JobService jobService = JobService();

  late Future<List<Map<String, dynamic>>> jobs;

  @override
  void initState() {
    super.initState();
    loadJobs();
  }

  void loadJobs() {
    jobs = jobService.getJobs();
  }

  Future<void> deleteJob(String id) async {
    await jobService.deleteJob(id);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Job Deleted Successfully"),
        backgroundColor: Colors.green,
      ),
    );

    setState(() {
      loadJobs();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Manage Jobs"),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: jobs,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                "No Jobs Found",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final data = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: data.length,
            itemBuilder: (context, index) {

              final job = data[index];

              return Card(
                elevation: 5,
                margin: const EdgeInsets.only(bottom: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        job['title'],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        job['company'],
                        style: const TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 5),

                      Row(
                        children: [
                          const Icon(Icons.location_on,
                              color: Colors.red, size: 18),
                          const SizedBox(width: 5),
                          Text(job['location']),
                        ],
                      ),

                      const SizedBox(height: 5),

                      Row(
                        children: [
                          const Icon(Icons.currency_rupee,
                              color: Colors.green, size: 18),
                          const SizedBox(width: 5),
                          Text(job['salary']),
                        ],
                      ),

                      const Divider(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [

                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                            ),
                            onPressed: () {

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                  const AddJobScreen(),
                                ),
                              );

                            },
                            icon: const Icon(Icons.edit,color: Colors.white),
                            label: const Text(
                              "Edit",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),

                          const SizedBox(width: 10),

                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            onPressed: () {

                              deleteJob(job['id']);

                            },
                            icon: const Icon(Icons.delete,color: Colors.white),
                            label: const Text(
                              "Delete",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),

                        ],
                      )

                    ],
                  ),
                ),
              );

            },
          );
        },
      ),
    );
  }
}