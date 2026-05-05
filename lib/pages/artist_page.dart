import 'package:flutter/material.dart';
import 'package:french_gallery/pages/exhibit_page.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class ArtistPage extends StatefulWidget {
  const ArtistPage({super.key});

  @override
  State<ArtistPage> createState() => _ArtistPageState();
}

class _ArtistPageState extends State<ArtistPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/module_c_am/media-files/images/background.jpg",
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Exlore the art of", style: TextStyle(fontSize: 32)),
                      Text(
                        "Renaissance",
                        style: TextStyle(
                          fontSize: 48,
                          color: Color(0xffd29f1c),
                        ),
                      ),
                      SearchBar(
                        hintText: "Type to search...",
                        leading: Icon(Icons.search),
                        backgroundColor: WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
                        elevation: WidgetStatePropertyAll(0),
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            side: BorderSide(width: 1, color: Colors.grey),
                            borderRadius: BorderRadiusGeometry.circular(0),
                          ),
                        ),
                        trailing: [Icon(Icons.fullscreen)],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: DefaultTabController(
                    length: 2,
                    child: Column(
                      children: [
                        TabBar(
                          labelColor: Color(0xffd29f1c),
                          unselectedLabelColor: Colors.grey,
                          indicatorColor: Color(0xffd29f1c),
                          labelStyle: TextStyle(fontSize: 24),
                          dividerColor: Colors.black,
                          tabs: [
                            Tab(text: "Artists"),
                            Tab(text: "Artworks"),
                          ],
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              SingleChildScrollView(
                                child: Column(
                                  spacing: 24,
                                  children: [
                                    InkWell(
                                      onTap: () => Get.to(() => ExhibitPage()),
                                      child: Column(
                                        spacing: 12,
                                        children: [
                                          Row(
                                            spacing: 12,
                                            children: [
                                              CircleAvatar(
                                                radius: 32,
                                                foregroundImage: AssetImage(
                                                  "assets/module_c_am/media-files/images/leonardo_da_vinci/leonardo_da_vinci.jpeg",
                                                ),
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Leonardo da Vinci",
                                                    style: TextStyle(
                                                      fontSize: 24,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  Text(
                                                    "1452 - 1519",
                                                    style: TextStyle(
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 200,
                                            width: double.maxFinite,
                                            child: SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Row(
                                                spacing: 12,
                                                children: [
                                                  SizedBox(
                                                    width: 140,
                                                    height: 200,
                                                    child: ClipRRect(
                                                      clipBehavior:
                                                          Clip.hardEdge,
                                                      borderRadius:
                                                          BorderRadiusGeometry.all(
                                                            Radius.circular(64),
                                                          ),
                                                      child: Image.asset(
                                                        "assets/module_c_am/media-files/images/leonardo_da_vinci/mona_lisa.jpg",
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 140,
                                                    height: 200,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadiusGeometry.only(
                                                            bottomLeft:
                                                                Radius.circular(
                                                                  64,
                                                                ),
                                                            bottomRight:
                                                                Radius.circular(
                                                                  64,
                                                                ),
                                                          ),
                                                      child: Image.asset(
                                                        "assets/module_c_am/media-files/images/leonardo_da_vinci/lady_ermine.jpg",
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 140,
                                                    height: 200,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadiusGeometry.only(
                                                            topLeft:
                                                                Radius.circular(
                                                                  64,
                                                                ),
                                                            topRight:
                                                                Radius.circular(
                                                                  64,
                                                                ),
                                                          ),
                                                      child: Image.asset(
                                                        "assets/module_c_am/media-files/images/leonardo_da_vinci/litta_madonna.jpg",
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Column(
                                      spacing: 12,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          spacing: 12,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Michelangelo",
                                                  style: TextStyle(
                                                    fontSize: 24,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                Text(
                                                  "1475 - 1564",
                                                  style: TextStyle(
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            CircleAvatar(
                                              radius: 32,
                                              foregroundImage: AssetImage(
                                                "assets/module_c_am/media-files/images/michelangelo/michelangelo.jpg",
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 200,
                                          width: double.maxFinite,
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              spacing: 12,
                                              children: [
                                                SizedBox(
                                                  width: 140,
                                                  height: 200,
                                                  child: ClipRRect(
                                                    clipBehavior: Clip.hardEdge,
                                                    borderRadius:
                                                        BorderRadiusGeometry.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          bottomRight:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                        ),
                                                    child: Image.asset(
                                                      "assets/module_c_am/media-files/images/michelangelo/david.jpg",
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 140,
                                                  height: 200,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadiusGeometry.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          bottomRight:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          topLeft:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          topRight:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                        ),
                                                    child: Image.asset(
                                                      "assets/module_c_am/media-files/images/michelangelo/torment_of_saint_anthony.jpg",
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 140,
                                                  height: 200,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadiusGeometry.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          topRight:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                        ),
                                                    child: Image.asset(
                                                      "assets/module_c_am/media-files/images/michelangelo/delphic_sibyl.jpg",
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    Column(
                                      spacing: 12,
                                      children: [
                                        Row(
                                          spacing: 12,
                                          children: [
                                            CircleAvatar(
                                              radius: 32,
                                              foregroundImage: AssetImage(
                                                "assets/module_c_am/media-files/images/gustav_klimt/gustav_klimt.jpg",
                                              ),
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Gustav Klimt",
                                                  style: TextStyle(
                                                    fontSize: 24,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                Text(
                                                  "1862 - 1918",
                                                  style: TextStyle(
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 200,
                                          width: double.maxFinite,
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: Row(
                                              spacing: 12,
                                              children: [
                                                SizedBox(
                                                  width: 140,
                                                  height: 200,
                                                  child: ClipRRect(
                                                    clipBehavior: Clip.hardEdge,
                                                    borderRadius:
                                                        BorderRadiusGeometry.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          topRight:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                        ),
                                                    child: Image.asset(
                                                      "assets/module_c_am/media-files/images/gustav_klimt/the_kiss.jpg",
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 140,
                                                  height: 200,
                                                  child: ClipRRect(
                                                    child: Image.asset(
                                                      "assets/module_c_am/media-files/images/gustav_klimt/adele_bloch_bauer.jpg",
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 140,
                                                  height: 200,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadiusGeometry.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          topRight:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          bottomLeft:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                          bottomRight:
                                                              Radius.circular(
                                                                64,
                                                              ),
                                                        ),
                                                    child: Image.asset(
                                                      "assets/module_c_am/media-files/images/gustav_klimt/lady_with_fan.jpg",
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Center(child: Text("people")),
                            ],
                          ),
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
  }
}
