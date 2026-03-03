// import 'package:advicer/application/pages/advice/bloc/advicer_bloc.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, this.onTap});

  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return InkResponse(
      onTap: onTap,
      child: Material(
        elevation: 20,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          decoration: BoxDecoration(
            color: onTap != null
                ? themeData.colorScheme.secondary
                : themeData.colorScheme.errorContainer,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Text('Get Advice', style: themeData.textTheme.headlineLarge),
          ),
        ),
      ),
    );
  }
}
