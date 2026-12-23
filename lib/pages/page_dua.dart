import 'package:flutter/material.dart';

class PageDua extends StatelessWidget {
  const PageDua({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 8, top: 4),
          child: Text(
            'Halo Aditya',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: Text(
              'Page 2-I Putu Gde Aditya Stiti Adnyana',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
      ],
    );
  }
}