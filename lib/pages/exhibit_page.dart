import 'package:flutter/material.dart';
import 'package:french_gallery/services/json_reader.dart';
import 'package:get/route_manager.dart';

class ExhibitPage extends StatefulWidget {
  const ExhibitPage({super.key});

  @override
  State<ExhibitPage> createState() => _ExhibitPageState();
}

class _ExhibitPageState extends State<ExhibitPage> {
  static const double cardSpacing = 50;
  final PageController pageController = PageController(
    initialPage: 1,
    viewportFraction: .7,
  );
  double currentPage = 1.0;
  int get selectedIndex {
    if (!pageController.hasClients) {
      return pageController.initialPage;
    }
    return pageController.page?.toInt() ?? pageController.initialPage;
  }

  String comment = "";
  String nextComment = "";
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
            nextComment = comment;
          });
        }
      });
    });

    pageController.addListener(() {
      if (pageController.hasClients && artworks.isNotEmpty) {
        setState(() {
          currentPage = pageController.page ?? currentPage;
          final index = selectedIndex;
          final nextIndex = index + 1;

          comment = artworks[index]["comment"] ?? "";
          if (nextIndex < artworks.length) {
            nextComment = artworks[nextIndex]["comment"] ?? "";
          } else {
            nextComment = comment;
          }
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

    double cardWidth = Get.width - cardSpacing;

    return Scaffold(
      backgroundColor: Color(0xff1c1c1c),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: SizedBox(
                width: cardWidth,
                height: Get.height * .65,
                child: AnimatedBuilder(
                  animation: pageController,
                  builder: (context, child) {
                    return PageView.builder(
                      clipBehavior: Clip.none,
                      pageSnapping: true,
                      controller: pageController,
                      physics: BouncingScrollPhysics(),
                      itemCount: artworks.length,
                      itemBuilder: (context, index) {
                        double delta = index - currentPage;
                        double rotation = delta.clamp(-1.5, 1.5);
                        double translateY = 20 * delta.abs();
                        double offsetX = 130 * delta;

                        Widget card;
                        final art = artworks[index];
                        if (index == 0 || index == artworks.length - 1) {
                          card = FirstCard(
                            title: art["title"],
                            bordAt: art["born_at"],
                            years: art["years"],
                            image: index == 0
                                ? 'assets/module_c_am/media-files/images/leonardo_da_vinci/mona_lisa.jpg'
                                : 'assets/module_c_am/media-files/images/leonardo_da_vinci/litta_madonna.jpg',
                          );
                        } else {
                          card = SecondCard(
                            title: art["title"],
                            bordAt: art["born_at"],
                            years: art["years"],
                            image:
                                art["image"] ??
                                'assets/module_c_am/media-files/images/leonardo_da_vinci/lady_ermine.jpg',
                          );
                        }

                        return Align(
                          alignment: Alignment(0, -0.5),
                          child: SizedBox(
                            width: cardWidth,
                            child: Transform.rotate(
                              angle: rotation * 0.1,
                              child: Transform.translate(
                                offset: Offset(offsetX, translateY),
                                child: OverflowBox(
                                  alignment: Alignment.center,
                                  minWidth: cardWidth,
                                  maxWidth: cardWidth,
                                  child: card,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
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
                  child: _ScrollBasedCommentAnimation(
                    currentComment: comment,
                    nextComment: nextComment,
                    scrollProgress: currentPage - selectedIndex.toDouble(),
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
        bottomLeft: Radius.circular(256),
        bottomRight: Radius.circular(256),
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
        topLeft: Radius.circular(256),
        topRight: Radius.circular(256),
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

class _ScrollBasedCommentAnimation extends StatelessWidget {
  final String currentComment;
  final String nextComment;
  final double scrollProgress;

  const _ScrollBasedCommentAnimation({
    required this.currentComment,
    required this.nextComment,
    required this.scrollProgress,
  });

  @override
  Widget build(BuildContext context) {
    // Clamp scroll progress between 0 and 1
    final progress = scrollProgress.clamp(0.0, 1.0);
    final animationCurve = Curves.easeOutCubic.transform(progress);

    return Stack(
      alignment: Alignment.center,
      children: [
        // Current comment fading out and sliding up
        Opacity(
          opacity: 1.0 - animationCurve,
          child: Transform.translate(
            offset: Offset(0, -20 * animationCurve),
            child: Text(
              currentComment,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        // Next comment fading in and sliding up
        Opacity(
          opacity: animationCurve,
          child: Transform.translate(
            offset: Offset(0, 20 * (1.0 - animationCurve)),
            child: Text(
              nextComment,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
