import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class ImageSliderpage extends StatefulWidget {
  const ImageSliderpage({super.key});

  @override
  State<ImageSliderpage> createState() => _ImageSliderpageState();
}

class _ImageSliderpageState extends State<ImageSliderpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:CarouselSlider(
  items: [
    SizedBox.expand(
      child: Image.network(
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvs0_mg94UgehjQqpXgEixmG9jSr-39JpBUXA6zxri5hb0pX53cVSbyeI&s',
        fit: BoxFit.cover,
      ),
    ),
    SizedBox.expand(
      child: Image.network(
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-SMUtKJhUb6F4pPAZCmIl008Sm4Tr0ALzYBipQvTaPpLRg7AiGVXb7bg&s',
        fit: BoxFit.cover,
      ),
    ),
    SizedBox.expand(
      child: Image.network(
        'https://static.vecteezy.com/system/resources/thumbnails/057/068/323/small/single-fresh-red-strawberry-on-table-green-background-food-fruit-sweet-macro-juicy-plant-image-photo.jpg',
        fit: BoxFit.cover,
      ),
    ),
  ],
  options: CarouselOptions(
    height: 200, // ya MediaQuery.of(context).size.height * 0.3
    viewportFraction: 1, // full width
    autoPlay: true,
  ),
)

    );
  }
}