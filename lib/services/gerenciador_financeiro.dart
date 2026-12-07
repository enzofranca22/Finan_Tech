
import 'package:finan_tech/models/movimentacao.dart';

class GerenciadorFinanceiro {
  final List<Movimentacao> _movimentacoes = [];

  int _proximoId = 1;

  // Adicionar movimentação
  void adicionarMovimentacao({
    required String descricao,
    required double valor,
    required String tipo,
    required String categoria,
  }) {
    if (descricao.trim().isEmpty) {
      throw ArgumentError('A descrição não pode estar vazia.');
    }

    if (categoria.trim().isEmpty) {
      throw ArgumentError('A categoria não pode estar vazia.');
    }

    if (!valor.isFinite || valor <= 0) {
      throw ArgumentError('O valor deve ser positivo e válido.');
    }

    final tipoNormalizado = tipo.trim().toLowerCase();

    if (tipoNormalizado != 'receita' &&
        tipoNormalizado != 'despesa') {
      throw ArgumentError('O tipo deve ser receita ou despesa.');
    }

    final movimentacao = Movimentacao(
      id: _proximoId,
      descricao: descricao.trim(),
      valor: valor,
      tipo: tipoNormalizado,
      categoria: categoria.trim(),
    );

    _movimentacoes.add(movimentacao);
    _proximoId++;
  }

  // Listar movimentações
  List<Movimentacao> listarMovimentacoes() {
    return List.unmodifiable(_movimentacoes);
  }

  // Remover movimentação
  bool removerMovimentacao(int id) {
    final indice = _movimentacoes.indexWhere(
      (movimentacao) => movimentacao.id == id,
    );

    if (indice == -1) {
      return false;
    }

    _movimentacoes.removeAt(indice);
    return true;
  }

  // Filtrar movimentações por tipo
  List<Movimentacao> filtrarPorTipo(String tipo) {
    return _movimentacoes.where((movimentacao) {
      return movimentacao.tipo.toLowerCase() ==
          tipo.trim().toLowerCase();
    }).toList();
  }

  // Calcular total de receitas
  double calcularReceitas() {
    double total = 0;

    for (var movimentacao in _movimentacoes) {
      if (movimentacao.tipo == 'receita') {
        total += movimentacao.valor;
      }
    }

    return total;
  }

  // Calcular total de despesas
  double calcularDespesas() {
    double total = 0;

    for (var movimentacao in _movimentacoes) {
      if (movimentacao.tipo == 'despesa') {
        total += movimentacao.valor;
      }
    }

    return total;
  }

  // Calcular saldo
  double calcularSaldo() {
    return calcularReceitas() - calcularDespesas();
  }

  // Agrupar despesas por categoria
  Map<String, double> despesasPorCategoria() {
    final Map<String, double> resultado = {};

    for (var movimentacao in _movimentacoes) {
      if (movimentacao.tipo == 'despesa') {
        resultado[movimentacao.categoria] =
            (resultado[movimentacao.categoria] ?? 0) +
            movimentacao.valor;
      }
    }

    return resultado;
  }
}
