import 'package:flutter/material.dart';
import 'package:french_gallery/services/json_reader.dart';
import 'package:get/route_manager.dart';

class ExhibitPage extends StatefulWidget {
  const ExhibitPage({super.key});

  @override
  State<ExhibitPage> createState() => _ExhibitPageState();
}

class _ExhibitPageState extends State<ExhibitPage> {
  final PageController pageController = PageController(initialPage: 1);
  int get selectedIndex {
    if (!pageController.hasClients) {
      return pageController.initialPage;
    }
    return pageController.page?.toInt() ?? pageController.initialPage;
  }

  String comment = "";
  late List<dynamic> artworks;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    JsonReader.readArtWorks().then((data) {
      artworks = data;
      setState(() {
        isLoading = false;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && artworks.isNotEmpty) {
          setState(() {
            comment = artworks[selectedIndex]["comment"] ?? "";
          });
        }
      });
    });

    pageController.addListener(() {
      if (artworks.isNotEmpty && pageController.hasClients) {
        setState(() {
          comment = artworks[selectedIndex]["comment"] ?? "";
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: Color(0xff1c1c1c),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    double cardWidth = Get.width - 100;

    return Scaffold(
      backgroundColor: Color(0xff1c1c1c),
      body: Column(
        children: [
          Center(
            child: SizedBox(
              width: cardWidth,
              height: Get.height * .65,
              child: AnimatedBuilder(
                animation: pageController,
                builder: (context, child) {
                  final double baseOffset = pageController.hasClients
                      ? pageController.offset
                      : (pageController.initialPage * cardWidth);

                  return PageView(
                    clipBehavior: Clip.none,
                    pageSnapping: true,
                    controller: pageController,
                    physics: BouncingScrollPhysics(),
                    children: [
                      Transform.rotate(
                        angle: (-baseOffset / cardWidth),
                        child: FirstCard(
                          title: artworks.first["title"],
                          bordAt: artworks.first["born_at"],
                          years: artworks.first["years"],
                          image:
                              'assets/module_c_am/media-files/images/leonardo_da_vinci/mona_lisa.jpg',
                        ),
                      ),
                      SecondCard(
                        title: artworks[1]["title"],
                        bordAt: artworks[1]["born_at"],
                        years: artworks[1]["years"],
                        image:
                            'assets/module_c_am/media-files/images/leonardo_da_vinci/lady_ermine.jpg',
                      ),
                      Transform.rotate(
                        angle:
                            ((baseOffset - cardWidth * 2) / -(cardWidth * 2)),
                        child: FirstCard(
                          title: artworks.last["title"],
                          bordAt: artworks.last["born_at"],
                          years: artworks.last["years"],
                          image:
                              'assets/module_c_am/media-files/images/leonardo_da_vinci/litta_madonna.jpg',
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                height: 100,
                child: Image.asset(
                  "assets/module_c_am/media-files/images/quote.png",
                  width: 100,
                  color: Colors.grey.withAlpha(100),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(48.0),
                  child: Text(
                    comment,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FirstCard extends StatelessWidget {
  const FirstCard({
    super.key,
    required this.title,
    required this.bordAt,
    required this.years,
    required this.image,
  });
  final String title;
  final String image;
  final String bordAt;
  final String years;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(64),
        bottomRight: Radius.circular(64),
      ),
      child: Column(
        children: [
          Container(
            height: 100,
            width: double.maxFinite,
            color: Color(0xffd29f1c),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(fontSize: 32)),
                      Text(
                        "$years, $bordAt",
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                  IconButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.black),
                      foregroundColor: WidgetStatePropertyAll(Colors.white),
                    ),
                    onPressed: () {},
                    icon: Icon(Icons.arrow_outward),
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: Image.asset(image, fit: BoxFit.cover)),
        ],
      ),
    );
  }
}

class SecondCard extends StatelessWidget {
  const SecondCard({
    super.key,
    required this.title,
    required this.image,
    required this.bordAt,
    required this.years,
  });
  final String title;
  final String image;
  final String bordAt;
  final String years;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(64),
        topRight: Radius.circular(64),
      ),
      child: Column(
        children: [
          Expanded(child: Image.asset(image, fit: BoxFit.cover)),
          Container(
            height: 100,
            width: double.maxFinite,
            color: Color(0xffd29f1c),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(fontSize: 32)),
                      Text(
                        "$years $bordAt",
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                  IconButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.black),
                      foregroundColor: WidgetStatePropertyAll(Colors.white),
                    ),
                    onPressed: () {},
                    icon: Icon(Icons.arrow_outward),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
