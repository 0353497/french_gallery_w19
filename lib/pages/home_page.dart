import 'package:flutter/material.dart';
import 'package:french_gallery/pages/explore_page.dart';
import 'package:get/get.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _overlayAnimation;
  late Animation<double> _titleAnimation;
  late Animation<double> _dataAnimation;
  late Animation<double> _buttonAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 5000),
      vsync: this,
    );

    _overlayAnimation = Tween<double>(begin: 1, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0, 0.4)),
    );

    _titleAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 0.8)),
    );

    _dataAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.8, 0.9)),
    );

    _buttonAnimation = Tween<double>(begin: 100, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.9, 1.0, curve: Curves.easeOut),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var color = Color(0xffd29f1c);
    var borderSide = BorderSide(color: color, width: 1);
    var title = "Experience Art";
    var data =
        "We are thrilled to invite you to join us for \n an extraordinary event that will immerse \nyou in the world of art.";

    return Scaffold(
      backgroundColor: Color(0xff1c1c1c),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    "assets/module_c_am/media-files/images/logo.png",
                    width: 100,
                  ),
                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadiusGeometry.only(
                            topLeft: Radius.circular(128),
                            topRight: Radius.circular(128),
                          ),
                          border: Border(
                            top: borderSide,
                            left: borderSide,
                            right: borderSide,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.only(
                              topLeft: Radius.circular(128),
                              topRight: Radius.circular(128),
                            ),
                            child: Image.asset(
                              "assets/module_c_am/media-files/images/louvre.jpg",
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 150,
                        child: Container(
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment(0, -1),
                              end: Alignment(0, 1),
                              colors: [Colors.black12, Color(0xff1c1c1c)],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: Get.width * .23,
                        child: AnimatedBuilder(
                          animation: _titleAnimation,
                          builder: (context, child) {
                            final progress = _titleAnimation.value;
                            final charCount = (title.length * progress).toInt();
                            return Text(
                              title.substring(0, charCount),
                              style: TextStyle(fontSize: 32, color: color),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  AnimatedBuilder(
                    animation: _dataAnimation,
                    builder: (context, child) {
                      final progress = _dataAnimation.value;
                      final charCount = (data.length * progress).toInt();
                      return Text(
                        data.substring(0, charCount),
                        style: TextStyle(color: Colors.white, fontSize: 18),
                        textAlign: TextAlign.center,
                      );
                    },
                  ),
                  AnimatedBuilder(
                    animation: _buttonAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, _buttonAnimation.value),
                        child: Opacity(
                          opacity: _buttonAnimation.value == 100 ? 0 : 1,
                          child: SizedBox(
                            width: Get.width * .5,
                            height: 60,
                            child: TextButton(
                              onPressed: () => Get.to(() => ExplorePage()),
                              style: ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(color),
                              ),
                              child: Text(
                                "Explore Now",
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _overlayAnimation,
              builder: (context, child) {
                return Positioned(
                  bottom: 0,
                  child: Container(
                    width: double.maxFinite,
                    height: Get.height * _overlayAnimation.value,
                    color: Color(0xff1c1c1c),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
