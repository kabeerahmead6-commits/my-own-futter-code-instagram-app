import 'package:flutter/material.dart';

class AddPostScreen extends StatelessWidget {
  const AddPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Post')),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.photo_library),
          label: const Text('கேலரியில் இருந்து புகைப்படம் / வீடியோ தேர்வு செய்க'),
          onPressed: () {
            // இங்கு image_picker மூலம் போட்டோ எடுத்து Firebase Storage-ல் பதிவேற்ற வேண்டும்
          },
        ),
      ),
    );
  }
}
