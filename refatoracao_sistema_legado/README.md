# Projeto de Refatoração de Sistema Legado com IA

## Visão Geral Técnica
Este projeto consiste na modernização de um sistema monolítico legado desenvolvido em Objective-C, convertendo-o em uma arquitetura modular, coesa e escalável orientada pelo Princípio de Responsabilidade Única (SRP) e pelo Princípio Aberto/Fechado (OCP).

## Arquitetura do Projeto
A organização de diretórios segue rigorosamente a especificação:
- `/src/domain`: Contém as entidades de negócio (`Order`), lógica de precificação (`PricingService`) e políticas (`ApprovalPolicy`).
- `/src/application`: Orquestrador do fluxo operacional (`OrderProcessor`).
- `/src/infrastructure`: Responsável pela persistência de dados (`CsvExporter`).
- `/src/tests`: Suíte de testes unitários.

## Instruções de Execução
Para compilar: clang -framework Foundation main.m src/domain/Order.m src/domain/PricingService.m src/domain/ApprovalPolicy.m src/infrastructure/CsvExporter.m src/application/OrderProcessor.m src/tests/OrderTests.m -o app
Para executar: ./app
