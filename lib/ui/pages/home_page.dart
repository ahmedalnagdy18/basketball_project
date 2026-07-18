import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_two/cubit/counter_cubit.dart';
import 'package:project_two/ui/widgets/button_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: Text(
          'Points Counter',
          style: TextStyle(
            color: Colors.orange,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
          child: Column(
            children: [
              SizedBox(
                height: 140,
                width: 140,
                child: Image.asset('images/basket_logo.png'),
              ),
              SizedBox(height: 6),
              BlocBuilder<CounterCubit, CounterState>(
                builder: (context, state) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: teamWidget(
                          title: 'TEAM A',
                          counter: state.counterTeamA.toString(),
                          onPressed1: () {
                            context.read<CounterCubit>().teamA(points: 1);
                          },
                          onPressed2: () {
                            context.read<CounterCubit>().teamA(points: 2);
                          },
                          onPressed3: () {
                            context.read<CounterCubit>().teamA(points: 3);
                          },
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: teamWidget(
                          title: 'TEAM B',
                          counter: state.counterTeamB.toString(),
                          onPressed1: () {
                            context.read<CounterCubit>().teamB(points: 1);
                          },
                          onPressed2: () {
                            context.read<CounterCubit>().teamB(points: 2);
                          },
                          onPressed3: () {
                            context.read<CounterCubit>().teamB(points: 3);
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 8),
              MaterialButton(
                padding: EdgeInsets.all(20),
                height: 56,
                elevation: 0,
                shape: ContinuousRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(50),
                ),
                onPressed: () {
                  context.read<CounterCubit>().reset();
                },
                color: Colors.grey,
                child: Text('Reset'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget teamWidget({
  required String title,
  required String counter,
  required void Function() onPressed1,
  required void Function() onPressed2,
  required void Function() onPressed3,
}) {
  return Column(
    children: [
      Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.black,
          fontSize: 14,
        ),
      ),
      Text(
        counter,
        style: TextStyle(
          fontWeight: FontWeight.w800,
          color: Colors.orange,
          fontSize: 80,
        ),
      ),
      ButtonWidget(
        title: '+1 Point',
        onPressed: onPressed1,
      ),
      ButtonWidget(
        title: '+2 Point',
        onPressed: onPressed2,
      ),
      ButtonWidget(
        title: '+3 Point',
        onPressed: onPressed3,
      ),
    ],
  );
}
