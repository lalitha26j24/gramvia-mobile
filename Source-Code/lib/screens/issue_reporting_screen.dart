import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/village_issue.dart';
import '../services/issue_reporting_service.dart';

class IssueReportingScreen extends StatefulWidget {
  const IssueReportingScreen({super.key});

  @override
  State<IssueReportingScreen> createState() => _IssueReportingScreenState();
}

class _IssueReportingScreenState extends State<IssueReportingScreen> {
  final _service = IssueReportingService.instance;
  final _searchController = TextEditingController();

  List<VillageIssue> _issues = const [];
  IssueCategory? _selectedCategory;
  IssueStatus? _selectedStatus;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadIssues();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadIssues() async {
    final loaded = await _service.loadIssues();
    if (!mounted) return;
    setState(() {
      _issues = loaded;
      _loading = false;
    });
  }

  Future<void> _persistAndRefresh(List<VillageIssue> updated) async {
    setState(() => _issues = updated);
    await _service.saveIssues(updated);
  }

  List<VillageIssue> get _filteredIssues {
    final query = _searchController.text.trim().toLowerCase();
    return _issues.where((issue) {
      if (_selectedCategory != null && issue.category != _selectedCategory) {
        return false;
      }
      if (_selectedStatus != null && issue.status != _selectedStatus) {
        return false;
      }
      if (query.isEmpty) return true;
      return issue.title.toLowerCase().contains(query) ||
          issue.referenceId.toLowerCase().contains(query) ||
          issue.location.toLowerCase().contains(query) ||
          issue.description.toLowerCase().contains(query);
    }).toList();
  }

  IconData _iconForCategory(IssueCategory category) {
    switch (category) {
      case IssueCategory.roads:
        return Icons.add_road;
      case IssueCategory.water:
        return Icons.water_drop_outlined;
      case IssueCategory.drainage:
        return Icons.waves_outlined;
      case IssueCategory.streetlights:
        return Icons.lightbulb_outline;
      case IssueCategory.garbage:
        return Icons.delete_outline;
      case IssueCategory.infrastructure:
        return Icons.apartment_outlined;
    }
  }

