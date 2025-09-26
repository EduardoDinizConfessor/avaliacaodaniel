class Destination {
  final String id;
  final String nome;       // <- necessário
  final String imagem;     // <- necessário
  final int diaria;
  final int perPerson;

  const Destination({
    required this.id,
    required this.nome,
    required this.imagem,
    required this.diaria,
    required this.perPerson,
  });
}
