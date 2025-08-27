import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class GifPage extends StatelessWidget {
  final Map<String, dynamic> gifData;

  const GifPage(this.gifData, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String title = gifData["title"] ?? "GIF";
    final String gifUrl = gifData["images"]?["fixed_height"]?["url"] ?? "";

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: gifUrl.isNotEmpty
                ? () {
              Share.share(gifUrl);
            }
                : null,
          ),
        ],
      ),
      backgroundColor: Colors.black,
      body: Center(
        child: gifUrl.isNotEmpty
            ? Image.network(
          gifUrl,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const CircularProgressIndicator();
          },
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              'Erro ao carregar GIF',
              style: TextStyle(color: Colors.white),
            );
          },
        )
            : const Text(
          'GIF indisponível',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
