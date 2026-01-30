import 'package:flutter/material.dart';
import 'package:flutter_application_1/paris.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _MyAppState();
}

class _MyAppState extends State<Home> {
  int selectedindex = 0;
  int selected = 1;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: selectedindex,
          onTap: (val) {
            setState(() {
              selectedindex = val;
            });
          },
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black,
          selectedFontSize: 10,
          unselectedFontSize: 10,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 30),
              label: ".",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.access_time, size: 30),
              label: ".",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border_outlined, size: 30),
              label: ".",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_3_outlined, size: 30),
              label: ".",
            ),
          ],
        ),

        body: Container(
          padding: EdgeInsets.only(top: 60, left: 20, right: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Hello, Lamis",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Explore the world",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 125, 139, 146),
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      image: DecorationImage(
                        image: AssetImage("images/profile.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(padding: EdgeInsetsGeometry.directional(top: 30)),
              Container(
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    SizedBox(width: 15),
                    Text("popular places", style: TextStyle(fontSize: 18)),
                    SizedBox(width: 150),
                    Text(
                      "|",
                      style: TextStyle(color: Colors.grey, fontSize: 28),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.settings_outlined, color: Colors.grey, size: 30),
                  ],
                ),
              ),
              Padding(padding: EdgeInsetsGeometry.directional(top: 20)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular places",
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "View all",
                    style: TextStyle(fontSize: 17, color: Colors.grey),
                  ),
                ],
              ),
              Padding(padding: EdgeInsetsGeometry.directional(top: 20)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MaterialButton(
                    minWidth: 0,
                    height: 40,
                    padding: EdgeInsets.all(13),
                    color: (selected == 1
                        ? Colors.black
                        : const Color.fromARGB(255, 248, 248, 248)),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    onPressed: () {
                      setState(() {
                        selected = 1;
                      });
                    },
                    child: Text(
                      "Most Viewed",
                      style: TextStyle(
                        color: selected == 1 ? Colors.white : Colors.grey,
                      ),
                    ),
                  ),
                  MaterialButton(
                    minWidth: 0,
                    height: 40,
                    padding: EdgeInsets.all(13),
                    color: (selected == 2
                        ? Colors.black
                        : const Color.fromARGB(255, 248, 248, 248)),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    onPressed: () {
                      setState(() {
                        selected = 2;
                      });
                    },
                    child: Text(
                      "Nearby",
                      style: TextStyle(
                        color: selected == 2 ? Colors.white : Colors.grey,
                      ),
                    ),
                  ),
                  MaterialButton(
                    minWidth: 0,
                    height: 40,
                    padding: EdgeInsets.all(13),
                    color: (selected == 3
                        ? Colors.black
                        : const Color.fromARGB(255, 248, 248, 248)),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    onPressed: () {
                      setState(() {
                        selected = 3;
                      });
                    },
                    child: Text(
                      "Latest",
                      style: TextStyle(
                        color: selected == 3 ? Colors.white : Colors.grey,
                      ),
                    ),
                  ),
                  MaterialButton(
                    minWidth: 0,
                    height: 40,
                    padding: EdgeInsets.all(13),
                    color: (selected == 4
                        ? Colors.black
                        : const Color.fromARGB(255, 248, 248, 248)),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    onPressed: () {
                      setState(() {
                        selected = 4;
                      });
                    },
                    child: Text(
                      "Top Rated",
                      style: TextStyle(
                        color: selected == 4 ? Colors.white : Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(padding: EdgeInsetsGeometry.directional(top: 20)),
              Container(child: _screen()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _screen() {
    switch (selected) {
      case 1:
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ParisPage()),
                  );
                },
                child: Container(
                  height: 350,
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    image: DecorationImage(
                      image: AssetImage("images/paris.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 15,
                        right: 15,
                        child: Container(
                          height: 40,
                          width: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.favorite_border,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 15,
                        left: 10,
                        child: Container(
                          height: 60,
                          width: 180,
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
                                  SizedBox(width: 10),
                                  Text(
                                    "Eiffel Tower, ",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "Paris",
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        255,
                                        202,
                                        202,
                                        202,
                                      ),
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsetsGeometry.directional(top: 5),
                              ),
                              Row(
                                children: [
                                  SizedBox(width: 8),
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: Colors.grey,
                                    size: 15,
                                  ),
                                  Text(
                                    "Paris,France",
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        255,
                                        202,
                                        202,
                                        202,
                                      ),
                                      fontSize: 10,
                                    ),
                                  ),
                                  SizedBox(width: 50),
                                  Icon(
                                    Icons.star_border,
                                    color: Colors.grey,
                                    size: 15,
                                  ),
                                  Text(
                                    "4.8",
                                    style: TextStyle(
                                      color: const Color.fromARGB(
                                        255,
                                        202,
                                        202,
                                        202,
                                      ),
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
                ),
              ),
              SizedBox(width: 10),

              Container(
                height: 350,
                width: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(
                    image: AssetImage("images/nyc.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 15,
                      right: 15,
                      child: Container(
                        height: 40,
                        width: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 15,
                      left: 10,
                      child: Container(
                        height: 60,
                        width: 180,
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
                                SizedBox(width: 10),
                                Text(
                                  "Times Square, ",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "NYC",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                      255,
                                      202,
                                      202,
                                      202,
                                    ),
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsetsGeometry.directional(top: 5),
                            ),
                            Row(
                              children: [
                                SizedBox(width: 8),
                                Icon(
                                  Icons.location_on_outlined,
                                  color: Colors.grey,
                                  size: 15,
                                ),
                                Text(
                                  "NYC,USA",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                      255,
                                      202,
                                      202,
                                      202,
                                    ),
                                    fontSize: 10,
                                  ),
                                ),
                                SizedBox(width: 65),
                                Icon(
                                  Icons.star_border,
                                  color: Colors.grey,
                                  size: 15,
                                ),
                                Text(
                                  "3.7",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                      255,
                                      202,
                                      202,
                                      202,
                                    ),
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
              ),
              SizedBox(width: 10),

              Container(
                height: 350,
                width: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  image: DecorationImage(
                    image: AssetImage("images/london.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 15,
                      right: 15,
                      child: Container(
                        height: 40,
                        width: 40,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 15,
                      left: 10,
                      child: Container(
                        height: 60,
                        width: 180,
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
                                SizedBox(width: 10),
                                Text(
                                  "Big Ben, ",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "London",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                      255,
                                      202,
                                      202,
                                      202,
                                    ),
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsetsGeometry.directional(top: 5),
                            ),
                            Row(
                              children: [
                                SizedBox(width: 8),
                                Icon(
                                  Icons.location_on_outlined,
                                  color: Colors.grey,
                                  size: 15,
                                ),
                                Text(
                                  "London,UK",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                      255,
                                      202,
                                      202,
                                      202,
                                    ),
                                    fontSize: 10,
                                  ),
                                ),
                                SizedBox(width: 55),
                                Icon(
                                  Icons.star_border,
                                  color: Colors.grey,
                                  size: 15,
                                ),
                                Text(
                                  "4.2",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                      255,
                                      202,
                                      202,
                                      202,
                                    ),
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
              ),
            ],
          ),
        );
      case 2:
        return Container(width: 400, height: 350);
      case 3:
        return Container(width: 400, height: 350);
      case 4:
        return Container(width: 400, height: 350);
      default:
        return const Text("");
    }
  }
}
