import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../services/job_services.dart';
import '../services/auth_services.dart';
import 'profile_screen.dart';
import 'job_details_screen.dart';
import 'my_application_screen.dart';
import 'login.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final JobService jobService = JobService();
  final AuthService authService = AuthService();

  final TextEditingController searchController =
  TextEditingController();

  int currentIndex = 0;

  Future<void> logout() async {

    await authService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

        backgroundColor: AppColors.background,

        appBar: AppBar(

          backgroundColor: AppColors.primary,
          elevation: 0,

          title: Center(
            child: const Text(
              "CareerHub",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 25

              ),
            ),
          ),

          actions: [

            IconButton(

              icon: const Icon(
                Icons.logout,
                color: Colors.white,
              ),

              onPressed: logout,

            ),

          ],

        ),

        body: SingleChildScrollView(

            child: Column(

              children: [

              Container(

              width: double.infinity,

              padding: const EdgeInsets.only(
                top: 25,
                left: 20,
                right: 20,
                bottom: 30,
              ),

              decoration: const BoxDecoration(

                color: AppColors.primary,

                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),

              ),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Center(
                    child: const Text(
                      "Welcome 👋",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 25,
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Find Your Dream Job",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(18),
                    ),

                    child: TextField(

                      controller: searchController,

                      decoration: const InputDecoration(

                        border: InputBorder.none,

                        prefixIcon:
                        Icon(Icons.search),

                        hintText:
                        "Search jobs...",

                        contentPadding:
                        EdgeInsets.symmetric(
                          vertical: 18,
                        ),

                      ),

                    ),

                  ),

                ],

              ),

            ),

            const SizedBox(height: 20),

            Padding(

              padding:
              const EdgeInsets.symmetric(horizontal: 20),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                const Text(
                "Categories",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 42,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    categoryChip("Flutter"),
                    categoryChip("Backend"),
                    categoryChip("UI/UX"),
                    categoryChip("Remote"),
                    categoryChip("Marketing"),

                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Latest Jobs",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),
                  FutureBuilder<List<Map<String, dynamic>>>(
                    future: jobService.getJobs(),
                    builder: (context, snapshot) {

                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(30),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(30),
                            child: Text(
                              "No Jobs Available",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      }

                      final jobs = snapshot.data!;

                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: jobs.length,
                        itemBuilder: (context, index) {

                          final job = jobs[index];

                          return Card(
                            color: Colors.black12,
                            elevation: 5,
                            margin: const EdgeInsets.only(bottom: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),

                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [

                                  Row(
                                    children: [

                                      CircleAvatar(
                                        radius: 28,
                                        backgroundColor: AppColors.primary,
                                        child: const Icon(
                                          Icons.work,
                                          color: Colors.white,
                                        ),
                                      ),

                                      const SizedBox(width: 15),

                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [

                                            Text(
                                              job["title"],
                                              style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight:
                                                FontWeight.bold,
                                              ),
                                            ),

                                            Text(
                                              job["company"],
                                              style: const TextStyle(
                                                color: Colors.grey,
                                              ),
                                            ),

                                          ],
                                        ),
                                      ),

                                      const Icon(
                                        Icons.bookmark_border,
                                        color: AppColors.primary,
                                      ),

                                    ],
                                  ),

                                  const SizedBox(height: 15),

                                  Wrap(
                                    spacing: 10,
                                    runSpacing: 10,
                                    children: [

                                      Chip(
                                        avatar: const Icon(
                                          Icons.location_on,
                                          size: 18,
                                        ),
                                        label: Text(job["location"]),
                                      ),

                                      Chip(
                                        avatar: const Icon(
                                          Icons.currency_rupee,
                                          size: 18,
                                        ),
                                        label: Text(job["salary"]),
                                      ),

                                      Chip(
                                        avatar: const Icon(
                                          Icons.work_outline,
                                          size: 18,
                                        ),
                                        label: Text(job["job_type"]),
                                      ),

                                    ],
                                  ),

                                  const SizedBox(height: 18),

                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                        AppColors.primary,
                                        shape:
                                        RoundedRectangleBorder(
                                          borderRadius:
                                          BorderRadius.circular(14),
                                        ),
                                      ),
                                      onPressed: () {

                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                JobDetailsScreen(
                                                  job: job,
                                                ),
                                          ),
                                        );

                                      },
                                      child: const Text(
                                        "View Details",
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),

                ],
              ),
            ),
              ],
            ),
        ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: AppColors.primary,
        onTap: (index) {

          setState(() {
            currentIndex = index;
          });

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                const MyApplicationsScreen(),
              ),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                const ProfileScreen(),
              ),
            );
          }
        },
        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.description),
            label: "Applications",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),

        ],
      ),
    );
  }

  Widget categoryChip(String title) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
