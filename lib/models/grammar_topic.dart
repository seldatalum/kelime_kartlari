import 'package:flutter/material.dart';

class VerbEntry {
  final String verb;
  final String v2;
  final String v3;
  final String meaning;
  const VerbEntry(this.verb, this.v2, this.v3, this.meaning);
}

class TopicSection {
  final String heading;
  final String? formula;
  final String? explanation;
  final List<String> examples;

  const TopicSection({
    required this.heading,
    this.formula,
    this.explanation,
    this.examples = const [],
  });
}

class GrammarTopic {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final List<TopicSection> sections;
  final List<VerbEntry> verbTable;

  const GrammarTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    this.sections = const [],
    this.verbTable = const [],
  });
}
