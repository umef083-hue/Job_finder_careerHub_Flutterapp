import 'package:flutter/material.dart';
import '../services/job_services.dart';
import '../theme/app_colors.dart';

class AddJobScreen extends StatefulWidget {
  const AddJobScreen({super.key});

  @override
  State<AddJobScreen> createState() => _AddJobScreenState();
}

class _AddJobScreenState extends State<AddJobScreen> {

  final JobService jobService = JobService();

  final titleController = TextEditingController();
  final companyController = TextEditingController();
  final locationController = TextEditingController();
  final salaryController = TextEditingController();
  final experienceController = TextEditingController();
  final skillsController = TextEditingController();
  final descriptionController = TextEditingController();

  String jobType = "Full Time";

  bool isLoading = false;

  @override
  void dispose() {
    titleController.dispose();
    companyController.dispose();
    locationController.dispose();
    salaryController.dispose();
    experienceController.dispose();
    skillsController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Future<void> addJob() async {

    if(titleController.text.isEmpty ||
        companyController.text.isEmpty ||
        locationController.text.isEmpty ||
        salaryController.text.isEmpty ||
        experienceController.text.isEmpty ||
        skillsController.text.isEmpty ||
        descriptionController.text.isEmpty){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try{

      await jobService.addJob(
        title: titleController.text.trim(),
        company: companyController.text.trim(),
        location: locationController.text.trim(),
        salary: salaryController.text.trim(),
        jobType: jobType,
        experience: experienceController.text.trim(),
        skills: skillsController.text.trim(),
        description: descriptionController.text.trim(),
      );

      if(!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Job Posted Successfully"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);

    }catch(e){

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Colors.red,
        ),
      );

    }

    if(mounted){
      setState(() {
        isLoading = false;
      });
    }

  }
  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: const Text("Add Job", style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.black12,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: 500,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white60,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Center(
                    child: CircleAvatar(
                      radius: 35,
                      backgroundColor: AppColors.primary,
                      child: Icon(
                        Icons.work_outline,
                        size: 35,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Center(
                    child: Text(
                      "Post New Job",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Center(
                    child: Text(
                      "Fill all job details below",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),

                  const SizedBox(height: 25),

                  buildTextField(
                    controller: titleController,
                    label: "Job Title",
                    icon: Icons.work,
                  ),

                  const SizedBox(height: 15),

                  buildTextField(
                    controller: companyController,
                    label: "Company Name",
                    icon: Icons.business,
                  ),

                  const SizedBox(height: 15),

                  buildTextField(
                    controller: locationController,
                    label: "Location",
                    icon: Icons.location_on,
                  ),

                  const SizedBox(height: 15),

                  buildTextField(
                    controller: salaryController,
                    label: "Salary",
                    icon: Icons.currency_rupee,
                  ),

                  const SizedBox(height: 15),

                  DropdownButtonFormField<String>(
                    value: jobType,
                    decoration: InputDecoration(
                      labelText: "Job Type",
                      prefixIcon: const Icon(Icons.work_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: "Full Time",
                          child: Text("Full Time")),
                      DropdownMenuItem(
                          value: "Part Time",
                          child: Text("Part Time")),
                      DropdownMenuItem(
                          value: "Internship",
                          child: Text("Internship")),
                      DropdownMenuItem(
                          value: "Remote",
                          child: Text("Remote")),
                    ],
                    onChanged: (value) {
                      setState(() {
                        jobType = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 15),

                  buildTextField(
                    controller: experienceController,
                    label: "Experience",
                    icon: Icons.school,
                  ),

                  const SizedBox(height: 15),

                  buildTextField(
                    controller: skillsController,
                    label: "Required Skills",
                    icon: Icons.code,
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: descriptionController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      labelText: "Job Description",
                      prefixIcon: const Icon(Icons.description),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : addJob,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                          : const Text(
                        "Post Job",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}