  Future<void> _openReportIssueSheet() async {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    final locationController = TextEditingController();
    var category = IssueCategory.roads;
    var ward = IssueReportingService.wards.first;
    String? coordinates;
    String? photoLabel;

    final created = await showModalBottomSheet<VillageIssue>(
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
                    Row(
                      children: [
                        const Icon(Icons.report_problem_outlined),
                        const SizedBox(width: 8),
                        Text(
                          'Report Village Issue',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text('Category', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: IssueCategory.values.map((c) {
                        return ChoiceChip(
                          avatar: Icon(_iconForCategory(c), size: 16),
                          label: Text(c.label),
                          selected: category == c,
                          onSelected: (_) => setSheetState(() => category = c),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Issue title',
                        hintText: 'e.g. Broken pipe near bus stop',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: descController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        hintText: 'Describe the problem and its impact',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: ward,
                            decoration: const InputDecoration(
                              labelText: 'Ward',
                              border: OutlineInputBorder(),
                            ),
                            items: IssueReportingService.wards
                                .map((w) => DropdownMenuItem(value: w, child: Text(w)))
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setSheetState(() => ward = value);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        FilledButton.tonalIcon(
                          onPressed: () {
                            setSheetState(() {
                              coordinates = _service.simulateGpsCoordinates(ward);
                              if (locationController.text.trim().isEmpty) {
                                locationController.text = '$ward Main Road';
                              }
                            });
                          },
                          icon: const Icon(Icons.my_location, size: 18),
                          label: const Text('GPS'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: locationController,
                      decoration: InputDecoration(
                        labelText: 'Location / Landmark',
                        helperText: coordinates == null ? 'Tap GPS to attach coordinates' : 'GPS: $coordinates',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () {
                        final idx = category.index % IssueReportingService.photoPresets.length;
                        setSheetState(() {
                          photoLabel = IssueReportingService.photoPresets[idx];
                        });
                      },
                      icon: Icon(photoLabel == null ? Icons.camera_alt_outlined : Icons.check_circle_outline),
                      label: Text(photoLabel == null ? 'Attach Photograph' : 'Attached: $photoLabel'),
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: () {
                        final title = titleController.text.trim();
                        if (title.isEmpty) return;
                        final now = DateTime.now();
                        final issue = VillageIssue(
                          id: now.microsecondsSinceEpoch.toString(),
                          referenceId: _service.generateReferenceId(now),
                          title: title,
                          description: descController.text.trim(),
                          category: category,
                          status: IssueStatus.submitted,
                          location: locationController.text.trim().isEmpty
                              ? '$ward, Village Center'
                              : locationController.text.trim(),
                          coordinates: coordinates ?? _service.simulateGpsCoordinates(ward),
                          photoLabel: photoLabel,
                          ward: ward,
                          createdAt: now,
                        );
                        Navigator.pop(sheetContext, issue);
                      },
                      icon: const Icon(Icons.send_outlined),
                      label: const Text('Submit Complaint'),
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
    descController.dispose();
    locationController.dispose();

    if (created == null || !mounted) return;
    await _persistAndRefresh([created, ..._issues]);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Submitted! Reference ID: ${created.referenceId}'),
        action: SnackBarAction(
          label: 'Copy ID',
          onPressed: () => Clipboard.setData(ClipboardData(text: created.referenceId)),
        ),
      ),
    );
  }

  Future<void> _showIssueDetail(VillageIssue issue) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        final colors = Theme.of(context).colorScheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: colors.primaryContainer,
                    child: Icon(_iconForCategory(issue.category), color: colors.onPrimaryContainer),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(issue.title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                        Text(issue.referenceId, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: colors.primary)),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy reference ID',
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: issue.referenceId));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Reference ID copied')),
                      );
                    },
                    icon: const Icon(Icons.copy, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text(issue.category.label)),
                  Chip(label: Text(issue.status.label)),
                  Chip(label: Text(issue.ward)),
                ],
              ),
              if (issue.description.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(issue.description, style: Theme.of(context).textTheme.bodyMedium),
              ],
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.location_on_outlined),
                title: Text(issue.location),
                subtitle: issue.coordinates == null ? null : Text('GPS: ${issue.coordinates}'),
              ),
              if (issue.photoLabel != null)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.photo_outlined),
                  title: Text('Attached photo: ${issue.photoLabel}'),
                ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final updated = _issues.where((i) => i.id != issue.id).toList();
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
                        final nextIndex = (issue.status.index + 1) % IssueStatus.values.length;
                        final nextStatus = IssueStatus.values[nextIndex];
                        final updated = _issues
                            .map((i) => i.id == issue.id ? i.copyWith(status: nextStatus) : i)
                            .toList();
                        await _persistAndRefresh(updated);
                        if (sheetContext.mounted) Navigator.pop(sheetContext);
                      },
                      icon: const Icon(Icons.update),
                      label: const Text('Advance Status'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final filtered = _filteredIssues;

    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openReportIssueSheet,
          icon: const Icon(Icons.add_a_photo_outlined),
          label: const Text('Report'),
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
                        'Issue Reporting',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Roads, water, drainage, lights & garbage',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                Chip(label: Text('${_issues.length}')),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search by reference ID, title, or location...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.clear),
                      ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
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
                  ...IssueCategory.values.map(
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
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: const Text('Any Status'),
                      selected: _selectedStatus == null,
                      onSelected: (_) => setState(() => _selectedStatus = null),
                    ),
                  ),
                  ...IssueStatus.values.map(
                    (status) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(status.label),
                        selected: _selectedStatus == status,
                        onSelected: (_) => setState(() => _selectedStatus = status),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            if (_loading)
              const Center(child: Padding(padding: EdgeInsets.all(32), child: CircularProgressIndicator()))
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
                    Icon(Icons.report_problem_outlined, size: 48, color: colors.primary),
                    const SizedBox(height: 12),
                    Text(
                      'No village issues reported yet',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tap Report to submit a complaint with photo, GPS location, and an auto-generated reference ID.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              )
            else
              ...filtered.map(
                (issue) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    onTap: () => _showIssueDetail(issue),
                    leading: CircleAvatar(
                      backgroundColor: colors.primaryContainer,
                      child: Icon(_iconForCategory(issue.category), color: colors.onPrimaryContainer),
                    ),
                    title: Text(
                      issue.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${issue.referenceId} · ${issue.ward} · ${issue.status.label}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: issue.photoLabel == null
                        ? const Icon(Icons.chevron_right)
                        : const Icon(Icons.photo_outlined, size: 18),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
