import 'package:material_ui/material_ui.dart';

import '../models/development_project.dart';
import '../services/village_development_service.dart';

class VillageDevelopmentScreen extends StatefulWidget {
  const VillageDevelopmentScreen({super.key});

  @override
  State<VillageDevelopmentScreen> createState() =>
      _VillageDevelopmentScreenState();
}

class _VillageDevelopmentScreenState extends State<VillageDevelopmentScreen> {
  final _service = VillageDevelopmentService.instance;
  final _noteController = TextEditingController();

  int _tabIndex = 0; // 0 = Projects & Plans, 1 = Public Assets, 2 = Gram Sabha
  String _selectedKind = 'Question';
  String _selectedTopic = 'Water Supply';
  List<CitizenSuggestion> _suggestions = const [];

  @override
  void initState() {
    super.initState();
    _loadSuggestions();
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _loadSuggestions() async {
    final loaded = await _service.loadSuggestions();
    if (!mounted) return;
    setState(() => _suggestions = loaded);
  }

  Future<void> _addSuggestion() async {
    final text = _noteController.text.trim();
    if (text.isEmpty) return;
    final entry = CitizenSuggestion(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      kind: _selectedKind,
      topic: _selectedTopic,
      text: text,
      createdAt: DateTime.now(),
    );
    final updated = [entry, ..._suggestions];
    setState(() {
      _suggestions = updated;
      _noteController.clear();
    });
    await _service.saveSuggestions(updated);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$_selectedKind saved for Gram Sabha')),
    );
  }

  Future<void> _deleteSuggestion(String id) async {
    final updated = _suggestions.where((s) => s.id != id).toList();
    setState(() => _suggestions = updated);
    await _service.saveSuggestions(updated);
  }

  Widget _buildDevelopmentCard(DevelopmentItem item) {
    final colors = Theme.of(context).colorScheme;
    final percent = (item.progress * 100).round();
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Chip(
                  visualDensity: VisualDensity.compact,
                  label: Text(item.status),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${item.type.label} · ${item.sector} · ${item.ward}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            const SizedBox(height: 8),
            Text(item.summary),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: item.progress,
                    borderRadius: BorderRadius.circular(8),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(width: 10),
                Text('$percent%', style: const TextStyle(fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: const Icon(Icons.account_balance_wallet_outlined, size: 15),
                  label: Text(item.budgetLabel),
                ),
                Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: const Icon(Icons.public_outlined, size: 15),
                  label: Text('Source: ${item.sourceLabel}'),
                ),
                Chip(
                  visualDensity: VisualDensity.compact,
                  label: Text('Updated ${item.lastUpdated}'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGramSabhaTab() {
    final colors = Theme.of(context).colorScheme;
    const meeting = VillageDevelopmentService.upcomingMeeting;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          color: colors.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.groups_outlined, color: colors.onPrimaryContainer),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        meeting.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.onPrimaryContainer,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('${meeting.dateLabel}\n${meeting.venue}'),
                const SizedBox(height: 6),
                Text(
                  'Source: ${meeting.sourceLabel}',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const Divider(height: 20),
                Text('Meeting Agenda', style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                ...meeting.agenda.map(
                  (point) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• '),
                        Expanded(child: Text(point)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Prepare a Question or Suggestion',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'Question', label: Text('Question')),
            ButtonSegment(value: 'Suggestion', label: Text('Suggestion')),
          ],
          selected: {_selectedKind},
          onSelectionChanged: (s) => setState(() => _selectedKind = s.first),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _selectedTopic,
          decoration: const InputDecoration(
            labelText: 'Topic',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: 'Water Supply', child: Text('Water Supply')),
            DropdownMenuItem(value: 'Roads & Drainage', child: Text('Roads & Drainage')),
            DropdownMenuItem(value: 'Streetlights', child: Text('Streetlights')),
            DropdownMenuItem(value: 'Sanitation', child: Text('Sanitation')),
            DropdownMenuItem(value: 'Budget & Plans', child: Text('Budget & Plans')),
          ],
          onChanged: (value) {
            if (value != null) setState(() => _selectedTopic = value);
          },
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _noteController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Write your question or suggestion',
            hintText: 'Saved locally so you can read it during the meeting',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        FilledButton.icon(
          onPressed: _addSuggestion,
          icon: const Icon(Icons.save_outlined),
          label: Text('Save $_selectedKind'),
        ),
        const SizedBox(height: 18),
        Text(
          'Your Saved Notes (${_suggestions.length})',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        if (_suggestions.isEmpty)
          const Text('No questions or suggestions saved yet.')
        else
          ..._suggestions.map(
            (s) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(
                  s.kind == 'Question' ? Icons.help_outline : Icons.lightbulb_outline,
                ),
                title: Text(s.text),
                subtitle: Text('${s.kind} · ${s.topic}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _deleteSuggestion(s.id),
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final projectsAndPlans = VillageDevelopmentService.items
        .where((i) => i.type != DevelopmentItemType.asset)
        .toList();
    final assets = VillageDevelopmentService.items
        .where((i) => i.type == DevelopmentItemType.asset)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Village Development Explorer'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Projects')),
              ButtonSegment(value: 1, label: Text('Assets')),
              ButtonSegment(value: 2, label: Text('Gram Sabha')),
            ],
            selected: {_tabIndex},
            onSelectionChanged: (s) => setState(() => _tabIndex = s.first),
          ),
          const SizedBox(height: 14),
          if (_tabIndex == 0)
            ...projectsAndPlans.map(_buildDevelopmentCard)
          else if (_tabIndex == 1)
            ...assets.map(_buildDevelopmentCard)
          else
            _buildGramSabhaTab(),
        ],
      ),
    );
  }
}
