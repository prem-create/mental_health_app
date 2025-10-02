import 'package:flutter/material.dart';
// ignore: must_be_immutable
class ExericiseSlot extends StatelessWidget {
  IconData icon;
  String exerciseName;
  int noOfExercise;
  Color color;
  ExericiseSlot({
    required this.exerciseName,
    required this.icon,
    required this.noOfExercise,
    required this.color,
    super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20)
        ),
        elevation: 5,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(10)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Icon(icon),
                ),
                ),
                SizedBox(width: 10,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(exerciseName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      ),
                      Text('$noOfExercise Exercise'),
                    ],
                  )
                ],
              ),
              Icon(Icons.more_horiz,)
            ],
          ),
        ),
      ),
    );
  }
}