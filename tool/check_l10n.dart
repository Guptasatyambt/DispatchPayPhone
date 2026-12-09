// Fails when the app's texts are not fully localized:
//
// 1. app_hi.arb must have exactly the keys of app_en.arb, with the same
//    placeholders.
// 2. No user-visible string literal in lib/ (Text('...'), tooltip: '...', etc.).
//    Put the text in the ARB files instead. A deliberate exception needs
//    `// l10n-ignore` on the same line or the line above.
//
//   dart run tool/check_l10n.dart
import 'dart:convert';
import 'dart:io';

const _arbDir = 'lib/core/l10n/arb';
const _skipDirs = ['lib/core/api/generated', 'lib/core/l10n/generated'];

final _visibleLiteral = RegExp(
  r'''(\bText\(|\btooltip:|\blabelText:|\bhintText:|\bhelperText:|\berrorText:|\bsemanticLabel:)\s*(?://[^\n]*\n\s*)?(['"])''',
);

void main() {
  final problems = <String>[..._checkArbParity(), ..._checkLiterals()];
  if (problems.isEmpty) {
    stdout.writeln('Localization check passed.');
    return;
  }
  problems.forEach(stderr.writeln);
  stderr.writeln('\n${problems.length} localization problem(s).');
  exit(1);
}

Map<String, Object?> _readArb(String locale) =>
    jsonDecode(File('$_arbDir/app_$locale.arb').readAsStringSync()) as Map<String, Object?>;

Set<String> _placeholders(String message) => RegExp(r'\{(\w+)\s*[,}]').allMatches(message).map((m) => m[1]!).toSet();

List<String> _checkArbParity() {
  final en = _readArb('en');
  final hi = _readArb('hi');
  final enKeys = en.keys.where((k) => !k.startsWith('@')).toSet();
  final hiKeys = hi.keys.where((k) => !k.startsWith('@')).toSet();
  return [
    for (final key in enKeys.difference(hiKeys)) 'app_hi.arb: missing "$key"',
    for (final key in hiKeys.difference(enKeys)) 'app_hi.arb: "$key" is not in app_en.arb',
    for (final key in enKeys.intersection(hiKeys))
      if (!_sameSet(_placeholders('${en[key]}'), _placeholders('${hi[key]}')))
        'app_hi.arb: "$key" placeholders differ from English',
  ];
}

bool _sameSet(Set<String> a, Set<String> b) => a.length == b.length && a.containsAll(b);

List<String> _checkLiterals() {
  final problems = <String>[];
  final files = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .where((f) => !_skipDirs.any((dir) => f.path.replaceAll(r'\', '/').startsWith(dir)));
  for (final file in files) {
    final source = file.readAsStringSync();
    final lines = source.split('\n');
    for (final match in _visibleLiteral.allMatches(source)) {
      final quoteOffset = match.end - 1;
      final rest = source.substring(quoteOffset + 1);
      final closing = rest.indexOf(match[2]!);
      final literal = closing < 0 ? rest : rest.substring(0, closing);
      // Only flag literals with letters that are not pure interpolation, e.g. '$a $b'.
      final withoutInterpolation = literal.replaceAll(RegExp(r'\$\{[^}]*\}|\$\w+'), '');
      if (!RegExp('[A-Za-zऀ-ॿ]').hasMatch(withoutInterpolation)) continue;
      final line = '\n'.allMatches(source.substring(0, quoteOffset)).length;
      final context = [lines[line], if (line > 0) lines[line - 1], if (line > 1) lines[line - 2]];
      if (context.any((l) => l.contains('l10n-ignore'))) continue;
      problems.add('${file.path}:${line + 1}: hard-coded UI text "$literal"');
    }
  }
  return problems;
}
