import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:movie_box/gen/colors.gen.dart';
import 'package:movie_box/utils/constants/api_constants.dart';
import 'package:movie_box/injection_container.dart' as di;
import 'package:movie_box/models/data_models/video.dart';
import 'package:movie_box/cubits/movie_detail_cubit.dart';
import 'ticket_selection_screen.dart';

class MovieDetailScreen extends StatelessWidget {
  final int movieId;

  const MovieDetailScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<MovieDetailCubit>()..loadMovieDetail(movieId),
      child: const _MovieDetailContent(),
    );
  }
}

class _MovieDetailContent extends StatefulWidget {
  const _MovieDetailContent();

  @override
  State<_MovieDetailContent> createState() => _MovieDetailContentState();
}

class _MovieDetailContentState extends State<_MovieDetailContent> {
  void _playTrailer(String videoId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _TrailerPlayerScreen(videoId: videoId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorName.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios,
            color: ColorName.white,
            size: 20,
          ),
          label: const Text(
            'Watch',
            style: TextStyle(
              color: ColorName.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: TextButton.styleFrom(padding: const EdgeInsets.only(left: 10)),
        ),
        leadingWidth: 100,
      ),
      body: BlocBuilder<MovieDetailCubit, MovieDetailState>(
        builder: (context, state) {
          if (state is MovieDetailLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MovieDetailError) {
            return Center(child: Text(state.message));
          } else if (state is MovieDetailLoaded) {
            final movie = state.movieDetail;
            final trailer = state.videos.cast<Video>().firstWhere(
              (v) => v.type == 'Trailer' && v.site == 'YouTube',
              orElse: () =>
                  const Video(id: '', key: '', name: '', site: '', type: ''),
            );

            return SingleChildScrollView(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   SizedBox(
                    height: 500,  
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CachedNetworkImage(
                          imageUrl: movie.posterPath.isNotEmpty
                              ? '${ApiConstants.imageBaseUrl}${movie.posterPath}'
                              : 'https://via.placeholder.com/500x750',
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                         Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                ColorName.black.withAlpha((0.3 * 255).round()),
                                Colors.transparent,
                                ColorName.black.withAlpha((0.6 * 255).round()),
                                ColorName.black.withAlpha((0.9 * 255).round()),
                              ],
                              stops: const [0.0, 0.3, 0.7, 1.0],
                            ),
                          ),
                        ),
                         Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                movie.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: ColorName.gold,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'In Theaters ${movie.releaseDate}',
                                style: const TextStyle(
                                  color: ColorName.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 30),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: ColorName.blue,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    elevation: 0,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => TicketSelectionScreen(
                                          movieTitle: movie.title,
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    'Get Tickets',
                                    style: TextStyle(
                                      color: ColorName.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                      color: ColorName.white,
                                      width: 1.5,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  icon: const Icon(
                                    Icons.play_arrow,
                                    color: ColorName.white,
                                  ),
                                  label: const Text(
                                    'Watch Trailer',
                                    style: TextStyle(
                                      color: ColorName.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  onPressed: trailer.key.isNotEmpty
                                      ? () => _playTrailer(trailer.key)
                                      : null,
                                ),
                              ),
                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // White Body Content
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 30,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Genres',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: ColorName.primaryDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: movie.genres.map((g) {
                            return Chip(
                              label: Text(g),
                              backgroundColor: _getGenreColor(g),
                              labelStyle: const TextStyle(
                                color: ColorName.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                                side: BorderSide.none,
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Overview',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: ColorName.primaryDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          movie.overview,
                          style: const TextStyle(
                            color: ColorName.grey,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Color _getGenreColor(String genre) {
    switch (genre) {
      case 'Action':
        return ColorName.teal;
      case 'Thriller':
        return ColorName.pink;
      case 'Science Fiction':
        return ColorName.purple;
      case 'Adventure':
        return ColorName.blue;
      default:
        return ColorName.gold;
    }
  }
}

class _TrailerPlayerScreen extends StatefulWidget {
  final String videoId;

  const _TrailerPlayerScreen({required this.videoId});

  @override
  State<_TrailerPlayerScreen> createState() => _TrailerPlayerScreenState();
}

class _TrailerPlayerScreenState extends State<_TrailerPlayerScreen> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        hideControls: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: YoutubePlayer(
                controller: _controller,
                showVideoProgressIndicator: true,
                onEnded: (_) {
                  Navigator.pop(context);
                },
              ),
            ),
            Positioned(
              top: 20,
              right: 20,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white.withAlpha((0.2 * 255).round()),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
