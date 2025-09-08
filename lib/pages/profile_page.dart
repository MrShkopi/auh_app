import 'package:flutter/material.dart';
import '../auth/auth_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  final _authService = AuthService();

  //log out method 
  void signOut() async {
    try {
      await _authService.signOut();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error signing out: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Page' , style: TextStyle( color: Colors.blueGrey),),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){ showDialog(context : context , builder: (BuildContext context ){
            return AlertDialog(
            title: Text('Log out' , style: TextStyle(color: Colors.blueGrey),),
            content: Text('Are you sure you want to log out ?' , style: TextStyle(color: Colors.blueGrey),),
            actions: [
              //cancel button 
              TextButton(onPressed: () {
                Navigator.of(context).pop();
              }, child: Text('Cancel' , style: TextStyle(color: Colors.blueGrey),)),
              //log out button
              TextButton(onPressed: () {
                signOut();
                Navigator.of(context).pop();
              }, child: Text('Log out' , style: TextStyle(color: Colors.red),))
             ]
             );
          });}, icon: Icon(Icons.logout , color: Colors.blueGrey))
          
        ],
        
        leading: Padding(
          padding: const EdgeInsets.all(12),
          child: CircleAvatar(
            radius: 60,
            
            child: Icon(Icons.person , size: 30,),
          ),
        ),
        
      ),
      body: SafeArea(
        child: Center(child: Text(" profile page "),)
      ),
    );
  }
}