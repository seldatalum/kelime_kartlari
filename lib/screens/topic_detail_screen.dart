import 'package:flutter/material.dart';

import '../models/grammar_topic.dart';
import '../services/topic_note_service.dart';

class TopicDetailScreen extends StatefulWidget {
  final GrammarTopic topic;

  const TopicDetailScreen({super.key, required this.topic});

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  final _noteService = TopicNoteService();
  final _noteController = TextEditingController();
  bool _loadedInitial = false;
  bool _saving = false;

  Future<void> _saveNote() async {
    setState(() => _saving = true);
    await _noteService.saveNote(widget.topic.id, _noteController.text.trim());
    if (mounted) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Not kaydedildi'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8F6),
      appBar: AppBar(
        title: Text(widget.topic.title),
        backgroundColor: const Color(0xFFF5F8F6),
        foregroundColor: const Color(0xFF123D35),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...widget.topic.sections.map(_buildSection),
          if (widget.topic.verbTable.isNotEmpty)
            _VerbTable(entries: widget.topic.verbTable),
          const SizedBox(height: 8),
          _buildNoteSection(),
        ],
      ),
    );
  }

  Widget _buildNoteSection() {
    return StreamBuilder<String>(
      stream: _noteService.watchNote(widget.topic.id),
      builder: (context, snapshot) {
        if (snapshot.hasData && !_loadedInitial) {
          _noteController.text = snapshot.data!;
          _loadedInitial = true;
        }
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFDCE7E3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'NOTLARIM',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF09705A),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _noteController,
                maxLines: 5,
                minLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Bu konuyla ilgili kendi notunu buraya yaz...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: _saving ? null : _saveNote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF09705A),
                    foregroundColor: Colors.white,
                  ),
                  child: _saving
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Notu Kaydet'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSection(TopicSection section) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCE7E3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.heading,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF123D35),
            ),
          ),
          if (section.formula != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F8F6),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                section.formula!,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13,
                  color: Color(0xFF09705A),
                ),
              ),
            ),
          ],
          if (section.explanation != null) ...[
            const SizedBox(height: 8),
            Text(
              section.explanation!,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.4,
                color: Color(0xFF354D48),
              ),
            ),
          ],
          if (section.examples.isNotEmpty) ...[
            const SizedBox(height: 8),
            ...section.examples.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• $e',
                  style: const TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF354D48),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _VerbTable extends StatelessWidget {
  final List<VerbEntry> entries;
  const _VerbTable({required this.entries});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCE7E3)),
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'Verb',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  'V2',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  'V3',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                ),
              ),
              Expanded(
                flex: 4,
                child: Text(
                  'Anlamı',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
                ),
              ),
            ],
          ),
          const Divider(color: Color(0xFFDCE7E3)),
          ...entries.map(
            (v) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(v.verb, style: const TextStyle(fontSize: 12.5)),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      v.v2,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFFB33A3A),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      v.v3,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFFB33A3A),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Text(
                      v.meaning,
                      style: const TextStyle(fontSize: 12.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
