
import 'package:careerhub/screens/admin_application_screen.dart';
import 'package:careerhub/screens/login.dart';
import 'package:careerhub/screens/manage_job_screen.dart';
import 'package:careerhub/screens/my_application_screen.dart';
import 'package:careerhub/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';
import 'add_job_screen.dart';
import 'view_user_screen.dart';
//import '../services/auth_services.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final supabase = Supabase.instance.client;
  Future<int>getJobsCount() async{
    final response = await supabase.from('jobs').select('id');
    return response.length;
  }
  Future<int>getUsersCount() async{
    final response = await supabase.from('users').select('id');
    return response.length;
  }
  final authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Admin Dashboard",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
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
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.admin_panel_settings,
                      color: AppColors.primary,
                      size: 35,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Welcome Admin 👋",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    "Manage your Job Portal",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 25),
            Row(
              children: [

                Expanded(
                  child: FutureBuilder<int>(
                    future: getJobsCount(),
                    builder: (context, snapshot) {
                      return statsCard(
                        icon: Icons.work,
                        title: "Jobs",
                        value: "${snapshot.data ?? 0}",
                        color: AppColors.primary,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ManageJobsScreen(),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(width: 15),
                Expanded(
                  child: FutureBuilder<int>(
                    future: getJobsCount(),
                    builder: (context, snapshot) {
                      return statsCard(
                        icon: Icons.people,
                        title: "Users",
                        value: "${snapshot.data ?? 0}",
                        color: AppColors.primary,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ViewUsersScreen(),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),



              ],
            ),


            const SizedBox(height: 30),

            _dashboardCard(
              context,
              icon: Icons.add_circle,
              title: "Add Job",
              subtitle: "Post a new job",
              color: AppColors.primary,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddJobScreen(),
                  ),
                );
              },
            ),

            _dashboardCard(
              context,
              icon: Icons.work_outline,
              title: "Manage Jobs",
              subtitle: "Edit or delete jobs",
              color: AppColors.secondary,
              onTap: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ManageJobsScreen(),
                    ),
                  );

              },
            ),

            _dashboardCard(
              context,
              icon: Icons.people,
              title: "View Users",
              subtitle: "Registered users",
              color: Colors.teal,
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>ViewUsersScreen()));
              },
            ),

            _dashboardCard(
              context,
              icon: Icons.description,
              title: "Applications",
              subtitle: "View job applications",
              color: Colors.orange,
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context)=>AdminApplicationsScreen()));
              },
            ),

            _dashboardCard(
              context,
              icon: Icons.logout,
              title: "Logout",
              subtitle: "Sign out from account",
              color: Colors.red,
              onTap: () async{
                await AuthService().logout();
                if(!context.mounted)return;
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>LoginScreen()), (context)=>false);

              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required Color color,
        required VoidCallback onTap,
      }) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 18),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(18),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: color,
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
  Widget statsCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 170,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color,
              color.withOpacity(0.75),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}