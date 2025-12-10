import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simpleblocapp/features/counterapp/data/respository/userrespository.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/counterbloc.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/user_bloc.dart';
import 'package:simpleblocapp/features/counterapp/presentation/screens/api_screen.dart';
import 'package:simpleblocapp/features/counterapp/presentation/screens/simplecounterapp.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>Counterbloc() ,
        ),
        BlocProvider(
          create: (context) =>UserBloc(userRepository: Userrespository()) ,
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home:ApiScreen()
      ),
    );
  }
}