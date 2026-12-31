import 'package:material_ui/material_ui.dart';

import '../models/academy_module.dart';
import '../services/academy_service.dart';

class LearningAcademyScreen extends StatefulWidget {
  const LearningAcademyScreen({super.key});

  @override
  State<LearningAcademyScreen> createState() => _LearningAcademyScreenState();
}

class _LearningAcademyScreenState extends State<LearningAcademyScreen> {
  final _service = AcademyService.instance;

  AcademyCategory? _selectedCategory;
  Set<String> _completedIds = {};

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final completed = await _service.loadCompletedIds();
    if (!mounted) return;
    setState(() => _completedIds = completed);
  }

  Future<void> _toggleComplete(String moduleId) async {
    final updated = Set<String>.from(_completedIds);
    if (updated.contains(moduleId)) {
      updated.remove(moduleId);
    } else {
      updated.add(moduleId);
    }
    setState(() => _completedIds = updated);
    await _service.saveCompletedIds(updated);
  }

  IconData _iconForCategory(AcademyCategory category) {
    switch (category) {
      case AcademyCategory.rights:
        return Icons.gavel_outlined;
      case AcademyCategory.panchayat:
        return Icons.account_balance_outlined;
      case AcademyCategory.safety:
        return Icons.shield_outlined;
      case AcademyCategory.portals:
        return Icons.language_outlined;
    }
  }

  Future<void> _openModule(AcademyModule module) async {
    int? selectedOption;
    bool? answeredCorrectly;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isDone = _completedIds.contains(module.id);
            final quiz = module.quiz?.isNotEmpty == true ? module.quiz!.first : null;
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.78,
              maxChildSize: 0.94,
              minChildSize: 0.5,
              builder: (context, scrollController) {
                return ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                  children: [
                    Row(
                      children: [
                        Chip(
                          visualDensity: VisualDensity.compact,
                          label: Text(module.portalName ?? module.category.label),
                        ),
                        const SizedBox(width: 8),
                        Text('${module.durationMinutes} min read'),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      module.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 8),
                    Text(module.summary),
                    const SizedBox(height: 16),
                    Text(
                      'Key Takeaways',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    ...module.keyPoints.map(
                      (point) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.check_circle_outline, size: 18),
                            const SizedBox(width: 8),
                            Expanded(child: Text(point)),
                          ],
                        ),
                      ),
                    ),
                    if (quiz != null) ...[
                      const Divider(height: 28),
                      Text(
                        'Quick Quiz',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Text(quiz.question, style: const TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      ...List.generate(quiz.options.length, (idx) {
                        return RadioListTile<int>(
                          contentPadding: EdgeInsets.zero,
                          value: idx,
                          groupValue: selectedOption,
                          title: Text(quiz.options[idx]),
                          onChanged: (value) {
                            setSheetState(() {
                              selectedOption = value;
                              answeredCorrectly = value == quiz.correctIndex;
                            });
                          },
                        );
                      }),
                      if (answeredCorrectly != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: answeredCorrectly!
                                ? Colors.green.shade50
                                : Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${answeredCorrectly! ? 'Correct! ' : 'Try again. '}${quiz.explanation}',
                            style: TextStyle(
                              color: answeredCorrectly!
                                  ? Colors.green.shade900
                                  : Colors.orange.shade900,
                            ),
                          ),
                        ),
                    ],
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: () async {
                        await _toggleComplete(module.id);
                        if (sheetContext.mounted) Navigator.pop(sheetContext);
                      },
                      icon: Icon(isDone ? Icons.replay : Icons.check_circle_outline),
                      label: Text(isDone ? 'Mark Incomplete' : 'Mark Complete'),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final total = AcademyService.modules.length;
    final completed = _completedIds.length;
    final progress = total == 0 ? 0.0 : completed / total;
    final filtered = AcademyService.modules.where((m) {
      if (_selectedCategory != null && m.category != _selectedCategory) {
        return false;
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Citizen Learning Academy'),
      ),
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
                    'Learning Progress: $completed / $total modules',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.onPrimaryContainer,
                        ),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    borderRadius: BorderRadius.circular(8),
                    minHeight: 8,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ...AcademyCategory.values.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category.label),
                      selected: _selectedCategory == category,
                      onSelected: (selected) => setState(
                        () => _selectedCategory = selected ? category : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...filtered.map((module) {
            final isDone = _completedIds.contains(module.id);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                onTap: () => _openModule(module),
                leading: CircleAvatar(
                  backgroundColor: isDone ? Colors.green.shade100 : colors.primaryContainer,
                  child: Icon(
                    isDone ? Icons.check : _iconForCategory(module.category),
                    color: isDone ? Colors.green.shade800 : colors.onPrimaryContainer,
                  ),
                ),
                title: Text(
                  module.title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${module.portalName ?? module.category.label} · ${module.durationMinutes} min${module.quiz != null ? ' · Quiz' : ''}',
                ),
                trailing: const Icon(Icons.chevron_right),
              ),
            );
          }),
        ],
      ),
    );
  }
}
