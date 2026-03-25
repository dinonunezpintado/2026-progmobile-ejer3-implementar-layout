import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SuccessScreen(),
    );
  }
}

class SuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255), 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // centra vertical
          children: [

            // ICONO
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color.fromARGB(255, 31, 30, 30), width: 20),
              ),
              child: Icon(
                Icons.check,
                color: Colors.green,
                size: 200,
              ),
            ),

            SizedBox(height: 30),

            // TITULO
            Text(
              "Success!",
              style: TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 10),

            // DESCRIPCION
            Text(
              "Your action was completed\nsuccessfully.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: 40),

            // BOTON
            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  print("Continuar presionado");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Continue",
                  style: TextStyle(fontSize: 27, color: const Color.fromARGB(221, 255, 255, 255),),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}