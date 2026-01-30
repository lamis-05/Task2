import 'package:flutter/material.dart';

class ParisPage extends StatelessWidget {
  const ParisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 600,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50),
                      bottomRight: Radius.circular(50),
                    ),
                    image: DecorationImage(
                      image: AssetImage("images/paris.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withOpacity(0.4),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 30,
                  left: 15,
                  child: Container(
                    height: 100,
                    width: 360,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      color: Colors.black.withOpacity(0.4),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsetsGeometry.directional(top: 8),
                        ),
                        Row(
                          children: [
                            SizedBox(width: 30),
                            Text(
                              "Eiffel Tower, ",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                              ),
                            ),
                            Text(
                              "Paris",
                              style: TextStyle(
                                color: const Color.fromARGB(255, 202, 202, 202),
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsetsGeometry.directional(top: 5),
                        ),
                        Row(
                          children: [
                            SizedBox(width: 30),
                            Icon(
                              Icons.location_on_outlined,
                              color: Colors.grey,
                              size: 20,
                            ),
                            Text(
                              "Paris,France",
                              style: TextStyle(
                                color: const Color.fromARGB(255, 202, 202, 202),
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(width: 120),
                            Icon(
                              Icons.star_border,
                              color: Colors.grey,
                              size: 20,
                            ),
                            Text(
                              "4.8",
                              style: TextStyle(
                                color: const Color.fromARGB(255, 202, 202, 202),
                                fontSize: 20,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(
                  99,
                  (index) => Text("text ${index + 1}"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
