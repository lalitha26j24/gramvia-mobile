import 'package:material_ui/material_ui.dart';

import '../services/smart_governance_service.dart';

class SmartJourneyScreen extends StatefulWidget {
  const SmartJourneyScreen({super.key});

  @override
  State<SmartJourneyScreen> createState() => _SmartJourneyScreenState();
}

class _SmartJourneyScreenState extends State<SmartJourneyScreen> {
  final _service = SmartGovernanceService.instance;
  final _dupController = TextEditingController();
  final Map<String, bool> _checkedDocs = {};
  List<String> _duplicateMatches = const [];

  @override
  void dispose() {
    _dupController.dispose();
    super.dispose();
  }

  void _checkDuplicates() {
    final matches = _service.findSimilarComplaints(
      newTitle: _dupController.text,
      existingTitles: const [
        'Broken water pipe near bus stand',
        'Streetlight not working Ward 2',
        'Garbage overflow near market road',
        'Drainage blockage near school gate',
      ],
    );
    setState(() => _duplicateMatches = matches);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final journeys = SmartGovernanceService.journeys;

    final allDocs = journeys.expand((j) => j.requiredDocs).toSet();
    final checkedCount = allDocs.where((d) => _checkedDocs[d] == true).length;
    final readiness = _service.computeReadinessScore(
      completedItems: checkedCount,
      totalItems: allDocs.length,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Smart Service Journey')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Application Readiness Score: $readiness%',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: colors.onPrimaryContainer,
                        ),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: readiness / 100,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(height: 6),
                  Text('$checkedCount of ${allDocs.length} documents checked'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...journeys.map((j) {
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
                            j.serviceName,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Chip(
                          visualDensity: VisualDensity.compact,
                          avatar: Icon(
                            j.isFresh ? Icons.verified_outlined : Icons.update_outlined,
                            size: 16,
                            color: j.isFresh ? Colors.green.shade700 : Colors.orange.shade800,
                          ),
                          label: Text(j.isFresh ? 'Fresh' : 'Review Due'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('Problem: ${j.problem}'),
                    Text('Office: ${j.recommendedOffice}'),
                    Text('Est. time: ${j.estimatedDays}'),
                    Text(
                      'Source: ${j.sourceLabel}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: j.requiredDocs.map((doc) {
                        final selected = _checkedDocs[doc] == true;
                        return FilterChip(
                          label: Text(doc),
                          selected: selected,
                          onSelected: (v) => setState(() => _checkedDocs[doc] = v),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Duplicate Complaint Check',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _dupController,
                    decoration: const InputDecoration(
                      labelText: 'Describe your issue title',
                      hintText: 'e.g. Water pipe leak near bus stand',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.tonalIcon(
                    onPressed: _checkDuplicates,
                    icon: const Icon(Icons.find_in_page_outlined),
                    label: const Text('Check Similar Reports'),
                  ),
                  if (_duplicateMatches.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Possible duplicates found:',
                      style: TextStyle(fontWeight: FontWeight.w700, color: Colors.orange.shade800),
                    ),
                    ..._duplicateMatches.map((m) => Text('• $m')),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
