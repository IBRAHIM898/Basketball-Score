import 'package:flutter/material.dart';

class Pointcounter extends StatelessWidget {
  Pointcounter({
    super.key,
    required this.counter,
    required this.onEAddPoint,
    required this.TWOAddPoint,
    required this.THREEAddPoint,
    required this.txt,
  });
  final String txt;
  final int counter;
  final VoidCallback onEAddPoint;
  final VoidCallback TWOAddPoint;
  final VoidCallback THREEAddPoint;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(txt, style: TextStyle(fontSize: 30)),

            Text(counter.toString(), style: TextStyle(fontSize: 150)),
            ElevatedButton(
              onPressed: onEAddPoint,
              child: Text(
                "Add 1 Point",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(150, 70),
                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: TWOAddPoint,
              child: Text(
                "Add 2 Point",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(150, 70),

                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: THREEAddPoint,
              child: Text(
                "Add 3 Point",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(150, 70),

                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
