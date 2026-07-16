import 'package:supabase_flutter/supabase_flutter.dart';


class AuthService {


  final SupabaseClient supabase =
      Supabase.instance.client;



  // SIGN UP
  Future<void> signup(
      String name,
      String email,
      String password,
      ) async {


    final response =
    await supabase.auth.signUp(

      email: email,

      password: password,

    );


    final user = response.user;



    if(user != null){


      await supabase
          .from('users')
          .insert({

        'id': user.id,

        'name': name,

        'email': email,
        'role': 'user',

      });


    }


  }




  // LOGIN

  Future<void> login(

      String email,

      String password,

      ) async {


    await supabase.auth.signInWithPassword(

      email: email,

      password: password,

    );


  }




  // LOGOUT

  Future<void> logout() async{


    await supabase.auth.signOut();


  }




  // CURRENT USER

  User? get currentUser {


    return supabase.auth.currentUser;


  }



}