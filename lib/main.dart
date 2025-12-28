import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        appBar: AppBar(
          title: Text('تطابق صورة', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.blueGrey[800],
        ),
        body: ImagePage(),
      ),
    ),
  );
}

class ImagePage extends StatefulWidget {
  const ImagePage({super.key});

  @override
  State<ImagePage> createState() => _ImagePageState();
}

class _ImagePageState extends State<ImagePage> {
  int leftImageNumber = 1;
  int rightImageNumber = 5;

  void changeImages() {
    leftImageNumber = Random().nextInt(8) + 1;
    rightImageNumber = Random().nextInt(8) + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          leftImageNumber == rightImageNumber
              ? 'مبروك! لقد تطابقت الصور!'
              : 'حاول مطابقة الصورة أدناه',
          style: TextStyle(fontSize: 42.0, color: Colors.white),
        ),
        Row(
          children: [
            Expanded(
              child: TextButton(
                child: Image.asset('images/image-$leftImageNumber.png'),
                onPressed: () => {
                  setState(() {
                    changeImages();
                  }),
                },
              ),
            ),
            Expanded(
              child: TextButton(
                child: Image.asset('images/image-$rightImageNumber.png'),
                onPressed: () => {
                  setState(() {
                    changeImages();
                  }),
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
