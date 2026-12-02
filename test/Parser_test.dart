import 'package:HackAssembler/Parser.dart';
import 'package:test/test.dart';

void main() {
  test('Parser', () {
    final lines = [
      '@i',
      'M=1',
      '(LOOP)',
      '@1',
      '1',
      'D+1',
      'AM=1',
      'ADM=1',
      'D;JGT',
      '0;JMP',
    ];
    final p = new Parser(lines);
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.A);
    expect(p.symbol(), 'i');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.C);
    expect(p.dest(), 'M');
    expect(p.comp(), '1');
    expect(p.jump(), '');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.L);
    expect(p.symbol(), 'LOOP');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.A);
    expect(p.symbol(), '1');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.C);
    expect(p.dest(), '');
    expect(p.comp(), '1');
    expect(p.jump(), '');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.C);
    expect(p.dest(), '');
    expect(p.comp(), 'D+1');
    expect(p.jump(), '');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.C);
    expect(p.dest(), 'AM');
    expect(p.comp(), '1');
    expect(p.jump(), '');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.C);
    expect(p.dest(), 'ADM');
    expect(p.comp(), '1');
    expect(p.jump(), '');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.C);
    expect(p.dest(), '');
    expect(p.comp(), 'D');
    expect(p.jump(), 'JGT');
    expect(p.hasMoreLines(), true);
    p.advance();
    expect(p.instructionType(), InstructionType.C);
    expect(p.dest(), '');
    expect(p.comp(), '0');
    expect(p.jump(), 'JMP');
    expect(p.hasMoreLines(), false);
  });
}
