import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../pages/login_page.dart';
import '../pages/profile_page.dart';

/*

  so this page  will keep listening to the auth state changes

  what does mean is that if the user is logged in it will go to the home page
  and if the user is not logged in it will go to the login page

  and this is done by using the StreamBuilder widget


 */
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      // this will listen to the auth state changes
      stream: Supabase.instance.client.auth.onAuthStateChange

      // this will builed the widget based on the auth state changes
     , builder:(context , snapshot){
      //loding 
       if (snapshot.connectionState == ConnectionState.waiting){
        return const Scaffold( 
          body: Center(child: CircularProgressIndicator(),),
        );
        
       }


       // get the current session 
           
       final session = snapshot.hasData ? snapshot.data!.session : null;
      
        if (session != null) {
          return ProfilePage ();
        } else {
          return LoginPage();
        }
     });
  }
}