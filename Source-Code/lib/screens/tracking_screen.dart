import 'package:material_ui/material_ui.dart';

import '../models/tracked_application.dart';
import '../services/tracking_service.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  final _service = TrackingService.instance;
  final _searchController = TextEditingController();

  List<TrackedApplication> _items = const [];
  VerificationSource? _sourceFilter;
  int _sectionIndex = 0; // 0 = Activity, 1 = Reminders, 2 = Notifications
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadItems() async {
    final loaded = await _service.loadItems();
    if (!mounted) return;
    setState(() {
      _items = loaded;
      _loading = false;
    });
  }

  Future<void> _persistAndRefresh(List<TrackedApplication> updated) async {
    setState(() => _items = updated);
    await _service.saveItems(updated);
  }

  String _formatDate(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final y = dt.year.toString();
    return '$d/$m/$y';
  }

  Widget _buildSourceBadge(VerificationSource source) {
    final isVerified = source == VerificationSource.verifiedOfficial;
    return Chip(
      visualDensity: VisualDensity.compact,
      avatar: Icon(
        isVerified ? Icons.verified_outlined : Icons.smartphone_outlined,
        size: 16,
        color: isVerified ? Colors.green.shade700 : Colors.amber.shade800,
      ),
      label: Text(
        source.label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isVerified ? Colors.green.shade800 : Colors.amber.shade900,
        ),
      ),
      backgroundColor: isVerified ? Colors.green.shade50 : Colors.amber.shade50,
    );
  }

  Widget _buildTimelinessChip(TimelinessState state) {
    final Color color;
    switch (state) {
      case TimelinessState.overdue:
        color = Colors.red.shade700;
      case TimelinessState.dueSoon:
        color = Colors.orange.shade800;
      case TimelinessState.completed:
        color = Colors.green.shade700;
      case TimelinessState.onTrack:
        color = Colors.blueGrey.shade700;
    }
    return Chip(
      visualDensity: VisualDensity.compact,
      label: Text(state.label, style: TextStyle(fontSize: 11, color: color)),
    );
  }

  List<TrackedApplication> get _filteredItems {
    final query = _searchController.text.trim().toLowerCase();
    return _items.where((item) {
      if (_sectionIndex == 1 && !item.reminderEnabled && item.followUpDate == null) {
        return false;
      }
      if (_sourceFilter != null && item.source != _sourceFilter) {
        return false;
      }
      if (query.isEmpty) return true;
      return item.title.toLowerCase().contains(query) ||
          item.referenceId.toLowerCase().contains(query) ||
          item.type.toLowerCase().contains(query) ||
          item.currentStatus.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> _openAddSheet() async {
    final titleController = TextEditingController();
    final refController = TextEditingController();
    final noteController = TextEditingController();
    var type = 'Complaint';
    var source = VerificationSource.localRecord;
    var reminderEnabled = true;
    DateTime? followUpDate = DateTime.now().add(const Duration(days: 3));

    final created = await showModalBottomSheet<TrackedApplication>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Add Activity / Tracked Item',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Title',
                        hintText: 'e.g. Water Supply Complaint',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: refController,
                      decoration: const InputDecoration(
                        labelText: 'Reference ID',
                        hintText: 'e.g. GRM-20261231-4821',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: type,
                      decoration: const InputDecoration(
                        labelText: 'Type',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'Complaint', child: Text('Complaint')),
                        DropdownMenuItem(value: 'Scheme Application', child: Text('Scheme Application')),
                        DropdownMenuItem(value: 'Certificate', child: Text('Certificate')),
                        DropdownMenuItem(value: 'Document', child: Text('Document')),
                      ],
                      onChanged: (value) {
                        if (value != null) setSheetState(() => type = value);
                      },
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<VerificationSource>(
                      segments: const [
                        ButtonSegment(
                          value: VerificationSource.localRecord,
                          icon: Icon(Icons.smartphone_outlined),
                          label: Text('Local Record'),
                        ),
                        ButtonSegment(
                          value: VerificationSource.verifiedOfficial,
                          icon: Icon(Icons.verified_outlined),
                          label: Text('Verified'),
                        ),
                      ],
                      selected: {source},
                      onSelectionChanged: (selected) {
                        setSheetState(() => source = selected.first);
                      },
                    ),
                    const SizedBox(height: 8),
                    Text(
                      source.description,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: followUpDate ?? DateTime.now().add(const Duration(days: 3)),
                          firstDate: DateTime.now().subtract(const Duration(days: 30)),
                          lastDate: DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) {
                          setSheetState(() => followUpDate = picked);
                        }
                      },
                      icon: const Icon(Icons.event_outlined),
                      label: Text(
                        followUpDate == null
                            ? 'Set Follow-up Date'
                            : 'Follow-up: ${_formatDate(followUpDate!)}',
                      ),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Enable reminder'),
                      value: reminderEnabled,
                      onChanged: (value) => setSheetState(() => reminderEnabled = value),
                    ),
                    TextField(
                      controller: noteController,
                      decoration: const InputDecoration(
                        labelText: 'Reminder note (optional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () {
                        final title = titleController.text.trim();
                        if (title.isEmpty) return;
                        final now = DateTime.now();
                        final ref = refController.text.trim().isEmpty
                            ? 'LOCAL-${now.millisecondsSinceEpoch.toString().substring(8)}'
                            : refController.text.trim();
                        final item = TrackedApplication(
                          id: now.microsecondsSinceEpoch.toString(),
                          referenceId: ref,
                          title: title,
                          type: type,
                          currentStatus: 'Submitted',
                          source: source,
                          updatedAt: now,
                          followUpDate: followUpDate,
                          reminderEnabled: reminderEnabled,
                          reminderNote: noteController.text.trim(),
                          timeline: [
                            StatusTimelineEntry(
                              status: 'Submitted',
                              timestamp: now,
                              source: source,
                              note: source == VerificationSource.verifiedOfficial
                                  ? 'Synced from official portal.'
                                  : 'Recorded locally on device.',
                            ),
                          ],
                        );
                        Navigator.pop(sheetContext, item);
                      },
                      icon: const Icon(Icons.add_task),
                      label: const Text('Save Record'),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    titleController.dispose();
    refController.dispose();
    noteController.dispose();

    if (created == null || !mounted) return;
    await _persistAndRefresh([created, ..._items]);
  }

  Future<void> _showDetail(TrackedApplication item) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.72,
          maxChildSize: 0.92,
          minChildSize: 0.45,
          builder: (context, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              children: [
                Text(item.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('${item.referenceId} · ${item.type}', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _buildSourceBadge(item.source),
                    _buildTimelinessChip(item.timeliness),
                  ],
                ),
                if (item.followUpDate != null) ...[
                  const SizedBox(height: 10),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.event_outlined),
                    title: Text('Follow-up: ${_formatDate(item.followUpDate!)}'),
                    subtitle: Text(item.reminderEnabled ? 'Reminder ON' : 'Reminder OFF'),
                  ),
                ],
                const SizedBox(height: 12),
                Text('Status Timeline', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                ...item.timeline.map(
                  (entry) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      entry.source == VerificationSource.verifiedOfficial
                          ? Icons.verified
                          : Icons.edit_note,
                      color: entry.source == VerificationSource.verifiedOfficial
                          ? Colors.green.shade700
                          : Colors.amber.shade800,
                    ),
                    title: Text('${entry.status} (${entry.source.label})'),
                    subtitle: Text('${_formatDate(entry.timestamp)}${entry.note == null ? '' : ' · ${entry.note}'}'),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final updated = _items.where((i) => i.id != item.id).toList();
                          await _persistAndRefresh(updated);
                          if (sheetContext.mounted) Navigator.pop(sheetContext);
                        },
                        icon: const Icon(Icons.delete_outline),
                        label: const Text('Delete'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () async {
                          final now = DateTime.now();
                          final updatedEntry = StatusTimelineEntry(
                            status: item.isCompleted ? 'Reopened' : 'Resolved',
                            timestamp: now,
                            source: VerificationSource.localRecord,
                            note: 'Marked locally by user.',
                          );
                          final updated = _items
                              .map((i) => i.id == item.id
                                  ? i.copyWith(
                                      isCompleted: !i.isCompleted,
                                      currentStatus: i.isCompleted ? 'In Progress' : 'Resolved',
                                      updatedAt: now,
                                      timeline: [updatedEntry, ...i.timeline],
                                    )
                                  : i)
                              .toList();
                          await _persistAndRefresh(updated);
                          if (sheetContext.mounted) Navigator.pop(sheetContext);
                        },
                        icon: Icon(item.isCompleted ? Icons.replay : Icons.check_circle_outline),
                        label: Text(item.isCompleted ? 'Reopen' : 'Mark Resolved'),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final filtered = _filteredItems;
    final notifications = _service.buildNotifications(_items);

    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openAddSheet,
          icon: const Icon(Icons.add),
          label: const Text('Track'),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 96),
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Application Tracking',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Activity history, reminders & verified statuses',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                Badge(
                  isLabelVisible: notifications.isNotEmpty,
                  label: Text('${notifications.length}'),
                  child: IconButton(
                    tooltip: 'Notifications',
                    onPressed: () => setState(() => _sectionIndex = 2),
                    icon: const Icon(Icons.notifications_outlined),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Activity')),
                ButtonSegment(value: 1, label: Text('Reminders')),
                ButtonSegment(value: 2, label: Text('Alerts')),
              ],
              selected: {_sectionIndex},
              onSelectionChanged: (selected) => setState(() => _sectionIndex = selected.first),
            ),
            const SizedBox(height: 12),
            if (_sectionIndex != 2) ...[
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search reference ID, title, or status...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: [
                  FilterChip(
                    label: const Text('All Sources'),
                    selected: _sourceFilter == null,
                    onSelected: (_) => setState(() => _sourceFilter = null),
                  ),
                  FilterChip(
                    avatar: Icon(Icons.verified_outlined, size: 16, color: Colors.green.shade700),
                    label: const Text('Verified Official'),
                    selected: _sourceFilter == VerificationSource.verifiedOfficial,
                    onSelected: (s) => setState(
                      () => _sourceFilter = s ? VerificationSource.verifiedOfficial : null,
                    ),
                  ),
                  FilterChip(
                    avatar: Icon(Icons.smartphone_outlined, size: 16, color: Colors.amber.shade800),
                    label: const Text('Local Record'),
                    selected: _sourceFilter == VerificationSource.localRecord,
                    onSelected: (s) => setState(
                      () => _sourceFilter = s ? VerificationSource.localRecord : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
            ],
            if (_loading)
              const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator()))
            else if (_sectionIndex == 2)
              notifications.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: Text('No overdue follow-ups or active reminders.')),
                    )
                  : Column(
                      children: notifications
                          .map(
                            (n) => Card(
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                leading: Icon(
                                  n.isUrgent ? Icons.warning_amber_rounded : Icons.notifications_active_outlined,
                                  color: n.isUrgent ? Colors.red.shade700 : colors.primary,
                                ),
                                title: Text(n.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                                subtitle: Text(n.body),
                                trailing: _buildSourceBadge(n.source),
                              ),
                            ),
                          )
                          .toList(),
                    )
            else if (filtered.isEmpty)
              Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: colors.outlineVariant),
                ),
                child: Column(
                  children: [
                    Icon(Icons.track_changes_outlined, size: 48, color: colors.primary),
                    const SizedBox(height: 12),
                    Text(
                      'No tracked applications yet',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tap Track to log an application or complaint with follow-up dates, reminders, and explicit Verified vs Local status badges.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              )
            else
              ...filtered.map(
                (item) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    onTap: () => _showDetail(item),
                    title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${item.referenceId} · ${item.type} · ${item.currentStatus}'),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            _buildSourceBadge(item.source),
                            _buildTimelinessChip(item.timeliness),
                          ],
                        ),
                      ],
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.chevron_right),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
