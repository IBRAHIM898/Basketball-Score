import 'package:basketball/widgets/pointcounter.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int teamAScore = 0;
  int teamBScore = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Basketball Score", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.orange,
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // TEAM A
                Pointcounter(
                  txt: "Team A",
                  counter: teamAScore,
                  onEAddPoint: () {
                    setState(() {
                      teamAScore += 1;
                    });
                  },
                  THREEAddPoint: () {
                    setState(() {
                      teamAScore += 3;
                    });
                  },
                  TWOAddPoint: () {
                    setState(() {
                      teamAScore += 2;
                    });
                  },
                ),

                SizedBox(
                  height: 800,
                  child: const VerticalDivider(
                    color: Colors.grey,
                    thickness: 2,
                    width: 30,
                    indent: 10,
                    endIndent: 20,
                  ),
                ),

                // TEAM B
                Pointcounter(
                  txt: "Team B",
                  counter: teamBScore,
                  onEAddPoint: () {
                    setState(() {
                      teamBScore += 1;
                    });
                  },
                  THREEAddPoint: () {
                    setState(() {
                      teamBScore += 3;
                    });
                  },
                  TWOAddPoint: () {
                    setState(() {
                      teamBScore += 2;
                    });
                  },
                ),
              ],
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  teamAScore = 0;
                  teamBScore = 0;
                });
              },
              child: Text(
                "Reset",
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
