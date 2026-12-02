class Code {
  String comp(String comp) => switch (comp) {
    '0' => '0101010',
    '1' => '0111111',
    '-1' => '0111010',
    'D' => '0001100',
    'A' => '0110000',
    'M' => '1110000',
    '!D' => '0001101',
    '!A' => '0110001',
    '!M' => '1110001',
    '-D' => '0001111',
    '-A' => '0110011',
    '-M' => '1110011',
    'D+1' => '0011111',
    'A+1' => '0110111',
    'M+1' => '1110111',
    'D-1' => '0001110',
    'A-1' => '0110010',
    'M-1' => '1110010',
    'D+A' => '0000010',
    'D+M' => '1000010',
    'D-A' => '0010011',
    'D-M' => '1010011',
    'A-D' => '0000111',
    'M-D' => '1000111',
    'D&A' => '0000000',
    'D&M' => '1000000',
    'D|A' => '0010101',
    'D|M' => '1010101',
    _ => '0101010',
  };

  String dest(String dest) {
    final a = dest.contains('A') ? '1' : '0';
    final d = dest.contains('D') ? '1' : '0';
    final m = dest.contains('M') ? '1' : '0';

    return '$a$d$m';
  }

  String jump(String jump) {
    switch (jump) {
      case '':
        return '000';
      case 'JGT':
        return '001';
      case 'JEQ':
        return '010';
      case 'JGE':
        return '011';
      case 'JLT':
        return '100';
      case 'JNE':
        return '101';
      case 'JLE':
        return '110';
      case 'JMP':
        return '111';
      default:
        return '000';
    }
  }
}
