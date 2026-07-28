import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/home_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Center(
        child: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state is HomeCounterChanged) {
              if (state.count == 10) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Reach 10  🎉')));
              } else if (state.count < 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('counter is nagative ')),
                );
              }
            }
          },
          builder: (context, state) {
            final count = state is HomeCounterChanged ? state.count : 0;
            return Text('$count', style: const TextStyle(fontSize: 50));
          },
        ),
      ),
      floatingActionButton: Builder(
        builder: (context) => Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              heroTag: 'decrement',
              onPressed: () => context.read<HomeCubit>().decrement(),
              child: const Icon(Icons.remove),
            ),
            const SizedBox(width: 10),
            FloatingActionButton(
              heroTag: 'increment',
              onPressed: () => context.read<HomeCubit>().increment(),
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
