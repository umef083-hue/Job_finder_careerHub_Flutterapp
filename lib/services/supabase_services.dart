import 'package:supabase_flutter/supabase_flutter.dart';


class SupabaseService{


  static final client =
      Supabase.instance.client;



  static Future<void> signup(
      String email,
      String password,
      String name
      ) async{


    final response =
    await client.auth.signUp(

      email: email,

      password: password,

    );



    await client
        .from('users')
        .insert({

      'id':
      response.user!.id,

      'name':name,

      'email':email,

    });


  }



  static Future<void> login(
      String email,
      String password
      ) async{


    await client.auth.signInWithPassword(

      email: email,

      password: password,

    );


  }



}