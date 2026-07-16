import 'package:careerhub/screens/apply_job_screen.dart';
import 'package:careerhub/services/application_services.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';
class JobDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> job;
  final ApplicationService applicationService = ApplicationService();
  final supabase = Supabase.instance.client;

   JobDetailsScreen({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Job Details",
        style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,

      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [

                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.work,
                      size: 35,
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    job['title'] ?? "",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    job['company'] ?? "",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            detailCard(Icons.location_on, "Location",
                job['location'] ?? ""),

            detailCard(
                Icons.currency_rupee, "Salary",
                job['salary'] ?? ""),

            detailCard(Icons.work_outline, "Job Type",
                job['job_type'] ?? ""),

            detailCard(Icons.school, "Experience",
                job['experience'] ?? ""),

            detailCard(Icons.code, "Skills",
                job['skills'] ?? ""),

            detailCard(Icons.description, "Description",
                job['description'] ?? ""),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () async {
                  Navigator.push(context,
                      MaterialPageRoute(builder:
                      (context)=>ApplyJobScreen(job: job)));
                },
                child: const Text(
                  "Apply Now",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )

          ],
        ),
      ),
    );
  }

  Widget detailCard(
      IconData icon,
      String title,
      String value,
      ) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primary,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(value),
      ),
    );
  }
}