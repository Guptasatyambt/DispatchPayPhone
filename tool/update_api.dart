// Refreshes the committed OpenAPI spec from a running backend and regenerates
// the API client.
//
//   dart run tool/update_api.dart                     # fetch from localhost, regenerate
//   dart run tool/update_api.dart --url <spec-url>    # fetch from another backend
//   dart run tool/update_api.dart --no-fetch          # regenerate from api/openapi.json only
//
// The spec is pretty-printed with sorted keys so diffs show real contract changes.
// The generator reads a derived copy (api/openapi.generator.json) in which
// calendar dates (format: date) are plain strings: generated as DateTime they
// would be read as local-midnight instants and sent back as full timestamps,
// which the backend's LocalDate fields refuse. The app wraps them in LocalDate.
import 'dart:convert';
import 'dart:io';

const _defaultUrl = 'http://localhost:8080/v3/api-docs';
const _specPath = 'api/openapi.json';
const _generatorSpecPath = 'api/openapi.generator.json';

Future<void> main(List<String> args) async {
  final fetch = !args.contains('--no-fetch');
  final urlIndex = args.indexOf('--url');
  final url = urlIndex >= 0 && urlIndex + 1 < args.length ? args[urlIndex + 1] : _defaultUrl;

  if (fetch) {
    stdout.writeln('Fetching $url');
    final client = HttpClient();
    try {
      final response = await (await client.getUrl(Uri.parse(url))).close();
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode != 200) {
        stderr.writeln('Spec request failed: HTTP ${response.statusCode}');
        exit(1);
      }
      final spec = _sorted(jsonDecode(body));
      File(_specPath)
        ..createSync(recursive: true)
        ..writeAsStringSync('${const JsonEncoder.withIndent('  ').convert(spec)}\n');
      stdout.writeln('Wrote $_specPath');
    } on SocketException catch (e) {
      stderr.writeln('Backend not reachable at $url (${e.message}). Start it or pass --no-fetch.');
      exit(1);
    } finally {
      client.close();
    }
  }

  final source = jsonDecode(File(_specPath).readAsStringSync());
  File(
    _generatorSpecPath,
  ).writeAsStringSync('${const JsonEncoder.withIndent('  ').convert(_withPlainDates(source))}\n');
  stdout.writeln('Wrote $_generatorSpecPath');

  final generatedDir = Directory('lib/core/api/generated');
  if (generatedDir.existsSync()) generatedDir.deleteSync(recursive: true);

  await _run('dart', ['run', 'swagger_parser']);
  await _run('dart', ['run', 'build_runner', 'build']);
}

Object? _sorted(Object? value) => switch (value) {
  final Map<String, Object?> map => {for (final key in map.keys.toList()..sort()) key: _sorted(map[key])},
  final List<Object?> list => list.map(_sorted).toList(),
  _ => value,
};

Object? _withPlainDates(Object? value) => switch (value) {
  final Map<String, Object?> map => {
    for (final MapEntry(:key, value: child) in map.entries)
      if (!(key == 'format' && child == 'date' && map['type'] == 'string'))
        key: key == 'description' && map['format'] == 'date' && map['type'] == 'string'
            ? '$child (calendar date, yyyy-MM-dd)'
            : _withPlainDates(child),
  },
  final List<Object?> list => list.map(_withPlainDates).toList(),
  _ => value,
};

Future<void> _run(String executable, List<String> arguments) async {
  stdout.writeln('\n> $executable ${arguments.join(' ')}');
  final process = await Process.start(
    executable,
    arguments,
    mode: ProcessStartMode.inheritStdio,
    runInShell: Platform.isWindows,
  );
  final code = await process.exitCode;
  if (code != 0) {
    stderr.writeln('$executable ${arguments.first} failed with exit code $code');
    exit(code);
  }
}
