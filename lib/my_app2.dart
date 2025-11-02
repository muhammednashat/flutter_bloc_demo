import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyState{
  final int value;
  final bool isLoading;

  MyState(this.value , this.isLoading);


  

}




class CounterCubit extends Cubit<MyState> {
  CounterCubit() : super(MyState(0, false));

  void loading() => emit(MyState(0, true));
  void notComleted () => emit(MyState(0, false));
  void completed() => emit(MyState(100, false));
}

class MyWidget2 extends StatelessWidget {
  const MyWidget2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(create: (c) => CounterCubit(), child: CounterPage()),
    );
  }
}

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CounterCubit, MyState, int>(
      selector: (state) {
        print(state);
        return state.value;

          },
      builder: (context, state) {
        return Scaffold(
          floatingActionButton: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                onPressed: () {
                  print("dfdf");
                  context.read<CounterCubit>().loading();
                },
              ),
              SizedBox(height: 14),

                 FloatingActionButton(
                onPressed: () {
                  print("dfdf");
                  context.read<CounterCubit>().notComleted();
                },
              ),
              SizedBox(height: 14),
              FloatingActionButton(
                onPressed: () {
                  print("dfdf 222222222");

                  context.read<CounterCubit>().completed();
                },
              ),
            ],
          ),
          body: Center(child: Text("$state")),
        );
      },
    );
  }
}
