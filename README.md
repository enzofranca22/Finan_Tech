
# FinanTech 💰

### Gerenciador Financeiro Pessoal

## 📌 Sobre o projeto

O FinanTech é um sistema de gerenciamento financeiro desenvolvido em Dart, com execução pelo terminal, que permite registrar e organizar movimentações financeiras de maneira simples e prática.

## 🎯 Objetivo

Facilitar o controle financeiro por meio do registro de receitas e despesas, permitindo acompanhar os valores movimentados e visualizar um resumo da situação financeira.

## ⚙️ Funcionalidades

- **Cadastro de movimentações:** registro de receitas e despesas com descrição, valor, tipo e categoria.
- **Listagem:** visualização das movimentações cadastradas.
- **Remoção:** exclusão de movimentações por meio de seus identificadores.
- **Filtros:** consulta de movimentações por tipo, entre receitas e despesas.
- **Resumo financeiro:** cálculo do total de receitas, despesas e saldo disponível.
- **Despesas por categoria:** agrupamento dos gastos para facilitar a análise financeira.
- **Validação de dados:** verificação de informações inválidas, campos vazios e valores incorretos.
- **Tratamento de exceções:** utilização de mecanismos para lidar com erros durante a execução.

## 🛠️ Tecnologias e conceitos utilizados

- **Dart:** linguagem de programação utilizada no desenvolvimento.
- **Programação Orientada a Objetos (POO):** organização do código por meio de classes e objetos.
- **List:** armazenamento das movimentações financeiras.
- **Map:** agrupamento das despesas por categoria.
- **Funções:** divisão das funcionalidades em operações independentes.
- **Estruturas condicionais e de repetição:** controle do fluxo de execução.
- **Future, async e await:** implementação de operações assíncronas.
- **Try, catch e throw:** tratamento e lançamento de exceções.

## 📂 Estrutura do projeto

```text
finan_tech/
│
├── bin/
│   └── finan_tech.dart
│
├── lib/
│   ├── models/
│   │   └── movimentacao.dart
│   │
│   └── services/
│       └── gerenciador_financeiro.dart
│
├── pubspec.yaml
│
└── README.md
```

## ▶️ Como executar o projeto

### Pré-requisitos

- Ter o Dart SDK instalado.
- Ter um terminal ou editor de código, como o Visual Studio Code.

### Executando

1. Clone este repositório:

```bash
git clone URL_DO_REPOSITORIO
```

2. Entre na pasta do projeto:

```bash
cd finan_tech
```

3. Execute o programa:

```bash
dart run
```

## 💾 Armazenamento de dados

O sistema utiliza uma lista em memória para armazenar as movimentações durante a execução.

Os dados não são persistidos em banco de dados ou arquivos. Portanto, as movimentações são perdidas quando o programa é encerrado.

## 🤖 Utilização de Inteligência Artificial

Utilizei a Inteligência Artificial como ferramenta de apoio durante o desenvolvimento do projeto, auxiliando na compreensão de conceitos de programação, organização e escrita de códigos extensos, identificação de possíveis melhorias e revisão de funcionalidades.

O código foi estudado, testado e adaptado durante o desenvolvimento, buscando compreender a finalidade de cada estrutura e recurso utilizado.

## 👨‍💻 Desenvolvedor

**Enzo Duarte Silva Franca**

Projeto desenvolvido individualmente como parte de um desafio de programação.

## 🎥 Vídeo

O vídeo abaixo apresenta o funcionamento prático do FinanTech, demonstrando suas funcionalidades e explicando os principais recursos utilizados no desenvolvimento.

**Vídeo de apresentação:** https://www.mediafire.com/file/qshjf6usgkxnvug/VID_20261207_152826.mp4/file

