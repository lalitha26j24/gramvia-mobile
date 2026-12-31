import 'package:material_ui/material_ui.dart';

import '../models/family_offline_models.dart';
import '../services/offline_family_service.dart';

class OfflineFamilyScreen extends StatefulWidget {
  const OfflineFamilyScreen({super.key});

  @override
  State<OfflineFamilyScreen> createState() => _OfflineFamilyScreenState();
}

class _OfflineFamilyScreenState extends State<OfflineFamilyScreen> {
  final _service = OfflineFamilyService.instance;

  List<FamilyMemberProfile> _profiles = const [];
  String _activeProfileId = 'self';
  List<OfflineSavedItem> _offlineItems = const [];
  List<DraftComplaint> _drafts = const [];
  String? _lastSyncIso;
  int _tabIndex = 0; // 0 = Offline Vault, 1 = Drafts, 2 = Sync
  bool _loading = true;
  bool _syncing = false;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    final profiles = await _service.loadProfiles();
    final activeId = await _service.loadActiveProfileId();
    final items = await _service.loadOfflineItems();
    final drafts = await _service.loadDrafts();
    final lastSync = await _service.loadLastSync();
    if (!mounted) return;
    setState(() {
      _profiles = profiles;
      _activeProfileId = profiles.any((p) => p.id == activeId)
          ? activeId
          : profiles.first.id;
      _offlineItems = items;
      _drafts = drafts;
      _lastSyncIso = lastSync;
      _loading = false;
    });
  }

  FamilyMemberProfile get _activeProfile => _profiles.firstWhere(
        (p) => p.id == _activeProfileId,
        orElse: () => _profiles.first,
      );

  Future<void> _switchProfile(String id) async {
    setState(() => _activeProfileId = id);
    await _service.saveActiveProfileId(id);
  }

  Future<void> _showAddProfileSheet() async {
    final nameController = TextEditingController();
    var relation = 'Parent';
    var language = 'English';

    final created = await showModalBottomSheet<FamilyMemberProfile>(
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Add Family Profile',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Member Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: relation,
                    decoration: const InputDecoration(
                      labelText: 'Relation',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Parent', child: Text('Parent')),
                      DropdownMenuItem(value: 'Spouse', child: Text('Spouse')),
                      DropdownMenuItem(value: 'Child', child: Text('Child')),
                      DropdownMenuItem(value: 'Sibling', child: Text('Sibling')),
                      DropdownMenuItem(value: 'Elder', child: Text('Elder')),
                    ],
                    onChanged: (v) {
                      if (v != null) setSheetState(() => relation = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: language,
                    decoration: const InputDecoration(
                      labelText: 'Preferred Language',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'English', child: Text('English')),
                      DropdownMenuItem(value: 'Tamil', child: Text('Tamil')),
                      DropdownMenuItem(value: 'Hindi', child: Text('Hindi')),
                      DropdownMenuItem(value: 'Kannada', child: Text('Kannada')),
                    ],
                    onChanged: (v) {
                      if (v != null) setSheetState(() => language = v);
                    },
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () {
                      final name = nameController.text.trim();
                      if (name.isEmpty) return;
                      Navigator.pop(
                        sheetContext,
                        FamilyMemberProfile(
                          id: DateTime.now().microsecondsSinceEpoch.toString(),
                          name: name,
                          relation: relation,
                          preferredLanguage: language,
                        ),
                      );
                    },
                    icon: const Icon(Icons.person_add_outlined),
                    label: const Text('Create Profile'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    nameController.dispose();
    if (created == null || !mounted) return;
    final updated = [..._profiles, created];
    setState(() {
      _profiles = updated;
      _activeProfileId = created.id;
    });
    await _service.saveProfiles(updated);
    await _service.saveActiveProfileId(created.id);
  }

  Future<void> _showAddDraftSheet() async {
    final titleController = TextEditingController();
    final notesController = TextEditingController();
    var category = 'Water';

    final created = await showModalBottomSheet<DraftComplaint>(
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Save Offline Complaint Draft',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Draft Title',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: category,
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Roads', child: Text('Roads')),
                      DropdownMenuItem(value: 'Water', child: Text('Water')),
                      DropdownMenuItem(value: 'Drainage', child: Text('Drainage')),
                      DropdownMenuItem(value: 'Streetlights', child: Text('Streetlights')),
                      DropdownMenuItem(value: 'Garbage', child: Text('Garbage')),
                    ],
                    onChanged: (v) {
                      if (v != null) setSheetState(() => category = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: notesController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Notes (stored offline until synced)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () {
                      final title = titleController.text.trim();
                      if (title.isEmpty) return;
                      Navigator.pop(
                        sheetContext,
                        DraftComplaint(
                          id: DateTime.now().microsecondsSinceEpoch.toString(),
                          profileId: _activeProfileId,
                          title: title,
                          category: category,
                          notes: notesController.text.trim(),
                          updatedAt: DateTime.now(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('Save Draft Offline'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    titleController.dispose();
    notesController.dispose();
    if (created == null || !mounted) return;
    final updated = [created, ..._drafts];
    setState(() => _drafts = updated);
    await _service.saveDrafts(updated);
  }

  Future<void> _syncNow() async {
    setState(() => _syncing = true);
    final updatedDrafts =
        _drafts.map((d) => d.copyWith(isSynced: true)).toList();
    final timestamp = await _service.saveSyncTimestampNow();
    await _service.saveDrafts(updatedDrafts);
    if (!mounted) return;
    setState(() {
      _drafts = updatedDrafts;
      _lastSyncIso = timestamp;
      _syncing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All pending drafts synchronized')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final profileItems = _offlineItems
        .where((i) => i.profileId == _activeProfileId || i.profileId == 'self')
        .toList();
    final profileDrafts =
        _drafts.where((d) => d.profileId == _activeProfileId).toList();
    final pendingCount = _drafts.where((d) => !d.isSynced).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Offline & Family Mode'),
        actions: [
          IconButton(
            tooltip: 'Add family member',
            onPressed: _showAddProfileSheet,
            icon: const Icon(Icons.person_add_outlined),
          ),
        ],
      ),
      floatingActionButton: _tabIndex == 1
          ? FloatingActionButton.extended(
              onPressed: _showAddDraftSheet,
              icon: const Icon(Icons.note_add_outlined),
              label: const Text('New Draft'),
            )
          : null,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
        children: [
          Text(
            'Active Profile: ${_activeProfile.name} (${_activeProfile.relation})',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _profiles.map((profile) {
                final selected = profile.id == _activeProfileId;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    avatar: const Icon(Icons.person_outline, size: 16),
                    label: Text('${profile.name} · ${profile.preferredLanguage}'),
                    selected: selected,
                    onSelected: (_) => _switchProfile(profile.id),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Offline')),
              ButtonSegment(value: 1, label: Text('Drafts')),
              ButtonSegment(value: 2, label: Text('Sync')),
            ],
            selected: {_tabIndex},
            onSelectionChanged: (s) => setState(() => _tabIndex = s.first),
          ),
          const SizedBox(height: 14),
          if (_tabIndex == 0)
            ...profileItems.map(
              (item) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: CheckboxListTile(
                  value: item.isCompleted,
                  onChanged: (value) async {
                    final updated = _offlineItems
                        .map((i) => i.id == item.id
                            ? i.copyWith(isCompleted: value ?? false)
                            : i)
                        .toList();
                    setState(() => _offlineItems = updated);
                    await _service.saveOfflineItems(updated);
                  },
                  title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${item.kind.label} · ${item.summary}'),
                ),
              ),
            )
          else if (_tabIndex == 1)
            profileDrafts.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(
                      child: Text('No offline complaint drafts for this profile.'),
                    ),
                  )
                : Column(
                    children: profileDrafts
                        .map(
                          (d) => Card(
                            margin: const EdgeInsets.only(bottom: 10),
                            child: ListTile(
                              leading: Icon(
                                d.isSynced ? Icons.cloud_done_outlined : Icons.cloud_off_outlined,
                                color: d.isSynced ? Colors.green.shade700 : Colors.orange.shade800,
                              ),
                              title: Text(d.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                              subtitle: Text(
                                '${d.category} · ${d.isSynced ? 'Synced' : 'Pending sync'}',
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () async {
                                  final updated = _drafts.where((x) => x.id != d.id).toList();
                                  setState(() => _drafts = updated);
                                  await _service.saveDrafts(updated);
                                },
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  )
          else
            Card(
              color: colors.surfaceContainerLow,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.sync, color: colors.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Offline Synchronization',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text('Pending draft complaints: $pendingCount'),
                    const SizedBox(height: 4),
                    Text(
                      'Last synced: ${_lastSyncIso == null ? 'Never' : _lastSyncIso!.split('T').first}',
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _syncing ? null : _syncNow,
                      icon: const Icon(Icons.sync),
                      label: Text(_syncing ? 'Syncing...' : 'Sync Now'),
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
