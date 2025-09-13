List<int> getAvailableMoves(List<String?> board) {
  return List.generate(board.length, (i) => i).where((i) => board[i] == null).toList();
}

String? checkWinner(List<String?> board, int size) {
  List<List<int>> lines = [];

  // Rows
  for (int i = 0; i < size; i++) {
    lines.add(List.generate(size, (j) => i * size + j));
  }

  // Columns
  for (int i = 0; i < size; i++) {
    lines.add(List.generate(size, (j) => j * size + i));
  }

  // Diagonals
  lines.add(List.generate(size, (i) => i * size + i));
  lines.add(List.generate(size, (i) => i * size + (size - 1 - i)));

  for (var line in lines) {
    String? first = board[line[0]];
    if (first != null && line.every((index) => board[index] == first)) {
      return first;
    }
  }

  return null;
}
