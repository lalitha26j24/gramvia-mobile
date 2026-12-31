import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import '../services/admin_service.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final _service = AdminService.instance;
  final _pinController = TextEditingController();

  bool _unlocked = false;
  String? _pinError;
  int _tabIndex = 0; // 0 = Content, 1 = Feedback, 2 = Analytics
  int _resolvedComplaints = 34;

  late List<AdminContentItem> _contentItems;
  late List<AdminFeedbackItem> _feedbackItems;

  @override
  void initState() {
    super.initState();
    _contentItems = List.of(_service.initialContentItems());
    _feedbackItems = List.of(_service.initialFeedback());
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _attemptUnlock() {
    if (_service.verifyPin(_pinController.text)) {
      setState(() {
        _unlocked = true;
        _pinError = null;
      });
    } else {
      setState(() => _pinError = 'Invalid PIN. Demo PIN: ${AdminService.demoPin}');
    }
  }

  void _setVerification(String id, AdminVerificationState state) {
    setState(() {
      _contentItems = _contentItems
          .map((item) => item.id == id
              ? item.copyWith(verification: state, updatedAtLabel: 'Just now')
              : item)
          .toList();
    });
  }

  void _toggleFeedbackReviewed(String id) {
    setState(() {
      _feedbackItems = _feedbackItems
          .map((f) => f.id == id ? f.copyWith(isReviewed: !f.isReviewed) : f)
          .toList();
    });
  }

  Widget _buildPinGate() {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.admin_panel_settings_outlined, size: 48, color: colors.primary),
                const SizedBox(height: 12),
                Text(
                  'Secure Admin Access',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  'Enter admin PIN to manage guides, schemes, announcements, translations, verification, and analytics. (Demo PIN: ${AdminService.demoPin})',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _pinController,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Admin PIN',
                    errorText: _pinError,
                    border: const OutlineInputBorder(),
                    prefixIcon: const Icon(Icons.lock_outline),
                  ),
                  onSubmitted: (_) => _attemptUnlock(),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _attemptUnlock,
                  icon: const Icon(Icons.lock_open),
                  label: const Text('Unlock Admin Dashboard'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContentTab() {
    return Column(
      children: _contentItems.map((item) {
        final isVerified = item.verification == AdminVerificationState.verified;
        final isFlagged = item.verification == AdminVerificationState.flagged;
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    Chip(
                      visualDensity: VisualDensity.compact,
                      avatar: Icon(
                        isVerified
                            ? Icons.verified_outlined
                            : isFlagged
                                ? Icons.flag_outlined
                                : Icons.pending_outlined,
                        size: 16,
                      ),
                      label: Text(item.verification.label),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.type.label} · ${item.language} · ${item.updatedBy} · ${item.updatedAtLabel}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    FilledButton.tonalIcon(
                      onPressed: () =>
                          _setVerification(item.id, AdminVerificationState.verified),
                      icon: const Icon(Icons.check, size: 16),
                      label: const Text('Verify'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () =>
                          _setVerification(item.id, AdminVerificationState.flagged),
                      icon: const Icon(Icons.flag_outlined, size: 16),
                      label: const Text('Flag'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFeedbackTab() {
    return Column(
      children: _feedbackItems.map((f) {
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(child: Text('${f.rating}★')),
            title: Text(f.message),
            subtitle: Text('${f.userLabel} · ${f.module}'),
            trailing: IconButton(
              tooltip: f.isReviewed ? 'Reviewed' : 'Mark reviewed',
              onPressed: () => _toggleFeedbackReviewed(f.id),
              icon: Icon(
                f.isReviewed ? Icons.check_circle : Icons.check_circle_outline,
                color: f.isReviewed ? Colors.green.shade700 : null,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAnalyticsTab() {
    final stats = _service.computeAnalytics(
      content: _contentItems,
      feedback: _feedbackItems,
      resolvedComplaints: _resolvedComplaints,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _statCard('Active Citizens', '${stats.activeCitizens}', Icons.people_outline),
            _statCard('Verified Items', '${stats.verifiedItems}', Icons.verified_outlined),
            _statCard('Pending Reviews', '${stats.pendingReviews}', Icons.pending_actions_outlined),
            _statCard('Resolved Complaints', '${stats.resolvedComplaints}', Icons.task_alt_outlined),
            _statCard('Avg Rating', stats.avgFeedbackRating.toStringAsFixed(1), Icons.star_outline),
          ],
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => setState(() => _resolvedComplaints += 1),
          icon: const Icon(Icons.add_task),
          label: const Text('Record Resolved Complaint'),
        ),
      ],
    );
  }

  Widget _statCard(String label, String value, IconData icon) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      width: 160,
      child: Card(
        color: colors.surfaceContainerLow,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: colors.primary),
              const SizedBox(height: 8),
              Text(
                value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          if (_unlocked)
            IconButton(
              tooltip: 'Lock admin session',
              onPressed: () {
                _pinController.clear();
                setState(() => _unlocked = false);
              },
              icon: const Icon(Icons.lock_outline),
            ),
        ],
      ),
      body: !_unlocked
          ? _buildPinGate()
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                SegmentedButton<int>(
                  segments: const [
                    ButtonSegment(value: 0, label: Text('Content')),
                    ButtonSegment(value: 1, label: Text('Feedback')),
                    ButtonSegment(value: 2, label: Text('Analytics')),
                  ],
                  selected: {_tabIndex},
                  onSelectionChanged: (s) => setState(() => _tabIndex = s.first),
                ),
                const SizedBox(height: 14),
                if (_tabIndex == 0)
                  _buildContentTab()
                else if (_tabIndex == 1)
                  _buildFeedbackTab()
                else
                  _buildAnalyticsTab(),
              ],
            ),
    );
  }
}
