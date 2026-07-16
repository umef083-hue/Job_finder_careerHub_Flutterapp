import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';

class ViewUsersScreen extends StatefulWidget {
  const ViewUsersScreen({super.key});

  @override
  State<ViewUsersScreen> createState() => _ViewUsersScreenState();
}

class _ViewUsersScreenState extends State<ViewUsersScreen> {

  final supabase = Supabase.instance.client;

  late Future<List<Map<String, dynamic>>> users;

  @override
  void initState() {
    super.initState();
    users = getUsers();
  }

  Future<List<Map<String, dynamic>>> getUsers() async {

    final response = await supabase
        .from('users')
        .select()
        .order('name');

    return List<Map<String, dynamic>>.from(response);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text("Registered Users"),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: users,
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {

            return const Center(
              child: Text(
                "No Users Found",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final data = snapshot.data!;

          return ListView.builder(

            padding: const EdgeInsets.all(15),

            itemCount: data.length,

            itemBuilder: (context, index) {

              final user = data[index];

              return Card(

                elevation: 4,

                margin:
                const EdgeInsets.only(bottom: 15),

                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(18),
                ),

                child: ListTile(

                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Text(
                      user['name'][0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  title: Text(
                    user['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Text(user['email']),

                ),
              );
            },
          );
        },
      ),
    );
  }
}