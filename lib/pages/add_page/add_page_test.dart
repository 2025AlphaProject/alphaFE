import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:expand/expand.dart';
import 'package:flutter/material.dart';

class AddPageTest extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    bool positive = false;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: [
                Text('새 여행 만들기'),
                Row(
                  children: [
                    AnimatedToggleSwitch<bool>.dual(
                      current: positive,
                      first: false,
                      second: true,
                    ),
                    Text('AI 추천 사용'),

                  ],
                )
              ],
            ),
            Column(
              children: [
                ExpandableProvider(
                    child: Column(
                      children: [
                        ExpandableTile(
                            title: Row(
                              children: [
                                Text('위치 · 카테고리'),
                                Icon(Icons.map_outlined)
                              ],
                            ),
                          detailsBuilder: (context)
                          => Container(
                            height: 200,
                          )
                          ),
                        ExpandableTile(
                            title: Row(
                              children: [
                                Text('위치 · 카테고리'),
                                Icon(Icons.map_outlined)
                              ],
                            ),
                            detailsBuilder: (context)
                            => Container(
                              height: 200,
                            )
                        ),
                        ExpandableTile(
                            title: Row(
                              children: [
                                Text('위치 · 카테고리'),
                                Icon(Icons.map_outlined)
                              ],
                            ),
                            detailsBuilder: (context)
                            => Container(
                              height: 200,
                            )
                        ),
                      ],
                    ),
                )
              ],
            ),

          ],
        ),
      ),
    );
  }
}