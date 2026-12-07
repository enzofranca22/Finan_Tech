
import 'dart:io';

import 'package:finan_tech/models/movimentacao.dart';
import 'package:finan_tech/services/gerenciador_financeiro.dart';

// Formatar valores em reais
String formatarMoeda(double valor) {
  return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
}

// Receber texto do usuário
String lerTexto(String mensagem) {
  stdout.write(mensagem);
  return stdin.readLineSync() ?? '';
}

// Exibir movimentações
void exibirMovimentacoes(List<Movimentacao> movimentacoes) {
  if (movimentacoes.isEmpty) {
    print('\nNenhuma movimentação encontrada.');
    return;
  }

  for (var movimentacao in movimentacoes) {
    print('\n--------------------------------');
    print('ID: ${movimentacao.id}');
    print('Descrição: ${movimentacao.descricao}');
    print('Valor: ${formatarMoeda(movimentacao.valor)}');
    print('Tipo: ${movimentacao.tipo}');
    print('Categoria: ${movimentacao.categoria}');
  }

  print('--------------------------------');
}

// Cadastro de movimentações
void cadastrarMovimentacao(GerenciadorFinanceiro gerenciador) {
  print('\n--- NOVA MOVIMENTAÇÃO ---');

  try {
    String descricao = lerTexto('Descrição: ').trim();

    double? valor = double.tryParse(
      lerTexto('Valor: ').replaceAll(',', '.').trim(),
    );

    String tipo = lerTexto('Tipo (receita/despesa): ')
        .trim()
        .toLowerCase();

    String categoria = lerTexto('Categoria: ').trim();

    if (descricao.isEmpty || categoria.isEmpty) {
      throw FormatException('Descrição e categoria são obrigatórias.');
    }

    if (valor == null || !valor.isFinite || valor <= 0) {
      throw FormatException('Informe um valor numérico positivo.');
    }

    if (tipo != 'receita' && tipo != 'despesa') {
      throw FormatException('O tipo deve ser receita ou despesa.');
    }

    gerenciador.adicionarMovimentacao(
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );

    print('\nMovimentação cadastrada com sucesso!');
  } on FormatException catch (erro) {
    print('\nErro nos dados informados: ${erro.message}');
  } on ArgumentError catch (erro) {
    print('\nDados inválidos: ${erro.message}');
  } catch (erro) {
    print('\nOcorreu um erro inesperado: $erro');
  }
}

// Listagem de movimentações
void listarMovimentacoes(GerenciadorFinanceiro gerenciador) {
  print('\n--- MOVIMENTAÇÕES CADASTRADAS ---');

  exibirMovimentacoes(gerenciador.listarMovimentacoes());
}

// Remoção de movimentações
void removerMovimentacao(GerenciadorFinanceiro gerenciador) {
  print('\n--- REMOVER MOVIMENTAÇÃO ---');

  try {
    int? id = int.tryParse(lerTexto('Digite o ID da movimentação: '));

    if (id == null || id <= 0) {
      throw FormatException('Informe um ID numérico positivo.');
    }

    bool removida = gerenciador.removerMovimentacao(id);

    if (removida) {
      print('\nMovimentação removida com sucesso!');
    } else {
      print('\nNenhuma movimentação encontrada com esse ID.');
    }
  } on FormatException catch (erro) {
    print('\nErro: ${erro.message}');
  } catch (erro) {
    print('\nOcorreu um erro inesperado: $erro');
  }
}

// Filtro de movimentações
void filtrarMovimentacoes(GerenciadorFinanceiro gerenciador) {
  print('\n--- FILTRAR MOVIMENTAÇÕES ---');
  print('1 - Receitas');
  print('2 - Despesas');

  try {
    int? opcao = int.tryParse(lerTexto('Escolha uma opção: '));

    String tipo;

    if (opcao == 1) {
      tipo = 'receita';
    } else if (opcao == 2) {
      tipo = 'despesa';
    } else {
      throw FormatException('Selecione uma opção válida.');
    }

    final resultado = gerenciador.filtrarPorTipo(tipo);

    print('\n--- RESULTADO DO FILTRO ---');
    exibirMovimentacoes(resultado);
  } on FormatException catch (erro) {
    print('\nErro: ${erro.message}');
  } catch (erro) {
    print('\nOcorreu um erro inesperado: $erro');
  }
}

// Resumo financeiro assíncrono
Future<void> mostrarResumo(GerenciadorFinanceiro gerenciador) async {
  print('\nCalculando resumo financeiro...');

  await Future.delayed(Duration(seconds: 2));

  double receitas = gerenciador.calcularReceitas();
  double despesas = gerenciador.calcularDespesas();
  double saldo = gerenciador.calcularSaldo();

  print('\n========== RESUMO FINANCEIRO ==========');
  print('Total de receitas: ${formatarMoeda(receitas)}');
  print('Total de despesas: ${formatarMoeda(despesas)}');
  print('Saldo atual: ${formatarMoeda(saldo)}');
  print('=======================================');
}

// Despesas por categoria
void mostrarDespesasPorCategoria(GerenciadorFinanceiro gerenciador) {
  print('\n--- DESPESAS POR CATEGORIA ---');

  final despesas = gerenciador.despesasPorCategoria();

  if (despesas.isEmpty) {
    print('Nenhuma despesa cadastrada.');
    return;
  }

  despesas.forEach((categoria, valor) {
    print('$categoria: ${formatarMoeda(valor)}');
  });
}

// Menu principal
Future<void> main() async {
  final gerenciador = GerenciadorFinanceiro();

  int opcao = 0;

  while (opcao != 7) {
    print('\n================================');
    print('          FINANTECH');
    print('     Gerenciador Financeiro');
    print('================================');
    print('1 - Adicionar movimentação');
    print('2 - Listar movimentações');
    print('3 - Remover movimentação');
    print('4 - Filtrar movimentações');
    print('5 - Resumo financeiro');
    print('6 - Despesas por categoria');
    print('7 - Sair');
    print('================================');

    try {
      opcao = int.tryParse(lerTexto('Escolha uma opção: ')) ?? 0;

      switch (opcao) {
        case 1:
          cadastrarMovimentacao(gerenciador);
          break;

        case 2:
          listarMovimentacoes(gerenciador);
          break;

        case 3:
          removerMovimentacao(gerenciador);
          break;

        case 4:
          filtrarMovimentacoes(gerenciador);
          break;

        case 5:
          await mostrarResumo(gerenciador);
          break;

        case 6:
          mostrarDespesasPorCategoria(gerenciador);
          break;

        case 7:
          print('\nObrigado por utilizar o FinanTech!');
          break;

        default:
          print('\nOpção inválida. Tente novamente.');
      }
    } catch (erro) {
      print('\nOcorreu um erro inesperado: $erro');
    }
  }
}
