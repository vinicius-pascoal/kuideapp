import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_fields.dart';
import '../../../shared/widgets/app_header.dart';

class _FaqItem {
  const _FaqItem({
    required this.question,
    required this.answer,
    required this.topic,
    this.route,
    this.routeLabel,
  });

  final String question;
  final String answer;
  final String topic;
  final String? route;
  final String? routeLabel;
}

const _faq = [
  _FaqItem(
    topic: 'Medicamentos',
    question: 'Como cadastro um remédio?',
    answer: 'Na tela inicial, toque em "Medicamentos" e depois em "Adicionar medicamento". '
        'Informe o nome, a dosagem, o horário e quantas unidades você tem em casa.',
    route: '/medications',
    routeLabel: 'Abrir medicamentos',
  ),
  _FaqItem(
    topic: 'Medicamentos',
    question: 'Como marco que já tomei o remédio?',
    answer: 'Na lista de medicamentos, toque no botão "Tomar" ao lado do remédio. '
        'Ele sai da lista "Ainda falta hoje" na tela inicial.',
    route: '/medications',
    routeLabel: 'Abrir medicamentos',
  ),
  _FaqItem(
    topic: 'Compromissos',
    question: 'Como agendo uma consulta ou exame?',
    answer: 'Abra "Compromissos" e toque em "Adicionar". Escolha o tipo, o local, a data e o horário. '
        'Só é possível agendar para hoje ou datas futuras.',
    route: '/appointments',
    routeLabel: 'Abrir compromissos',
  ),
  _FaqItem(
    topic: 'Saúde',
    question: 'Como registro minha pressão, glicemia ou peso?',
    answer: 'Abra a aba "Saúde", escolha a medida no topo e toque em "Adicionar registro". '
        'A pressão é digitada como máxima/mínima, por exemplo 120/80.',
    route: '/health',
    routeLabel: 'Abrir saúde',
  ),
  _FaqItem(
    topic: 'Saúde',
    question: 'Por que meu valor de saúde não foi aceito?',
    answer: 'O app confere se o valor está dentro de uma faixa possível para evitar erros de digitação: '
        'peso entre 20 e 300 kg, glicemia entre 20 e 600 mg/dL e pressão máxima entre 70 e 250 '
        'com mínima entre 40 e 150. A mensagem embaixo do campo explica o que corrigir.',
  ),
  _FaqItem(
    topic: 'Emergência',
    question: 'Como uso o botão de emergência (SOS)?',
    answer: 'Toque no botão SOS para ver seus contatos de emergência e sua ficha de saúde. '
        'Neste protótipo as ligações são apenas simuladas: nenhuma chamada real é feita.',
    route: '/emergency',
    routeLabel: 'Abrir emergência',
  ),
  _FaqItem(
    topic: 'Contatos',
    question: 'Como adiciono um contato de confiança?',
    answer: 'Abra "Contatos" e toque em "Adicionar contato". Ative "Mostrar na Home" para vê-lo na tela inicial.',
    route: '/contacts',
    routeLabel: 'Abrir contatos',
  ),
  _FaqItem(
    topic: 'Rotina',
    question: 'Onde vejo tudo o que tenho para fazer hoje?',
    answer: 'A aba "Rotina" reúne remédios, tarefas e compromissos do dia. '
        'A tela inicial também mostra o que ainda falta.',
    route: '/routine',
    routeLabel: 'Abrir rotina',
  ),
  _FaqItem(
    topic: 'Conta',
    question: 'Como altero meu nome ou e-mail?',
    answer: 'Na aba "Perfil", toque em "Editar dados", altere as informações e salve.',
    route: '/profile',
    routeLabel: 'Abrir perfil',
  ),
  _FaqItem(
    topic: 'Conta',
    question: 'Meus dados ficam salvos onde?',
    answer: 'Este protótipo usa apenas dados locais de demonstração. '
        'Nenhuma informação de saúde é enviada para fora do aparelho.',
  ),
];

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  var _query = '';

  List<_FaqItem> get _filtered {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return _faq;
    return _faq
        .where((item) =>
            item.question.toLowerCase().contains(query) ||
            item.answer.toLowerCase().contains(query) ||
            item.topic.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            AppHeader(title: 'Ajuda e perguntas frequentes', onBack: () => context.pop()),
            const SizedBox(height: AppSpacing.md),
            AppSearchField(hint: 'Buscar dúvida', onChanged: (value) => setState(() => _query = value)),
            const SizedBox(height: AppSpacing.md),
            if (items.isEmpty)
              const Padding(
                padding: EdgeInsets.all(AppSpacing.md),
                child: Text('Nenhuma pergunta encontrada. Tente outra palavra.'),
              ),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: AppCard(
                  tint: false,
                  padding: EdgeInsets.zero,
                  child: ExpansionTile(
                    shape: const Border(),
                    collapsedShape: const Border(),
                    leading: const Icon(Icons.help_outline, color: AppColors.wine),
                    title: Text(item.question, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(item.topic),
                    childrenPadding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.answer),
                      if (item.route != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        TextButton.icon(
                          onPressed: () => _open(item.route!),
                          icon: const Icon(Icons.arrow_forward),
                          label: Text(item.routeLabel ?? 'Abrir'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Abas principais usam go (troca de aba); as demais telas são empilhadas.
  void _open(String route) {
    const tabs = {'/home', '/health', '/routine', '/profile'};
    if (tabs.contains(route)) {
      context.go(route);
    } else {
      context.push(route);
    }
  }
}
