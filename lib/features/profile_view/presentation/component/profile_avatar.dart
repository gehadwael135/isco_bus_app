import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isco_bus/features/profile_view/presentation/controller/cubit/profile_cubit.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.radius});
  final double radius;

  @override
  Widget build(BuildContext context) {
    final photo = context.watch<ProfileCubit>().state.data['photo'];
    return CircleAvatar(
      radius: radius,
      backgroundImage: photo == null
          ? const AssetImage('assets/images/profile_placeholder.png')
          : MemoryImage(base64Decode(photo)) as ImageProvider,
    );
  }
}
