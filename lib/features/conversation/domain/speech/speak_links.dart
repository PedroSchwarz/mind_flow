/// In lessons practicing a language, each phrase to hear and say is a
/// Markdown link to `speak:`, like `[Guten Morgen](speak:)`.
final RegExp speakLinkPattern = RegExp(r'\[([^\[\]\n]+)\]\(speak:[^)\s]*\)');

/// [text] with each speak link reduced to its phrase, for places that show
/// or send it as plain text.
String withoutSpeakLinks(String text) =>
    text.replaceAllMapped(speakLinkPattern, (match) => match[1]!);
