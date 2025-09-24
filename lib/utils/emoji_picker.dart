import 'package:flutter/material.dart';

class EmojiPicker extends StatelessWidget {
  final String emoji,feeling;
  const EmojiPicker({required this.emoji,required this.feeling ,super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(color: Colors.blue[500],
          borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(emoji,
            style: TextStyle(
              fontSize: 20,
            ),
            ),
          )
          ),
          Text(feeling,
          style: TextStyle(
            color: Colors.white,
          ),
          ),
      ],
    ) ;
  }
}