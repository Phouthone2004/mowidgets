import 'dart:io';

const softLimit = 500;
const hardLimit = 800;

void main() {
  final root = Directory.current;
  final lib = Directory('${root.path}${Platform.pathSeparator}lib');
  if (!lib.existsSync()) {
    stderr.writeln('Run this command from the package root.');
    exitCode = 2;
    return;
  }

  final warnings = <String>[];
  final failures = <String>[];
  final dartFiles = lib
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'));

  for (final file in dartFiles) {
    final relative = file.path.substring(root.path.length + 1);
    final lines = file.readAsLinesSync().length;
    if (lines > hardLimit) {
      failures.add('$relative: $lines lines (hard limit: $hardLimit)');
    } else if (lines > softLimit) {
      warnings.add('$relative: $lines lines (soft limit: $softLimit)');
    }
  }

  for (final warning in warnings) {
    stdout.writeln('WARNING $warning');
  }
  for (final failure in failures) {
    stderr.writeln('ERROR $failure');
  }

  if (failures.isNotEmpty) {
    exitCode = 1;
  } else {
    stdout.writeln('Architecture check passed.');
  }
}
