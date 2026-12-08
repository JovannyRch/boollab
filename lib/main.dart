import 'dart:async';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'ads.dart';
import 'app_error.dart';
import 'boolean_solver.dart';
import 'base_calculator_screen.dart';
import 'circuit_screen.dart';
import 'history.dart';
import 'history_screen.dart';
import 'karnaugh_screen.dart';
import 'learn_screen.dart';
import 'localization.dart';
import 'pro.dart';
import 'pro_screen.dart';
import 'simulator_screen.dart';
import 'truth_table_screen.dart';
import 'result_screen.dart';

/// Política de privacidad publicada en el sitio de JovaSoft.
final privacyPolicyUrl = Uri.parse(
  'https://jovasoft.vercel.app/politicas/boollab',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  History.instance.load();
  LocaleController.instance.load();
  // Solo lo local se espera: así un usuario Pro nunca ve un anuncio.
  await Pro.instance.loadCached();
  runApp(const BooleanApp());
  // Consentimiento, AdMob y Google Play pueden tardar o fallar sin red.
  unawaited(Ads.start());
  unawaited(Pro.instance.connect());
}

class BooleanApp extends StatelessWidget {
  const BooleanApp({super.key, this.home = const HomeScreen()});

  /// Pantalla inicial; se cambia en pruebas y vistas previas.
  final Widget home;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF111111);
    const canvas = Color(0xFFFFFFFF);

    return ValueListenableBuilder<Locale?>(
      valueListenable: LocaleController.instance,
      builder: (context, locale, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => context.l.appTitle,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: canvas,
          colorScheme: ColorScheme.fromSeed(
            seedColor: ink,
            primary: ink,
            surface: canvas,
            // Acento azul de la marca para chips, segmentos y botones tonales.
            secondaryContainer: const Color(0xFFE6EFFE),
            onSecondaryContainer: const Color(0xFF1D4ED8),
          ),
          textTheme: const TextTheme(
            headlineLarge: TextStyle(
              fontSize: 36,
              height: 1.08,
              fontWeight: FontWeight.w600,
              letterSpacing: -1.2,
              color: ink,
            ),
            titleLarge: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
            ),
            titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            bodyLarge: TextStyle(
              fontSize: 16,
              height: 1.5,
              color: Color(0xFF374151),
            ),
            bodyMedium: TextStyle(
              fontSize: 14,
              height: 1.45,
              color: Color(0xFF5F6670),
            ),
            labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              minimumSize: const Size(48, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: canvas,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: ink, width: 1.5),
            ),
          ),
        ),
        home: home,
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _expression = TextEditingController();
  Object? _error;

  static List<_Tool> _tools(AppLocalizations l) => [
    _Tool(l.toolSimplify, l.toolSimplifyDesc, Icons.auto_awesome_outlined),
    _Tool(l.toolKarnaugh, l.toolKarnaughDesc, Icons.grid_view_rounded),
    _Tool(l.toolTruthTable, l.toolTruthTableDesc, Icons.table_chart_outlined),
    _Tool(l.toolCircuits, l.toolCircuitsDesc, Icons.account_tree_outlined),
    _Tool(l.toolSimulator, l.toolSimulatorDesc, Icons.developer_board_outlined),
    _Tool(l.toolNumbers, l.toolNumbersDesc, Icons.calculate_outlined),
    _Tool(l.toolLearn, l.toolLearnDesc, Icons.school_outlined),
  ];

  @override
  void dispose() {
    _expression.dispose();
    super.dispose();
  }

  void _open(Widget screen) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => screen));

  void _openCircuit() {
    final solution = _readSolution();
    if (solution == null) return;
    _open(CircuitScreen(source: solution.input));
  }

  void _onTool(int index) => switch (index) {
    0 => _solve(),
    1 => _openKarnaugh(),
    2 => _open(TruthTableScreen(initial: _expression.text.trim())),
    3 => _openCircuit(),
    4 => _open(const SimulatorScreen()),
    5 => _open(const BaseCalculatorScreen()),
    _ => _open(const LearnScreen()),
  };

  BooleanSolution? _readSolution({bool forKarnaugh = false}) {
    try {
      final solution = BooleanSolver.solve(_expression.text);
      if (forKarnaugh && solution.variables.length < 2) {
        throw const AppError(AppErrorCode.mapVariables);
      }
      setState(() => _error = null);
      return solution;
    } on FormatException catch (error) {
      setState(() => _error = error);
      return null;
    }
  }

  void _solve() {
    final solution = _readSolution();
    if (solution == null) return;
    History.instance.add(_expression.text.trim(), solution.simplified);
    _openResult(ResultScreen(solution: solution));
  }

  /// Abre un resultado y, al volver, deja que corresponda un intersticial.
  Future<void> _openResult(Widget screen) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => screen));
    Ads.resultClosed();
  }

  Future<void> _openLink(Uri url) async {
    final messenger = ScaffoldMessenger.of(context);
    final error = context.l.linkError;
    final opened = await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    ).catchError((Object _) => false);
    if (!opened) messenger.showSnackBar(SnackBar(content: Text(error)));
  }

  Future<void> _openKarnaugh() async {
    if (_expression.text.trim().isEmpty) {
      final count = await showModalBottomSheet<int>(
        context: context,
        builder: (context) => SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    context.l.emptyMapTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    context.l.emptyMapBody,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  for (final variables in [2, 3, 4, 5]) ...[
                    FilledButton.tonal(
                      onPressed: () => Navigator.pop(context, variables),
                      child: Text(context.l.variablesCount(variables)),
                    ),
                    if (variables != 5) const SizedBox(height: 8),
                  ],
                ],
              ),
            ),
          ),
        ),
      );
      if (!mounted || count == null) return;
      final solution = BooleanSolver.fromMinterms(
        variables: 'ABCDE'.substring(0, count).split(''),
        minterms: const [],
      );
      await _openResult(KarnaughScreen(solution: solution));
      return;
    }

    final solution = _readSolution(forKarnaugh: true);
    if (solution == null) return;
    await _openResult(KarnaughScreen(solution: solution));
  }

  Future<void> _chooseLanguage() async {
    final current = LocaleController.instance.value?.languageCode;
    final picked = await showDialog<String>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(context.l.language),
        children: [
          RadioGroup<String>(
            groupValue: current ?? '',
            onChanged: (value) => Navigator.pop(context, value),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (code, name) in [
                  ('', context.l.languageSystem),
                  for (final entry in LocaleController.names.entries)
                    (entry.key, entry.value),
                ])
                  RadioListTile<String>(value: code, title: Text(name)),
              ],
            ),
          ),
        ],
      ),
    );
    if (picked == null) return;
    await LocaleController.instance.set(picked.isEmpty ? null : picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 20,
        title: Row(
          children: [
            const _Mark(),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                context.l.appTitle,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: context.l.language,
            onPressed: _chooseLanguage,
            icon: const Icon(Icons.translate_rounded),
          ),
          IconButton(
            tooltip: context.l.history,
            onPressed: () async {
              final picked = await Navigator.of(context).push<String>(
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
              if (picked != null) _expression.text = picked;
            },
            icon: const Icon(Icons.history_rounded),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: Ads.privacyOptionsRequired,
            builder: (context, adPrivacy, _) => PopupMenuButton<String>(
              tooltip: context.l.moreOptions,
              icon: const Icon(Icons.more_vert_rounded),
              onSelected: (value) => switch (value) {
                'pro' => _open(const ProScreen()),
                'privacy' => _openLink(privacyPolicyUrl),
                _ => Ads.showPrivacyOptions(),
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'pro',
                  child: ListTile(
                    leading: const Icon(Icons.workspace_premium_outlined),
                    title: Text(context.l.pro),
                  ),
                ),
                PopupMenuItem(
                  value: 'privacy',
                  child: ListTile(
                    leading: const Icon(Icons.policy_outlined),
                    title: Text(context.l.privacyPolicy),
                  ),
                ),
                if (adPrivacy)
                  PopupMenuItem(
                    value: 'adPrivacy',
                    child: ListTile(
                      leading: const Icon(Icons.privacy_tip_outlined),
                      title: Text(context.l.adPrivacy),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      bottomNavigationBar: const AdBanner(),
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
              sliver: SliverList.list(
                children: [
                  Text(
                    context.l.homeHeadline,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    context.l.homeIntro,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: _expression,
                          textCapitalization: TextCapitalization.characters,
                          decoration:
                              InputDecoration(
                                labelText: context.l.expressionLabel,
                                hintText: 'A·B + ¬C',
                                prefixText: 'f =  ',
                              ).copyWith(
                                errorText: _error == null
                                    ? null
                                    : errorText(context.l, _error!),
                              ),
                          textInputAction: TextInputAction.done,
                          onChanged: (_) {
                            if (_error != null) setState(() => _error = null);
                          },
                          onSubmitted: (_) => _solve(),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          children:
                              {
                                    '¬': context.l.opNegation,
                                    '·': 'AND',
                                    '+': 'OR',
                                    '⊕': 'XOR',
                                    '(': context.l.opOpenParen,
                                    ')': context.l.opCloseParen,
                                  }.entries
                                  .map(
                                    (operator) => Semantics(
                                      label: operator.value,
                                      button: true,
                                      excludeSemantics: true,
                                      child: ActionChip(
                                        label: Text(operator.key),
                                        onPressed: () {
                                          final value = _expression.value;
                                          final start = value.selection.isValid
                                              ? value.selection.start
                                              : value.text.length;
                                          final end = value.selection.isValid
                                              ? value.selection.end
                                              : value.text.length;
                                          final next = value.text.replaceRange(
                                            start,
                                            end,
                                            operator.key,
                                          );
                                          _expression.value = TextEditingValue(
                                            text: next,
                                            selection: TextSelection.collapsed(
                                              offset:
                                                  start + operator.key.length,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  )
                                  .toList(),
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: _solve,
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: Text(context.l.solveStepByStep),
                        ),
                      ],
                    ),
                  ),
                  ListenableBuilder(
                    listenable: History.instance,
                    builder: (context, _) {
                      final recent = History.instance.entries.take(3).toList();
                      if (recent.isEmpty) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l.recent,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 6),
                            for (final entry in recent)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                leading: const Icon(Icons.history_rounded),
                                title: Text(entry.expression),
                                subtitle: Text('= ${entry.result}'),
                                onTap: () =>
                                    _expression.text = entry.expression,
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),
                  Text(
                    context.l.tools,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    context.l.toolsIntro,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              sliver: SliverList.separated(
                itemCount: _tools(context.l).length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) => _ToolTile(
                  tool: _tools(context.l)[index],
                  onTap: () => _onTool(index),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Mark extends StatelessWidget {
  const _Mark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.schema_rounded, color: Colors.white, size: 21),
    );
  }
}

class _ToolTile extends StatelessWidget {
  const _ToolTile({required this.tool, required this.onTap});

  final _Tool tool;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF5F5F5),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF3B82F6).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  tool.icon,
                  color: const Color(0xFF3B82F6),
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tool.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      tool.subtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded, color: Color(0xFF5F6670)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tool {
  const _Tool(this.title, this.subtitle, this.icon);

  final String title;
  final String subtitle;
  final IconData icon;
}
