// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_1/utils/emoji_picker.dart';
import 'package:flutter_application_1/utils/exericise_slot.dart';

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
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,//it always show label
          //type: BottomNavigationBarType.shifting, it show label only when it is selected else only icon
          items: [
          BottomNavigationBarItem(icon: Icon(Icons.home),label: '',),
          BottomNavigationBarItem(icon: Icon(Icons.apps_rounded),label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.message_outlined),label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: ''),
          ]
        ),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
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
              ),
              SizedBox(height: 20,),
              //search bar
              Padding(
                padding:  const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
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
              ),
              SizedBox(height: 20,),
              //how do you feel
              Padding(
                padding:  const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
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
              ),
              SizedBox(height: 20,),
              //Emojis
              Padding(
                padding:  const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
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
              ),
              SizedBox(height: 20,),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.vertical(
                    top: Radius.circular(50),
                  ),
                  child: Container(
                    color: Colors.white,
                    child: Center(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(30),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Exercises',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize:18,
                                ),
                              ),
                                Icon(Icons.more_horiz)
                              ],
                            ),
                          ),
                          Expanded(
                            child: ListView(
                              children: [
                              ExericiseSlot(exerciseName: 'Speaking skills', icon: Icons.favorite, noOfExercise: 16, color: Colors.orange.shade300,),
                              ExericiseSlot(exerciseName: 'Reading speed', icon: Icons.person, noOfExercise: 8, color: Colors.blue.shade800,),
                              ExericiseSlot(exerciseName: 'Meditation', icon: Icons.nightlight_outlined, noOfExercise: 11, color: Colors.pink,)
                            ]
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}