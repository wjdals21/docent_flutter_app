// 작품 데이터, 톤, 설명 속성 정의
enum Tone {
  formal,
  humorous,
  childFriendly,
  philosophical,
}

enum ExplanationType {
  background,
  meaningSymbol,
  relation,
}

class Artwork {
  final String id;
  final String title;
  final String artist;
  final String year;
  final String imageUrl;
  final String method;
  final String material;
  final String size;

  final String backgroundText;
  final String meaningText;
  final String relationText;

  const Artwork({
    required this.id,
    required this.title,
    required this.artist,
    required this.year,
    required this.imageUrl,
    required this.method,
    required this.material,
    required this.size,
    required this.backgroundText,
    required this.meaningText,
    required this.relationText,
  });
}

// 샘플 데이터 하나 예시
const List<Artwork> artworkList = [
  Artwork(
    id: '1',
    title: '채집된 기억',
    artist: '김보민',
    year: '2014',
    imageUrl: 'assets/images/artwork1.jpg',
    method: 'Scraping',
    material: '캔버스에 유채 아크릴릭',
    size: '72.7 x 116.8',
    backgroundText: '채집된 기억의 작품 배경 설명...',
    meaningText: '작품의 의미와 상징 설명...',
    relationText: '작품의 관계성 설명...',
  ),

  Artwork(
    id: '2',
    title: '기명절지',
    artist: '이도영',
    year: '2018',
    imageUrl: 'assets/images/artwork2.jpg',
    method: '혼합 재료',
    material: '한지, 채색',
    size: '80 x 120',
    backgroundText: '기명절지 작품 배경...',
    meaningText: '기명절지 의미 설명...',
    relationText: '기명절지 관계성 설명...',
  ),

  Artwork(
    id: '3',
    title: '농원',
    artist: '이대원',
    year: '2005',
    imageUrl: 'assets/images/artwork3.jpg',
    method: '유화',
    material: '캔버스에 유채',
    size: '90 x 130',
    backgroundText: '농원 작품 배경...',
    meaningText: '농원 의미 설명...',
    relationText: '농원 관계성 설명...',
  ),

  Artwork(
    id: '4',
    title: '윤슬',
    artist: '니콜라스 파티',
    year: '2005',
    imageUrl: 'assets/images/artwork4.jpg',
    method: '유화',
    material: '캔버스에 유채',
    size: '90 x 130',
    backgroundText: '농원 작품 배경...',
    meaningText: '농원 의미 설명...',
    relationText: '농원 관계성 설명...',
  ),
];