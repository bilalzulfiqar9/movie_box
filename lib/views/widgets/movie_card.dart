import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movie_box/gen/colors.gen.dart';
import 'package:movie_box/utils/constants/api_constants.dart';
import 'package:movie_box/models/data_models/movie.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;

  const MovieCard({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: CachedNetworkImageProvider(
              movie.posterPath.isNotEmpty
                  ? '${ApiConstants.imageBaseUrl}${movie.posterPath}'
                  : 'https://via.placeholder.com/500x750',  
            ),
            fit: BoxFit.cover,
            onError: (exception, stackTrace) {
             },
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, ColorName.black.withAlpha((0.7 * 255).round())],
            ),
          ),
          padding: const EdgeInsets.all(20),
          alignment: Alignment.bottomLeft,
          child: Text(
            movie.title,
            style: const TextStyle(
              color: ColorName.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
