import 'package:flutter/material.dart';
import 'package:french_gallery/pages/artist_page.dart';
import 'package:french_gallery/pages/ticketing_page.dart';
import 'package:get/get.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  @override
  Widget build(BuildContext context) {
    var textStyle = TextStyle(color: Colors.white, fontSize: 20);
    return Scaffold(
      backgroundColor: Color(0xff1c1c1c),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 24,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Explore",
                style: TextStyle(fontSize: 48, color: Color(0xffc2ac8d)),
              ),
              Divider(color: Color(0xffc2ac8d)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Upcoming Event",
                    style: TextStyle(fontSize: 32, color: Color(0xffffffff)),
                  ),
                  InkWell(
                    onTap: () => Get.to(() => TicketingPage()),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 12,
                      children: [
                        Text(
                          "Tickets",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                        Icon(Icons.arrow_forward_ios, color: Colors.white),
                      ],
                    ),
                  ),
                ],
              ),
              Expanded(
                child: SizedBox(
                  width: double.maxFinite,
                  child: Card(
                    color: Color(0xff333333),
                    clipBehavior: Clip.hardEdge,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(16),
                    ),
                    child: Column(
                      children: [
                        Image.asset(
                          "assets/module_c_am/media-files/images/renaissance.jpg",
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              SizedBox(
                                width: 100,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  spacing: 4,
                                  children: [
                                    Text(
                                      "10",
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "OCT",
                                      style: TextStyle(
                                        fontSize: 24,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      "Renaissance Exhibition",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Text("9:00 AM", style: textStyle),
                                        Icon(
                                          Icons.arrow_right_alt,
                                          color: Colors.white,
                                        ),
                                        Text("9:00 PM", style: textStyle),
                                      ],
                                    ),
                                    Flexible(
                                      child: Text(
                                        "Indulge in the rich tapestry of Renaisance art",
                                        style: TextStyle(
                                          color: Color(0xffd29f1c),
                                          fontSize: 20,
                                          decoration: TextDecoration.underline,
                                          decorationColor: Color(0xffd29f1c),
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "+33 (0)1 23 45 67 89",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        decoration: TextDecoration.underline,
                                        decorationColor: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () => Get.to(() => ArtistPage()),
                          child: Container(
                            height: 60,
                            color: Color(0xffd29f1c),
                            child: Center(
                              child: Text(
                                "Visit Gallery",
                                style: TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
