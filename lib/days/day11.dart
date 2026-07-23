import 'package:flutter/material.dart';

class EleventhDay extends StatelessWidget {
  const EleventhDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: (){}, 
              style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.green
            ), child: Text("Text Button"),
            ),
            SizedBox(height: 20),
            TextButton.icon(
              onPressed: (){}, 
              label: Text("Hi"),
              icon: Icon(Icons.send),
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white
              ),
            ),
            SizedBox(height: 20),
            OutlinedButton(
              onPressed: (){}, 
              child: Text("Welcome"),
            ),
            SizedBox(height: 20),
            OutlinedButton.icon(
              icon: Icon(Icons.send),
              label: Text("Outline"),
              onPressed: (){}, 
            ),
            SizedBox(height: 20),
            IconButton(
              onPressed: (){}, 
              icon: Icon(Icons.send),
              style: IconButton.styleFrom(
                backgroundColor: Colors.green
              ),
              color: Colors.white,
              ),
            SizedBox(height: 20),
            FloatingActionButton(
                onPressed: (){},
                //icon: Icon(Icons.add
                child: Icon(Icons.send),
            ),
            SizedBox(height: 20),
            MaterialButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              color: Colors.green,
              onPressed: (){},
              child: Text("Material Button", style: TextStyle(color: Colors.white),),
              ),
          ]
        ),
      ),
    );
  }
}