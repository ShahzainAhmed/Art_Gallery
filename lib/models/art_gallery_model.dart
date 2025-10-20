import 'package:art_galleryy/resources/app_assets.dart';

class ArtGalleryModel {
  final String artist;
  final String subtitle;
  final String medium;
  final String imageUrl;
  // final String description;
  final String price;

  ArtGalleryModel({
    required this.artist,
    required this.subtitle,
    required this.medium,
    required this.imageUrl,
    // required this.description,
    required this.price,
  });
}

List artGalleryList = [
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Morning Bird 5, 2024",
    medium: "Ink on paper",
    imageUrl: AppAssets.pic1,
    price: "1,500",
  ),
  ArtGalleryModel(
    artist: "Neon Mary",
    subtitle: "Flamingo blue paradise",
    medium: "Acrylic and Pigments on Canvas",
    imageUrl: AppAssets.pic7,
    price: "1,600",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Blue man I, 2022",
    medium: "Acrylic on canvas",
    imageUrl: AppAssets.pic2,
    price: "1,690",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Morning Bird 5, 2024",
    medium: "Ink on paper",
    imageUrl: AppAssets.pic1,
    price: "1,500",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Les fleurs du vendredi, 2024",
    medium: "Acrylic and ink on paper",
    imageUrl: AppAssets.pic3,
    price: "1,700",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Sink or swim, 2023",
    medium: "Acrylic and liquid ink on canvas",
    imageUrl: AppAssets.pic4,
    price: "1,550",
  ),
  ArtGalleryModel(
    artist: "Omar Mahfoudi",
    subtitle: "Ghost, 2021",
    medium: "Acrylic and ink on canvas",
    imageUrl: AppAssets.pic5,
    price: "1,250",
  ),
  ArtGalleryModel(
    artist: "Olivia Botha",
    subtitle: "Dit kom uit die bloute, 2025",
    medium: "Ink on paper",
    imageUrl: AppAssets.pic6,
    price: "1,125",
  ),
];
