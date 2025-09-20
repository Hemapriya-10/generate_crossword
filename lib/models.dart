import 'dart:math';

enum Direction { across, down }

class Location {
  final int x;
  final int y;
  const Location(this.x, this.y);

  Location right(int dx) => Location(x + dx, y);
  Location down(int dy) => Location(x, y + dy);
  @override
  String toString() => '($x,$y)';
}

class Cell {
  String? char; // null means empty
  bool get isEmpty => char == null || char == ' ';
}

class Crossword {
  final int width;
  final int height;
  late final List<List<Cell>> grid;

  Crossword({required this.width, required this.height}) {
    grid = List.generate(height, (_) => List.generate(width, (_) => Cell()));
  }

  String? charAt(int x, int y) => grid[y][x].char;
  void setChar(int x, int y, String c) => grid[y][x].char = c;

  bool fits(String word, Location start, Direction dir) {
    if (word.isEmpty) return false;
    if (dir == Direction.across) {
      if (start.x < 0 || start.x + word.length > width) return false;
      for (int i = 0; i < word.length; i++) {
        final c = word[i].toUpperCase();
        final existing = charAt(start.x + i, start.y);
        if (existing != null && existing != c) return false;
      }
      return true;
    } else {
      if (start.y < 0 || start.y + word.length > height) return false;
      for (int i = 0; i < word.length; i++) {
        final c = word[i].toUpperCase();
        final existing = charAt(start.x, start.y + i);
        if (existing != null && existing != c) return false;
      }
      return true;
    }
  }

  void place(String word, Location start, Direction dir) {
    final w = word.toUpperCase();
    if (dir == Direction.across) {
      for (int i = 0; i < w.length; i++) {
        setChar(start.x + i, start.y, w[i]);
      }
    } else {
      for (int i = 0; i < w.length; i++) {
        setChar(start.x, start.y + i, w[i]);
      }
    }
  }

  bool tryPlaceWord(String word) {
    final w = word.toUpperCase();
    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final existing = charAt(x, y);
        if (existing == null) continue;
        for (int i = 0; i < w.length; i++) {
          if (w[i] != existing) continue;
          final acrossStart = Location(x - i, y);
          if (fits(w, acrossStart, Direction.across)) {
            place(w, acrossStart, Direction.across);
            return true;
          }
          final downStart = Location(x, y - i);
          if (fits(w, downStart, Direction.down)) {
            place(w, downStart, Direction.down);
            return true;
          }
        }
      }
    }
    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final start = Location(x, y);
        if (fits(w, start, Direction.across)) {
          place(w, start, Direction.across);
          return true;
        }
        if (fits(w, start, Direction.down)) {
          place(w, start, Direction.down);
          return true;
        }
      }
    }
    return false;
  }

  bool get isFilled {
    for (var row in grid) {
      for (var c in row) {
        if (c.isEmpty) return false;
      }
    }
    return true;
  }
}

class WordList {
  final List<String> words;
  WordList(this.words);

  List<String> normalized() {
    final set = <String>{};
    for (final w in words) {
      final s = w.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z]'), '');
      if (s.length >= 2) set.add(s);
    }
    final list = set.toList();
    list.sort((a, b) => b.length.compareTo(a.length));
    return list;
  }
}

class Generator {
  final int width;
  final int height;

  Generator({required this.width, required this.height});

  Crossword generate(List<String> input) {
    final cw = Crossword(width: width, height: height);
    final words = WordList(input).normalized();
    if (words.isEmpty) return cw;

    // ✅ Always seed with first word
    final seed = words.first;
    final sx = max(0, (width - seed.length) ~/ 2);
    final sy = height ~/ 2;
    if (cw.fits(seed, Location(sx, sy), Direction.across)) {
      cw.place(seed, Location(sx, sy), Direction.across);
    } else if (cw.fits(seed, const Location(0, 0), Direction.down)) {
      cw.place(seed, const Location(0, 0), Direction.down);
    } else {
      cw.place(seed, const Location(0, 0), Direction.across);
    }

    for (final w in words.skip(1)) {
      cw.tryPlaceWord(w);
    }
    return cw;
  }
}
