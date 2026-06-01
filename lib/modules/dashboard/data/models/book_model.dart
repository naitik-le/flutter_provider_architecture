import 'package:flutter/material.dart';

/// Type-safe model representing a book returned from the Wolne Lektury API.
class BookModel {
  const BookModel({
    required this.title,
    required this.author,
    required this.slug,
    required this.genre,
    required this.epoch,
    required this.kind,
    required this.simpleThumb,
    required this.coverColor,
    required this.href,
    required this.hasAudio,
  });

  final String title;
  final String author;
  final String slug;
  final String genre;
  final String epoch;
  final String kind;
  final String? simpleThumb;
  final String? coverColor;
  final String href;
  final bool hasAudio;

  /// Standard Icon helper for the UI layout.
  IconData get icon => Icons.book_outlined;

  /// Parsed Flutter Color derived from the API's hex string (e.g. `#961060`).
  ///
  /// Automatically defaults to a beautiful fallback primary/grey color if color is invalid or null.
  Color get parsedColor {
    final hex = coverColor;
    if (hex == null || hex.isEmpty) return Colors.blueGrey;
    try {
      final buffer = StringBuffer();
      if (hex.length == 6 || hex.length == 7) {
        buffer.write('ff');
      }
      buffer.write(hex.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return Colors.blueGrey;
    }
  }

  /// Create a `BookModel` from a JSON map.
  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      title: json['title'] as String? ?? 'Unknown Title',
      author: json['author'] as String? ?? 'Unknown Author',
      slug: json['slug'] as String? ?? '',
      genre: json['genre'] as String? ?? json['kind'] as String? ?? 'Classic',
      epoch: json['epoch'] as String? ?? 'Unknown Epoch',
      kind: json['kind'] as String? ?? 'Classic',
      simpleThumb: json['simple_thumb'] as String?,
      coverColor: json['cover_color'] as String?,
      href: json['href'] as String? ?? '',
      hasAudio: json['has_audio'] is bool ? json['has_audio'] as bool : (json['has_audio']?.toString().toLowerCase() == 'true'),
    );
  }

  /// Convert standard BookModel back to a json map representation.
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'author': author,
      'slug': slug,
      'genre': genre,
      'epoch': epoch,
      'kind': kind,
      'simple_thumb': simpleThumb,
      'cover_color': coverColor,
      'href': href,
      'has_audio': hasAudio,
    };
  }
}

/// Detailed payload representing full metadata and content fragments of a book.
class BookDetailModel {
  const BookDetailModel({
    required this.title,
    required this.url,
    required this.language,
    required this.author,
    required this.translator,
    required this.genre,
    required this.epoch,
    required this.kind,
    required this.fragmentTitle,
    required this.fragmentHtml,
    required this.epubUrl,
    required this.pdfUrl,
    required this.mobiUrl,
    required this.txtUrl,
    required this.htmlUrl,
    required this.coverUrl,
    required this.simpleCoverUrl,
    required this.simpleThumbUrl,
    required this.coverColor,
    required this.audioLength,
    required this.mp3Tracks,
    required this.isbnPdf,
    required this.isbnEpub,
    required this.isbnMobi,
  });

  final String title;
  final String url;
  final String language;
  final String author;
  final String? translator;
  final String genre;
  final String epoch;
  final String kind;
  final String fragmentTitle;
  final String fragmentHtml;
  final String? epubUrl;
  final String? pdfUrl;
  final String? mobiUrl;
  final String? txtUrl;
  final String? htmlUrl;
  final String? coverUrl;
  final String? simpleCoverUrl;
  final String? simpleThumbUrl;
  final String? coverColor;
  final String? audioLength;
  final List<AudioTrack> mp3Tracks;
  final String? isbnPdf;
  final String? isbnEpub;
  final String? isbnMobi;

  bool get hasAudio => mp3Tracks.isNotEmpty;

