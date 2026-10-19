import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/presentation/explain/widgets/explain_sheet.dart';
import 'package:mindflow/l10n/l10n.dart';

/// An answer whose text can be selected across paragraphs, with "Explain"
/// in the selection menu: the selection is explained in the context of the
/// whole answer.
class ExplainableMarkdown extends StatefulWidget {
  const ExplainableMarkdown({
    required this.data,
    this.conversation,
    this.onAsk,
    super.key,
  });

  final String data;

  /// Where the answer belongs, for the level, interest and saved cards;
  /// `null` before it's saved.
  final Conversation? conversation;

  /// Asks a fuller question about the selection in the thread.
  final ValueChanged<String>? onAsk;

  @override
  State<ExplainableMarkdown> createState() => _ExplainableMarkdownState();
}

class _ExplainableMarkdownState extends State<ExplainableMarkdown> {
  /// The menu only gets the region: the text comes from here.
  String _selection = '';

  void _explain(SelectableRegionState region) {
    final String phrase = _selection;
    region
      ..hideToolbar()
      ..clearSelection();
    final Conversation? conversation = widget.conversation;
    unawaited(
      showExplainSheet(
        context,
        request: (
          phrase: phrase,
          passage: widget.data,
          conversationId: conversation?.id,
          level: conversation?.level,
          interest: conversation?.interest,
        ),
        onAsk: widget.onAsk,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      onSelectionChanged: (content) => _selection = content?.plainText ?? '',
      contextMenuBuilder: (context, region) {
        return AdaptiveTextSelectionToolbar.buttonItems(
          anchors: region.contextMenuAnchors,
          buttonItems: [
            // First, so it isn't tucked behind the overflow on phones.
            if (_selection.trim().isNotEmpty)
              ContextMenuButtonItem(
                label: context.l10n.explainAction,
                onPressed: () => _explain(region),
              ),
            ...region.contextMenuButtonItems,
          ],
        );
      },
      child: MarkdownBody(data: widget.data),
    );
  }
}
