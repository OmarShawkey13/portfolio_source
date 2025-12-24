import 'package:portfolio/core/models/project_model.dart';
import 'package:portfolio/core/utils/constants/assets_helper.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  }
}

Future<void> openCV() async {
  final uri = Uri.parse(
    'assets/cv/omar_shawky.pdf',
  );
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

const String cvUrl = 'https://example.com/cv.pdf';

const String githubUrl = 'https://github.com/OmarShawkey13';

const String linkedinUrl = 'https://linkedin.com/in/omarshawkey';

const String rippleUrl = '$githubUrl/ripple';

const String pikoUrl = '$githubUrl/piko';

const String hayatMuslimUrl = 'https://com-hayatmuslim.en.uptodown.com/android';

const String okMoviesUrl = 'https://oktvs.store/';

const projects = [
  ProjectModel(
    title: 'Piko – Real-Time Chat App',
    description:
        'Real-time chat application built with Flutter, Firebase, Bloc, and Clean Architecture.',
    imagePath: AssetsHelper.piko,
    githubUrl: pikoUrl,
  ),
  ProjectModel(
    title: 'Ripple – Social Media App',
    description:
        'Modern social media platform with posts, likes, comments, and notifications.',
    imagePath: AssetsHelper.ripple,
    githubUrl: rippleUrl,
  ),
  ProjectModel(
    title: 'HayatMuslim - Azkar App',
    description:
        'Flutter-based Islamic Azkar application offering daily remembrances, categorized supplications, offline access, and a clean, user-friendly interface with a focus on performance, accessibility, and simplicity.',
    imagePath: AssetsHelper.hayatMuslim,
    githubUrl: hayatMuslimUrl,
  ),
  ProjectModel(
    title: 'OKMovies',
    description:
        'OKMovies is a streaming app that lets users discover and watch thousands of movies and TV shows online for free. It provides access to trending films, popular series, classic titles, and a wide variety of entertainment content in one place, all with a user-friendly interface.',
    imagePath: AssetsHelper.okMovies,
    githubUrl: okMoviesUrl,
  ),
];
