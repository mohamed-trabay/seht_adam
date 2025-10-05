import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unique_supplement/features/drawer/presentation/manger/user_cubit/user_cubit.dart';
import 'package:unique_supplement/features/drawer/presentation/views/widgets/profiel_view_body.dart';

class ProfielView extends StatelessWidget {
  const ProfielView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserCubit()..loadUser(),
      child: const Scaffold(body: SafeArea(child: ProfielViewBody())),
    );
  }
}
