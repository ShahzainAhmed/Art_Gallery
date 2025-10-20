import 'package:art_galleryy/resources/app_assets.dart';

class ArtGalleryModel {
  final String artist;
  final String subtitle;
  final String medium;
  final String image;
  final String size;
  final String price;

  ArtGalleryModel({
    required this.artist,
    required this.subtitle,
    required this.medium,
    required this.image,
    required this.size,
    required this.price,
  });
}

List artGalleryList = [
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Morning Bird 5, 2024",
    medium: "Ink on paper",
    image: AppAssets.pic1,
    size: "48 x 36 1/5 in | 122 x 92 cm",
    price: "1,500",
  ),
  ArtGalleryModel(
    artist: "Neon Mary",
    subtitle: "Flamingo blue paradise",
    medium: "Acrylic and Pigments on Canvas",
    image: AppAssets.pic7,
    size: "47 1/4 x 39 1/3 in | 120 x 100 cm",
    price: "1,600",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Blue man I, 2022",
    medium: "Acrylic on canvas",
    image: AppAssets.pic2,
    size: "45 x 35 2/5 in | 114 x 90 cm",
    price: "1,690",
  ),
  ArtGalleryModel(
    artist: "Olivia Botha",
    subtitle: "Dit kom uit die bloute, 2025",
    medium: "Ink on paper",
    image: AppAssets.pic6,
    size: "42 1/2 x 29 1/2 in | 108 x 75 cm",
    price: "1,125",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Les fleurs du vendredi, 2024",
    medium: "Acrylic and ink on paper",
    image: AppAssets.pic3,
    size: "49 1/4 x 37 in | 125 x 94 cm",
    price: "1,700",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Sink or swim, 2023",
    medium: "Acrylic and liquid ink on canvas",
    image: AppAssets.pic4,
    size: "46 x 33 1/2 in | 117 x 85 cm",
    price: "1,550",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Ghost, 2021",
    medium: "Acrylic and ink on canvas",
    image: AppAssets.pic5,
    size: "43 1/4 x 31 1/2 in | 110 x 80 cm",
    price: "1,250",
  ),
];

