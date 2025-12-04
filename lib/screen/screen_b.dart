import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ignicube_flutter_assignment/screen/screen_a.dart';

import '../res/style.dart';

class ScreenB extends StatefulWidget {
  const ScreenB({super.key});

  @override
  State<ScreenB> createState() => _ScreenBState();
}

class _ScreenBState extends State<ScreenB> {
  String? _phrase;
  String? _hashtags;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen B',style: TextStyle(color: AppColor.white, fontSize: 24, fontWeight: FontWeight.bold),),
        centerTitle: true,
        backgroundColor: AppColor.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (context) => ScreenA())),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 220,),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:AppColor.blue,
                  foregroundColor: Colors.blue,
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () async {
                  final result = await context.push<Map<String, String>>('/screenC');
                  if (result != null) {
                    setState(() {
                      _phrase = result['phrase'];
                      _hashtags = result['hashtags'];
                    });
                  }
                },
                child: const Text('Go to Screen C', style: TextStyle(color: AppColor.white),),
              ),
            ),

            const SizedBox(height: 40),


            if (_phrase != null && _phrase!.isNotEmpty) ...[
              const Text(
                'Phrase:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 10),
              _buildHighlightedText(_phrase!),
              const SizedBox(height: 30),
            ],


            if (_hashtags != null && _hashtags!.isNotEmpty) ...[
              const Text(
                'Hashtags:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 10),
              _buildHighlightedText(_hashtags!),
              const SizedBox(height: 30),
            ],

            const Spacer(),


            Center(
              child: ElevatedButton(

                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Success'),
                      content: const Text('Congratulations 🎉'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            context.go('/');
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.blue,
                  foregroundColor: Colors.blue,
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: const Text('Done', style: TextStyle(color: AppColor.white),),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightedText(String text) {
    final words = text.split(' ');
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 16, color: Colors.black),
        children: words.map((word) {
          return TextSpan(
            text: '$word ',
            style: TextStyle(
              color: word.startsWith('#') ? Colors.red : Colors.black,
              fontWeight: word.startsWith('#') ? FontWeight.bold : FontWeight.normal,
            ),
          );
        }).toList(),
      ),
    );
  }
}