  Color get parsedColor {
    final hex = coverColor;
    if (hex == null || hex.isEmpty) return Colors.blueGrey;
    try {
      final buffer = StringBuffer();
      if (hex.length == 6 || hex.length == 7) buffer.write('ff');
      buffer.write(hex.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (_) {
      return Colors.blueGrey;
    }
  }

  List<String> get parsedParagraphs {
    if (fragmentHtml.isEmpty) return [];
    final paragraphs = <String>[];
    final regExp = RegExp(r'<p[^>]*>(.*?)<\/p>', dotAll: true);
    for (final match in regExp.allMatches(fragmentHtml)) {
      var text = match.group(1) ?? '';
      text = text
          .replaceAll('&nbsp;', ' ')
          .replaceAll('&quot;', '"')
          .replaceAll('&amp;', '&')
          .replaceAll('&lt;', '<')
          .replaceAll('&gt;', '>')
          .replaceAll(RegExp(r'<[^>]*>'), '');
      if (text.trim().isNotEmpty) paragraphs.add(text.trim());
    }
    if (paragraphs.isEmpty) {
      return fragmentHtml
          .replaceAll(RegExp(r'<[^>]*>'), '\n')
          .split('\n')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
    }
    return paragraphs;
  }

  factory BookDetailModel.fromJson(Map<String, dynamic> json) {
    String extractFirst(dynamic listData, String fallback) {
      if (listData is List && listData.isNotEmpty) {
        final first = listData.first;
        if (first is Map) return first['name'] as String? ?? fallback;
      }
      return fallback;
    }

    final fragmentData = json['fragment_data'] as Map<String, dynamic>?;
    final mediaList = json['media'] as List<dynamic>? ?? [];
    final mp3Tracks = mediaList
        .where((m) => m is Map && m['type'] == 'mp3')
        .map((m) => AudioTrack.fromJson(m as Map<String, dynamic>))
        .toList();

    // Translators: [{name: tłumacz nieznany}] — handle malformed or valid
    String? translator;
    final translators = json['translators'];
    if (translators is List && translators.isNotEmpty) {
      final first = translators.first;
      if (first is Map) translator = first['name'] as String?;
    }

    return BookDetailModel(
      title: json['title'] as String? ?? 'Unknown Title',
      url: json['url'] as String? ?? '',
      language: json['language'] as String? ?? 'pl',
      author: extractFirst(json['authors'], 'Unknown Author'),
      translator: translator,
      genre: extractFirst(json['genres'], 'Classic'),
      epoch: extractFirst(json['epochs'], 'Classic'),
      kind: extractFirst(json['kinds'], 'Classic'),
      fragmentTitle: fragmentData?['title'] as String? ?? 'Excerpt',
      fragmentHtml: fragmentData?['html'] as String? ?? '',
      epubUrl: json['epub'] as String?,
      pdfUrl: json['pdf'] as String?,
      mobiUrl: json['mobi'] as String?,
      txtUrl: json['txt'] as String?,
      htmlUrl: json['html'] as String?,
      coverUrl: json['cover'] as String?,
      simpleCoverUrl: json['simple_cover'] as String?,
      simpleThumbUrl: json['simple_thumb'] as String?,
      coverColor: json['cover_color'] as String?,
      audioLength: json['audio_length'] as String?,
      mp3Tracks: mp3Tracks,
      isbnPdf: json['isbn_pdf'] as String?,
      isbnEpub: json['isbn_epub'] as String?,
      isbnMobi: json['isbn_mobi'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'url': url,
    'language': language,
    'author': author,
    'translator': translator,
    'genre': genre,
    'epoch': epoch,
    'kind': kind,
    'fragment_data': {'title': fragmentTitle, 'html': fragmentHtml},
    'epub': epubUrl,
    'pdf': pdfUrl,
    'mobi': mobiUrl,
    'txt': txtUrl,
    'html': htmlUrl,
    'cover': coverUrl,
    'simple_cover': simpleCoverUrl,
    'simple_thumb': simpleThumbUrl,
    'cover_color': coverColor,
    'audio_length': audioLength,
    'mp3_tracks_count': mp3Tracks.length,
    'isbn_pdf': isbnPdf,
    'isbn_epub': isbnEpub,
    'isbn_mobi': isbnMobi,
  };
}

/// A single audio chapter/track from the media list.
class AudioTrack {
  const AudioTrack({
    required this.url,
    required this.name,
    required this.artist,
    required this.director,
  });

  final String url;
  final String name;
  final String artist;
  final String director;

  factory AudioTrack.fromJson(Map<String, dynamic> json) => AudioTrack(
    url: json['url'] as String? ?? '',
    name: json['name'] as String? ?? '',
    artist: json['artist'] as String? ?? '',
    director: json['director'] as String? ?? '',
  );
}
