import 'package:ai_app/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  static const String routeName = 'home';

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final TextEditingController _controller;
  String question = '';

  @override
  void initState() {
    super.initState();
    _controller = .new();
    _controller.addListener(_updateQuestion);
  }

  @override
  void dispose() {
    _controller.removeListener(_updateQuestion);
    _controller.dispose();
    super.dispose();
  }

  void _updateQuestion() {
    setState(() {
      question = _controller.text.trim();
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: Padding(
        padding: const .all(16),
        child: Column(
          children: [
            TextField(
              onTapOutside: (_) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              controller: _controller,
              decoration: .new(
                hint: Text(l10n.questionHint),
                label: Text(l10n.questionLabel),
              ),
              minLines: 1,
              maxLines: 10,
              textCapitalization: .sentences,
            ),
            const Gap(24),
            const Spacer(),
            Text(
              l10n.answerPlaceholder,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const Spacer(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: question.isEmpty
            ? null
            : () {
                debugPrint("this is empty");
              },
        tooltip: l10n.generateAnswerTooltip,
        child: const Icon(Icons.upload),
      ),
    );
  }
}
