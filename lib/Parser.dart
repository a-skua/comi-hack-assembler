final cInstruction = RegExp(
  r'^(?:(?<dest>[ADM]{1,3})=)?'
  r'(?<comp>0|-?1|[-!]?[ADM]|[ADM][+-]1|D[-+&|][AM]|[AM]-D)'
  r'(?:;(?<jump>J(?:GT|EQ|GE|LT|NE|LE|MP)))?$',
);

class Parser {
  // constructor
  final List<String> _lines;
  int _index = -1;
  Parser(this._lines);

  // 現在のLineを取得するgetter
  String get _line => _lines[_index];

  // hasMoreLines
  bool hasMoreLines() {
    // 受け取った行数未満であること
    return _index < this._lines.length - 1;
  }

  // advance
  void advance() {
    // index+1
    _index = _index + 1;
  }

  InstructionType instructionType() {
    switch (_line.substring(0, 1)) {
      case '@':
        return InstructionType.A;
      case '(':
        return InstructionType.L;
      default:
        return InstructionType.C;
    }
  }

  // symbol
  // (xxx) -> xxx
  // @xxx -> xxx
  // @999 -> 999
  String symbol() {
    switch (instructionType()) {
      case InstructionType.A:
        return _line.substring(1);
      case InstructionType.L:
        return _line.substring(1, _line.length - 1);
      default:
        throw 'error! this method use only InstructionType.A or InstructionType.L!';
    }
  }

  // dest
  String dest() {
    switch (instructionType()) {
      case InstructionType.C:
        final m = cInstruction.firstMatch(_line);
        return m?.namedGroup('dest') ?? '';
      default:
        return '';
    }
  }

  // comp
  String comp() {
    switch (instructionType()) {
      case InstructionType.C:
        final m = cInstruction.firstMatch(_line);
        return m?.namedGroup('comp') ?? '';
      default:
        return '';
    }
  }

  // jump
  String jump() {
    switch (instructionType()) {
      case InstructionType.C:
        final m = cInstruction.firstMatch(_line);
        return m?.namedGroup('jump') ?? '';
      default:
        return '';
    }
  }
}

// instructionType
enum InstructionType {
  A, // A命令
  C, // C命令
  L, // ラベル
}
