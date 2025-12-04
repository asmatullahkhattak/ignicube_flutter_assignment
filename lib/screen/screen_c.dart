import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ignicube_flutter_assignment/screen/screen_b.dart';

import '../res/style.dart';

class ScreenC extends StatefulWidget {
  const ScreenC({super.key});

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  final TextEditingController _phraseController = TextEditingController();
  final TextEditingController _hashtagsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _phraseController.addListener(_updateHashtags);
  }

  @override
  void dispose() {
    _phraseController.removeListener(_updateHashtags);
    _phraseController.dispose();
    _hashtagsController.dispose();
    super.dispose();
  }

  void _updateHashtags() {
    final text = _phraseController.text;
    final hashtags = _extractHashtags(text);

    if (_hashtagsController.text != hashtags) {
      _hashtagsController.text = hashtags;
    }
    setState(() {});
  }

  String _extractHashtags(String text) {
    final words = text.split(' ');
    final hashtags = words.where((word) => word.startsWith('#')).toList();
    return hashtags.join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Screen C',
          style: TextStyle(
            color: AppColor.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColor.blue,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (context) => ScreenB())),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Phrase ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _phraseController,
                decoration: InputDecoration(
                  hintText: 'Type your phrase with #hashtags',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: AppColor.blue, width: 2),
                  ),
                ),
                maxLines: 3,
              ),

              const SizedBox(height: 20),

              // Hashtags Text Field
              const Text(
                'Hashtags:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _hashtagsController,
                decoration: InputDecoration(
                  hintText: 'Hashtags will appear here automatically',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: AppColor.blue, width: 2),
                  ),
                ),

              ),

              const SizedBox(height: 25),


              const Text(
                'Live Preview (Hashtags highlighted):',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey.shade50,
                ),
                constraints: const BoxConstraints(
                  minHeight: 100,
                ),
                child: _buildHighlightedPreview(),
              ),

              const SizedBox(height: 30),


              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.blue,
                    foregroundColor: AppColor.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    if (_phraseController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a phrase'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    final result = {
                      'phrase': _phraseController.text,
                      'hashtags': _hashtagsController.text,
                    };
                    context.pop(result);
                  },
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHighlightedPreview() {
    final text = _phraseController.text;
    if (text.isEmpty) {
      return const Center(
        child: Text(
          'Start typing to see hashtags highlighted in blue color...',
          style: TextStyle(
            color: Colors.grey,
            fontStyle: FontStyle.italic,
          ),
        ),
      );
    }

    final words = text.split(' ');
    final List<TextSpan> spans = [];

    for (final word in words) {
      spans.add(
        TextSpan(
          text: '$word ',
          style: TextStyle(
            color: word.startsWith('#') ? AppColor.blue : Colors.black,
            fontWeight:
            word.startsWith('#') ? FontWeight.bold : FontWeight.normal,
            fontSize: 16,
          ),
        ),
      );
    }

    return RichText(
      text: TextSpan(children: spans),
    );
  }
}