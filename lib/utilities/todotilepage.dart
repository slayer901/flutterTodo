import 'package:flutter/material.dart';

class Todotile extends StatelessWidget {
  final String title;
  final bool isCompleted;
  Function(bool?)? onChanged;

  Todotile({
    super.key,
    required this.title,
    required this.isCompleted,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Container(
        padding: EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            Checkbox(value: isCompleted, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
