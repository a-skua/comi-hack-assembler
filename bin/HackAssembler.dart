import 'dart:io';

import 'package:HackAssembler/Code.dart';
import 'package:HackAssembler/Parser.dart';

void main(List<String> arguments) async {
  // print('Hello, $arguments!'); // Change this line
  final f = File(arguments[0]);
  RegExp exp = RegExp(r'(?<File>.*)\.asm$');
  final match = exp.firstMatch(arguments[0])!;
  final lines = await f.readAsLines();
  print(lines);
  final p = Parser(lines);
  final c = Code();
  final codes = <String>[];
  while (p.hasMoreLines()) {
    p.advance();
    switch (p.instructionType()) {
      case InstructionType.A:
        final n = int.parse(p.symbol());
        final s = n.toRadixString(2);
        codes.add(s.padLeft(16, '0'));
        break;
      case InstructionType.C:
        final comp = c.comp(p.comp());
        final dest = c.dest(p.dest());
        final jump = c.jump(p.jump());
        codes.add('111$comp$dest$jump');
        break;
      case InstructionType.L:
        break; //TODO Lの場合は何もしない
    }
  }
  print(codes);
  final name = match.namedGroup('File');
  final hack = File('$name.hack').openWrite();
  hack.done.ignore();
  try {
    // If one of these isn't awaited, then errors will pass silently!
    hack.writeAll(codes, '\n');
    await hack.flush();
    await hack.close();
  } on FileSystemException catch (e) {
    print('Error writing file: $e');
  }
}
