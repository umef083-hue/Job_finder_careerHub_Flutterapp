import 'package:supabase_flutter/supabase_flutter.dart';

class JobService {
  final SupabaseClient supabase = Supabase.instance.client;

  // Add Job
  Future<void> addJob({
    required String title,
    required String company,
    required String location,
    required String salary,
    required String jobType,
    required String experience,
    required String skills,
    required String description,
  }) async {
    await supabase.from('jobs').insert({
      'title': title,
      'company': company,
      'location': location,
      'salary': salary,
      'job_type': jobType,
      'experience': experience,
      'skills': skills,
      'description': description,
    });
  }

  // Get All Jobs
  Future<List<Map<String, dynamic>>> getJobs() async {
    final response = await supabase
        .from('jobs')
        .select()
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  // Delete Job
  Future<void> deleteJob(String id) async {
    await supabase
        .from('jobs')
        .delete()
        .eq('id', id);
  }

  // Update Job
  Future<void> updateJob({
    required String id,
    required String title,
    required String company,
    required String location,
    required String salary,
    required String jobType,
    required String experience,
    required String skills,
    required String description,
  }) async {
    await supabase
        .from('jobs')
        .update({
      'title': title,
      'company': company,
      'location': location,
      'salary': salary,
      'job_type': jobType,
      'experience': experience,
      'skills': skills,
      'description': description,
    })
        .eq('id', id);
  }
}