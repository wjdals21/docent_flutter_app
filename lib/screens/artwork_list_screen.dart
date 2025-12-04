import 'package:flutter/material.dart';
import '../models/artwork.dart';
import 'tone_select_screen.dart';

class ArtworkListScreen extends StatelessWidget {
  const ArtworkListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // models/artwork.dart 안에 있다고 가정
    final List<Artwork> artworks = artworkList;

    return Scaffold(
      // 🔹 배경색 – Color.fromARGB 안 쓰고 헥사 코드만 사용
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text('주요 작품'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: artworks.length,
        itemBuilder: (context, index) {
          final artwork = artworks[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ToneSelectScreen(artwork: artwork),
                ),
              );
            },
            child: Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 20),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: SizedBox(
                height: 140,
                child: Row(
                  children: [
                    const SizedBox(width: 12),
                    // 썸네일 이미지
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        artwork.imageUrl,
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // 텍스트 영역
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              artwork.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              artwork.artist,
                              style: const TextStyle(
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'AI 도슨트',
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}