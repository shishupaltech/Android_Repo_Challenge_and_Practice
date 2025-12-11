import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'home/home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool loading = false;

  Future<void> _login() async{
    setState(() {
      loading = true;
    });
    try {
      await AuthServices.singIn(
          _emailController.text,
          _passwordController.text
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen()
        )
      );
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login Failed ${e.toString()}'))
      );
    } finally{
      setState(()=> loading = false);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text('Login'),
      ) ,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                hintText: 'Email'
              ),
            ),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                hintText: 'Password'
              ),
            ),
            const SizedBox(height: 20,),
            ElevatedButton(onPressed: loading? null : _login,child: loading? null : const Text('Login')),
            const SizedBox(height: 20,),
            TextButton(onPressed: (){
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                  builder: (context) => const SignupScreen()
              )
              );

            }, child: const Text("Don't have an account? Sign Up"))
          ],
        )
      ),
    );
  }
}
