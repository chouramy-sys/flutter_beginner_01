import 'package:flutter/material.dart';


class bannerCardReuseable extends StatelessWidget {
  final String imageUrl;
  const bannerCardReuseable({
    super.key,
    required this.imageUrl,
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
