// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/emoji_picker.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.blue[600],
        body: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // hi jared!
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hi, Jared!',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                      ),
                      SizedBox(height: 5,),
                      //date
                      Text('23 jan, 2021',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                      ),
                    ],
                  ),
                  //notification icon
                  Container(
                    decoration: BoxDecoration(color: Colors.blue[500],
                    borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Icon(
                        Icons.notifications,
                        color: Colors.white,
                        ),
                    )
                    ),
                ],
              ),
              SizedBox(height: 20,),
              //search bar
              Container(
                decoration: BoxDecoration(color: Colors.blue[500],
                borderRadius: BorderRadius.circular(20)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Icon(Icons.search,
                      color: Colors.white,),
                      Text('search',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                      ),
                    ],
                  ),
                ),
                
              ),
              SizedBox(height: 20,),
              //how do you feel
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('How do you feel?',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                  Icon(Icons.more_horiz,
                  color: Colors.white,)
                ],
              ),
              SizedBox(height: 20,),
            //Emojis
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                //Badly
                EmojiPicker(emoji: '😔', feeling: 'Badly'),
                //Fine
                EmojiPicker(emoji: '😊', feeling: 'Fine'),
                //Well
                EmojiPicker(emoji: '😁', feeling: 'Well'),
                //Excellent
                EmojiPicker(emoji: '😀', feeling: 'Excellent'),
              ],
            ),
            ],
          ),
        ),
      );
  }
}