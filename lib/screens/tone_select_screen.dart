// 톤앤매너 4가지 선택 화면
import 'package:flutter/material.dart';
import '../models/artwork.dart';
import 'artwork_explanation_screen.dart';

class ToneSelectScreen extends StatelessWidget {
  final Artwork artwork;

  const ToneSelectScreen({
    super.key,
    required this.artwork,
  });

  void _goToExplanation(BuildContext context, Tone tone) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ArtworkExplanationScreen(
          artwork: artwork,
          tone: tone,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 상단 Back 버튼 + 제목
              Row(
                children: [
                  // 둥근 검정 back 버튼
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          artwork.title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          artwork.artist,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                '톤앤매너 선택',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '원하시는 설명 스타일을 선택해주세요',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),

              const SizedBox(height: 24),

              // 실제 카드 리스트는 Expanded 안에 ListView로
              Expanded(
                child: ListView(
                  children: [
                    ToneOptionCard(
                      icon: Icons.menu_book_outlined,
                      iconBgColor: const Color(0xFFE5E3FF),
                      title: '정식적·해설형',
                      description: '작품에 대한 전문적이고 상세한 설명',
                      buttonColor: const Color(0xFF7064FF),
                      onTap: () => _goToExplanation(context, Tone.formal),
                    ),
                    ToneOptionCard(
                      icon: Icons.tag_faces_outlined,
                      iconBgColor: const Color(0xFFFFE2F0),
                      title: '유머러스·친근형',
                      description: '재미있고 친근한 말투로 설명',
                      buttonColor: const Color(0xFFFF5B9A),
                      onTap: () => _goToExplanation(context, Tone.humorous),
                    ),
                    ToneOptionCard(
                      icon: Icons.child_care_outlined,
                      iconBgColor: const Color(0xFFFFF1D5),
                      title: '어린이 맞춤형',
                      description: '아이들도 이해하기 쉬운 설명',
                      buttonColor: const Color(0xFFF3A500),
                      onTap: () => _goToExplanation(context, Tone.childFriendly),
                    ),
                    ToneOptionCard(
                      icon: Icons.auto_awesome_outlined,
                      iconBgColor: const Color(0xFFEFE2FF),
                      title: '철학적·사색형',
                      description: '깊이 있는 철학적 해석과 사색',
                      buttonColor: const Color(0xFF8C3FFB),
                      onTap: () => _goToExplanation(context, Tone.philosophical),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 톤 카드 위젯
class ToneOptionCard extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final String title;
  final String description;
  final Color buttonColor;
  final VoidCallback onTap;

  const ToneOptionCard({
    super.key,
    required this.icon,
    required this.iconBgColor,
    required this.title,
    required this.description,
    required this.buttonColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              // 왼쪽 아이콘
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  icon,
                  color: Colors.black87,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),

              // 가운데 텍스트
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // 오른쪽 "선택" 버튼
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: buttonColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '선택',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
