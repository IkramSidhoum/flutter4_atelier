import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;
  double degre = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Atelier 4 - StatefulWidget",
                style: TextStyle(
                  fontSize: 28, 
                  color: Colors.blue, 
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "La valeur du compteur est : $compteur",
                style: TextStyle(
                  fontSize: 24, 
                  color: Colors.orange, 
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur--;
                      });
                    },
                    icon: Icon(Icons.remove, size: 40.5,),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur = 0;
                      });
                    },
                    icon: Icon(Icons.refresh, size: 40.5,),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        compteur++;
                      });
                    },
                    icon: Icon(Icons.add , size: 40.5,),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "Merci de choisir le degré de rotation",
                style: TextStyle(
                  fontSize: 24, 
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Slider(
                value: degre,
                min: 0,
                max: 360,
                onChanged: (value) {
                  setState(() {
                    degre = value;
                  });
                },
              ),
              Text(
                "Le degré choisi est ${degre.toStringAsFixed(0)}",
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
