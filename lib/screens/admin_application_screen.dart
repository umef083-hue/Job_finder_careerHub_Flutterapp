import 'package:flutter/material.dart';
import '../services/application_services.dart';
import '../theme/app_colors.dart';

class AdminApplicationsScreen extends StatefulWidget {
  const AdminApplicationsScreen({super.key});

  @override
  State<AdminApplicationsScreen> createState() =>
      _AdminApplicationsScreenState();
}


class _AdminApplicationsScreenState
    extends State<AdminApplicationsScreen> {

  final ApplicationService applicationService =
  ApplicationService();

  late Future<List<Map<String, dynamic>>> applications;


  @override
  void initState() {
    super.initState();
    loadApplications();
  }


  void loadApplications() {
    applications =
        applicationService.getAllApplications();
  }


  Future<void> updateStatus(
      String id,
      String status,
      ) async {

    await applicationService.updateApplicationStatus(
      id,
      status,
    );

    setState(() {
      loadApplications();
    });
  }


  Future<void> deleteApplication(String id) async {

    await applicationService.deleteApplication(
      id,
    );

    setState(() {
      loadApplications();
    });
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.background,


      appBar: AppBar(

        title: const Text(
          "Job Applications",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,

        backgroundColor: AppColors.primary,

        foregroundColor: Colors.white,

      ),


      body: FutureBuilder<List<Map<String, dynamic>>>(

        future: applications,


        builder: (context, snapshot) {


          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }


          if (snapshot.hasError) {

            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }



          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {

            return const Center(

              child: Text(
                "No applications received yet.",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

            );
          }



          final data = snapshot.data!;



          return ListView.builder(

            padding: const EdgeInsets.all(16),


            itemCount: data.length,


            itemBuilder: (context,index){


              final application =
              data[index];


              return Card(

                elevation: 5,

                margin:
                const EdgeInsets.only(
                  bottom: 18,
                ),


                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(20),
                ),


                child: Padding(

                  padding:
                  const EdgeInsets.all(16),


                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,


                    children: [


                      Row(

                        children: [

                          CircleAvatar(

                            backgroundColor:
                            AppColors.primary,

                            child:
                            const Icon(
                              Icons.person,
                              color: Colors.white,
                            ),

                          ),


                          const SizedBox(
                            width: 12,
                          ),


                          Expanded(

                            child: Text(

                              application['user_name']
                                  ??
                                  "No Name",

                              style:
                              const TextStyle(

                                fontSize: 18,

                                fontWeight:
                                FontWeight.bold,

                              ),

                            ),

                          ),

                        ],

                      ),



                      const SizedBox(
                        height: 15,
                      ),



                      Text(
                        "📧 Email: ${application['user_email'] ?? 'No Email'}",
                      ),


                      Text(
                        "📱 Phone: ${application['phone'] ?? 'No Phone'}",
                      ),


                      Text(
                        "📍 City: ${application['city'] ?? 'No City'}",
                      ),



                      const Divider(),



                      Text(
                        "💼 Job: ${application['job_title'] ?? 'No Job'}",
                        style:
                        const TextStyle(
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),


                      Text(
                        "🏢 Company: ${application['company'] ?? ''}",
                      ),



                      const SizedBox(
                        height: 10,
                      ),



                      Text(
                        "Cover Letter:",
                        style:
                        const TextStyle(
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),


                      Text(
                        application['cover_letter']
                            ??
                            "No cover letter",
                      ),



                      const SizedBox(
                        height: 15,
                      ),



                      Row(

                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,


                        children: [


                          Chip(

                            label: Text(
                              application['status']
                                  ??
                                  "Pending",
                            ),

                          ),



                          IconButton(

                            icon:
                            const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),


                            onPressed: () {

                              deleteApplication(
                                application['id'],
                              );

                            },

                          ),

                        ],

                      ),



                      const SizedBox(
                        height: 10,
                      ),



                      Row(

                        children: [


                          Expanded(

                            child: ElevatedButton(

                              style:
                              ElevatedButton.styleFrom(
                                backgroundColor:
                                Colors.green,
                              ),


                              onPressed: () {

                                updateStatus(
                                  application['id'],
                                  "Accepted",
                                );

                              },


                              child:
                              const Text(
                                "Accept",
                                style:
                                TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),

                            ),

                          ),



                          const SizedBox(
                            width: 10,
                          ),



                          Expanded(

                            child: ElevatedButton(

                              style:
                              ElevatedButton.styleFrom(
                                backgroundColor:
                                Colors.red,
                              ),


                              onPressed: () {

                                updateStatus(
                                  application['id'],
                                  "Rejected",
                                );

                              },


                              child:
                              const Text(
                                "Reject",
                                style:
                                TextStyle(
                                  color:
                                  Colors.white,
                                ),
                              ),

                            ),

                          ),

                        ],

                      ),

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