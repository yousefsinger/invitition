class InvitationData {
  final String groomName;
  final String brideName;

  final DateTime weddingDate;

  final String venueAddress;
  final String venueName;
  final String venueNameFlower;
  final String mapUrl;

  final String backgroundImage;

  final String musicPath;

  final String quoteAr;
  final String quoteEn;

  const InvitationData({
    required this.groomName,
    required this.brideName,
    required this.weddingDate,
    required this.venueName,
    required this.venueAddress,
    required this.mapUrl,
    required this.backgroundImage,
    required this.musicPath,
    required this.quoteAr,
    required this.quoteEn,
    required this.venueNameFlower,
  });

  static final data = InvitationData(
    groomName: 'Ashraf',
    brideName: 'Shahd',

    weddingDate: DateTime(2026, 7, 10, 20, 0),

    venueAddress: 'El Bahr Street, Beni Suef',
    venueName: 'Tulip Hall',
    venueNameFlower: 'Tulip Hall– 2nd Floor',
    mapUrl: 'https://maps.app.goo.gl/xySvSLuwTLmwz39C6',
    backgroundImage: 'assets/images/invitation_bg.jpg.png',

    musicPath: 'assets/audio/wedding_music.mp3',

    quoteAr:
        'وَمِنْ آيَاتِهِ أَنْ خَلَقَ لَكُمْ مِنْ أَنْفُسِكُمْ أَزْوَاجًا لِتَسْكُنُوا إِلَيْهَا',

    quoteEn:
        'And among His signs is that He created for you mates from among yourselves that you may find tranquility in them.',
  );
}
