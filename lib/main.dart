import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(MaterialApp(
    home: DigitalPetApp(),
  ));
}

class DigitalPetApp extends StatefulWidget {
  @override
  _DigitalPetAppState createState() => _DigitalPetAppState();
}

class _DigitalPetAppState extends State<DigitalPetApp> {
  String petName = "Your Pet";
  int happinessLevel = 50;
  int hungerLevel = 50;
  int energyLevel = 50;
  TextEditingController textController = TextEditingController();
  Timer? hungerTimer;
  Timer? winTimer;
  int winTimerStart = 20;
  int energybar = 50;
  
  void _givePetNap() {
    setState(() {
      energyLevel += 20;
      if (energyLevel > 100){
        energyLevel = 100;
      }
      hungerLevel += 5;
      _updateHunger();
    });
  }

  void _playWithPet() {
    setState(() {
      energyLevel -= 10;
      happinessLevel += 10;
      _capHappiness();
      _startCountDown();
      _updateHunger();
      
    });
  }

  void _feedPet() {
    setState(() {
      hungerLevel -= 10;
      energyLevel -= 10;
      _updateHappiness();
      
    });
  }

  void _updateHappiness() {
    if (hungerLevel < 30) {
      happinessLevel -= 20;
    } else {
      happinessLevel += 10;
      _capHappiness();
      _startCountDown();
    }
  }

  void _updateHunger() {
    setState(() {
      hungerLevel += 5;
      if (hungerLevel > 100) {
        hungerLevel = 100;
        happinessLevel -= 20;
        energyLevel -= 20;
        _lose();
        _startCountDown();
      }
    });
  }

  void _updatePetName() {
    setState(() {
      petName = textController.text;
    });
  }

  void _capHappiness() {
    setState(() {
      if (happinessLevel > 100) {
        happinessLevel = 100;
      }
    });
  }

  Color _moodColor(int happinessLevel) {
    if(happinessLevel > 70){
      return Colors.green;
    } else if (happinessLevel >= 30) {
      return Colors.yellow;
    } else {
      return Colors.red;
    }
  }

  String _moodText(int happinessLevel) {
    if(happinessLevel > 70){
      return 'Mood: Happy\u{1F600}';
    } else if (happinessLevel >= 30) {
      return 'Mood: Neutral\u{1F610}';
    } else {
      return 'Mood: Unhappy\u{2639}';
    }
  } 

void _lose() {
      if (hungerLevel >= 100){
        if (happinessLevel <= 10 || energyLevel <= 10){
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Uh Oh!'),
              content: Text('Your pet doesn\'t feel so good'),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Done'),
                ),
              ],
            ),
          );
        } return;
      } return;
    }

  void _startCountDown() {
    winTimer?.cancel();
    winTimerStart = 20;

    winTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (happinessLevel < 80) {
        return;
      }
      if (winTimerStart > 0) {
        setState(() {
          winTimerStart--;
        });
      } else {
        winTimer?.cancel();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('Congratulations!'),
                content: Text('Your pet is very Happy!'),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('Done'),
                  ),
                ],
              ),
            );
          }
        });
      }
    });

  
  }

  @override
  void dispose() {
    winTimer?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  
    hungerTimer = Timer.periodic(Duration(seconds: 30), (timer) {
      setState(() {
        hungerLevel = hungerLevel + 10;
      });
    }); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Digital Pet'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 300,
              child: TextField(
                controller: textController,
                decoration: InputDecoration(
                  labelText: 'Name your pet!',
                  border: OutlineInputBorder(),
                  
                ),
              ),                            
            ),
            ElevatedButton(
              onPressed: _updatePetName,               
              child: Text('Confirm'),
            ),
            ColorFiltered(
              colorFilter: ColorFilter.mode(
                _moodColor(happinessLevel),
                BlendMode.modulate,
              ),
              child: Image.asset(
                'assets/images/dog1.png',
                width: 200,
                height: 200,
              ),
            ),
            
            Text(
              'Name: $petName',
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(height:10.0),
            Text(
              _moodText(happinessLevel),
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(height: 10.0),
            Text(
              'Happiness Level: $happinessLevel',
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(height: 10.0),
            Text(
              'Hunger Level: $hungerLevel',
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(height: 10.0),
            Text(
              'Energy Level: $energyLevel',
              style: TextStyle(fontSize: 20.0),
            ),
            SizedBox(height: 15.0),
            ElevatedButton(
              onPressed: _playWithPet,
              child: Text('Play with Your Pet'),
            ),
            SizedBox(height: 10.0),
            ElevatedButton(
              onPressed: _feedPet,
              child: Text('Feed Your Pet'),
            ),
            SizedBox(height: 10.0),
            ElevatedButton(
              onPressed: _givePetNap,
              child: Text('Take a Nap'),
            ),
            SizedBox(height: 10),
            Container(
              width: 250,
              child: LinearProgressIndicator(
                value: energyLevel / 100,
                minHeight: 20,
                backgroundColor: Colors.grey[300], 
              )
            )
          ],
        ),
      ),
    );
  }
}

