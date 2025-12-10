import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/counterbloc.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/events/events.dart';
import 'package:simpleblocapp/features/counterapp/presentation/bloc/states/states.dart';

class SimpleCounterApp extends StatelessWidget{
  const SimpleCounterApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
       body:BlocBuilder<Counterbloc,CounterState>(
         builder: (context, state) {
           return Center(
          child:Column(
            children: [
             Text("${state.count}"),
             SizedBox(height: 20,),
             Row(children: [
              ElevatedButton(onPressed: (){
                context.read<Counterbloc>().add(IncrementEvent());
              }, child: Text("Increment")),
              SizedBox(width: 20,),
              ElevatedButton(onPressed: (){
                context.read<Counterbloc>().add(DecrementEvent());
              }, child: Text("Decrement"))
             ],)
             
            ],
          ),
         );
         }
       )
    );
  }
}