import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/application_services.dart';

class ApplicationService {
  final SupabaseClient supabase = Supabase.instance.client;
  Future<void> applyJob({
    required String userId,
    required String userName,
    required String userEmail,
    required String phone,
  required String city,
    required String cover_letter,
    required Map<String, dynamic> job,
  }) async {

    final existing = await supabase
        .from('applications')
        .select()
        .eq('user_id', userId)
        .eq('job_id', job['id']);

    if (existing.isNotEmpty) {
      throw Exception("You have already applied for this job.");
    }

    await supabase.from('applications').insert({
      'user_id': userId,
      'job_id': job['id'],
      'job_title': job['title'],
      'company': job['company'],
      'user_name': userName,
      'user_email': userEmail,
      'phone':phone,
      'city':city,
      'cover_letter':cover_letter,
      'status': 'Pending',
      'applied_at':DateTime.now().toIso8601String()
    });
  }

 

  Future<List<Map<String, dynamic>>> getMyApplications() async {
    final user = supabase.auth.currentUser;

    if (user == null) return [];

    final response = await supabase
        .from('applications')
        .select()
        .eq('user_id', user.id)
        .order('applied_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }
  Future<List<Map<String, dynamic>>> getAllApplications() async {
    final response = await supabase
        .from('applications')
        .select(
        // '''
        // //         *,
        // //         users(name,email),
        // //         // jobs(title,company)'''
    )
        .order('applied_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }
  Future<void> updateApplicationStatus(
      String id,
      String status,
      ) async {

    await supabase
        .from('applications')
        .update({
      'status': status,
    })
        .eq('id', id);

  }



  Future<void> deleteApplication(
      String id,
      ) async {

    await supabase
        .from('applications')
        .delete()
        .eq('id', id);

  }
}