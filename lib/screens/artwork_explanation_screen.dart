// 챗봇 + 속성 3개 선택 화면
import 'package:flutter/material.dart';
import '../models/artwork.dart';

class ArtworkExplanationScreen extends StatefulWidget {
  final Artwork artwork;
  final Tone tone;

  const ArtworkExplanationScreen({
    super.key,
    required this.artwork,
    required this.tone,
  });

  @override
  State<ArtworkExplanationScreen> createState() =>
      _ArtworkExplanationScreenState();
}

class _ArtworkExplanationScreenState extends State<ArtworkExplanationScreen> {
  ExplanationType _selected = ExplanationType.background;

  String get _currentSectionTitle {
    switch (_selected) {
      case ExplanationType.background:
        return '작품 배경';
      case ExplanationType.meaningSymbol:
        return '작품 의미·상징';
      case ExplanationType.relation:
        return '작품 관계성';
    }
  }

  IconData get _currentSectionIcon {
    switch (_selected) {
      case ExplanationType.background:
        return Icons.article_outlined;
      case ExplanationType.meaningSymbol:
        return Icons.lightbulb_outline;
      case ExplanationType.relation:
        return Icons.people_outline;
    }
  }

  String get _currentText {
    switch (_selected) {
      case ExplanationType.background:
        return widget.artwork.backgroundText;
      case ExplanationType.meaningSymbol:
        return widget.artwork.meaningText;
      case ExplanationType.relation:
        return widget.artwork.relationText;
    }
  }

  @override
  Widget build(BuildContext context) {
    final artwork = widget.artwork;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 249, 249),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 상단 Back + 제목/작가/연도
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${artwork.artist} (${artwork.year})',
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

              const SizedBox(height: 20),

              // 작품 이미지 (둥근 모서리 + 그림자)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    artwork.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 작품 정보 (방법/재료/스탠다드)
              Text(
                '방법 : ${artwork.method}',
                style: const TextStyle(fontSize: 13),
              ),
              Text(
                '재료 : ${artwork.material}',
                style: const TextStyle(fontSize: 13),
              ),
              Text(
                '스탠다드 : ${artwork.size}',
                style: const TextStyle(fontSize: 13),
              ),

              const SizedBox(height: 18),
              const Divider(thickness: 1),
              const SizedBox(height: 12),

              // 섹션 제목 + 아이콘 (선택된 속성에 따라 변경)
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Icon(
                      _currentSectionIcon,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _currentSectionTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.black26,
                          blurRadius: 3,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // 설명 텍스트
              Text(
                _currentText,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 24),

              // 속성 선택 버튼 3개
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildTypeChip(ExplanationType.background, '작품 배경'),
                  _buildTypeChip(
                      ExplanationType.meaningSymbol, '작품 의미·상징'),
                  _buildTypeChip(ExplanationType.relation, '작품 관계성'),
                ],
              ),

              const SizedBox(height: 24),

              // 채팅 입력창 느낌
              TextField(
                decoration: InputDecoration(
                  hintText: '메시지를 입력하세요.',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.chat_bubble_outline),
                  suffixIcon: const Icon(Icons.mic_none),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeChip(ExplanationType type, String label) {
    final isSelected = _selected == type;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        setState(() => _selected = type);
      },
      selectedColor: Colors.black,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
      ),
      shape: StadiumBorder(
        side: BorderSide(
          color: isSelected ? Colors.black : Colors.grey.shade400,
        ),
      ),
    );
  }
}