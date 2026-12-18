import '../models/tongue.dart';
import '../data/mini_topics.dart';
import 'package:flutter/material.dart';

import '../data/grammar_topics.dart';
import '../models/general_note.dart';
import '../services/general_note_service.dart';
import '../widgets/add_note_sheet.dart';
import 'topic_detail_screen.dart';

class TopicsListView extends StatelessWidget {
  final GeneralNoteService noteService;

  const TopicsListView({super.key, required this.noteService});

  void _openNoteSheet(BuildContext context, {GeneralNote? existing}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) =>
          AddNoteSheet(noteService: noteService, existingNote: existing),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const Text(
              'NOTLARIM',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Color(0xFF09705A),
              ),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () => _openNoteSheet(context),
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Not Ekle'),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF09705A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        StreamBuilder<List<GeneralNote>>(
          stream: noteService.watchNotes(),
          builder: (context, snapshot) {
            final notes = snapshot.data ?? [];
            if (notes.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFDCE7E3)),
                ),
                child: const Text(
                  'Henüz not eklemedin.',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF546963)),
                ),
              );
            }
            return Column(
              children: notes
                  .map(
                    (note) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _NoteCard(
                        note: note,
                        onEdit: () => _openNoteSheet(context, existing: note),
                        onDelete: () => noteService.deleteNote(note.id),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
        const SizedBox(height: 20),
        const Text(
          'KONULAR',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFF09705A),
          ),
        ),
        const SizedBox(height: 8),
        ...(noteService.language == Tongue.en
                ? grammarTopics
                : miniTopics(noteService.language))
            .map(
              (topic) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TopicDetailScreen(topic: topic),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFDCE7E3)),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: topic.accent.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(topic.icon, color: topic.accent),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                topic.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF123D35),
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                topic.subtitle,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF546963),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: Color(0xFFDCE7E3),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

class _NoteCard extends StatelessWidget {
  final GeneralNote note;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _NoteCard({
    required this.note,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCE7E3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              note.text,
              style: const TextStyle(
                fontSize: 13,
                height: 1.4,
                color: Color(0xFF123D35),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 17,
                  color: Color(0xFF09705A),
                ),
                onPressed: onEdit,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
              IconButton(
                icon: const Icon(
                  Icons.close,
                  size: 17,
                  color: Color(0xFFB33A3A),
                ),
                onPressed: onDelete,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
