import 'package:material_ui/material_ui.dart';

import 'accessibility_settings_screen.dart';
import 'admin_dashboard_screen.dart';
import 'learning_academy_screen.dart';
import 'office_finder_screen.dart';
import 'offline_family_screen.dart';
import 'smart_journey_screen.dart';
import 'village_development_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onCalculate,
    this.onReportIssue,
  });

  final VoidCallback onCalculate;
  final VoidCallback? onReportIssue;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text('RainWater', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text('Collection planner', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [colors.primary, colors.tertiary]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('READY TO PLAN?', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                const Text('Estimate your rainwater potential', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onCalculate,
                  style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: colors.primary),
                  icon: const Icon(Icons.calculate),
                  label: const Text('Start calculation'),
                ),
              ],
            ),
          ),
          if (onReportIssue != null) ...[
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                onTap: onReportIssue,
                leading: CircleAvatar(
                  backgroundColor: colors.secondaryContainer,
                  child: Icon(Icons.report_problem_outlined, color: colors.onSecondaryContainer),
                ),
                title: const Text('Report a Village Issue', style: TextStyle(fontWeight: FontWeight.w700)),
                subtitle: const Text('Roads, water, drainage, streetlights, garbage & more'),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const OfficeFinderScreen(),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: colors.primaryContainer,
                child: Icon(Icons.account_balance_outlined, color: colors.onPrimaryContainer),
              ),
              title: const Text('Government Office Finder', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Panchayat, BDO, District & e-Sevai centres with directions'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const VillageDevelopmentScreen(),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: colors.tertiaryContainer,
                child: Icon(Icons.groups_outlined, color: colors.onTertiaryContainer),
              ),
              title: const Text('Village Development & Gram Sabha', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Public projects, assets, plans & meeting companion'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LearningAcademyScreen(),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: colors.secondaryContainer,
                child: Icon(Icons.school_outlined, color: colors.onSecondaryContainer),
              ),
              title: const Text('Citizen Learning Academy', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Rights, safety, quizzes, UMANG, e-Sevai, DigiLocker & more'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const OfflineFamilyScreen(),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: colors.primaryContainer,
                child: Icon(Icons.offline_pin_outlined, color: colors.onPrimaryContainer),
              ),
              title: const Text('Offline & Family Mode', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Offline guides, schemes, drafts, sync & family profiles'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AccessibilitySettingsScreen(),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: colors.tertiaryContainer,
                child: Icon(Icons.accessibility_new, color: colors.onTertiaryContainer),
              ),
              title: const Text('Accessibility & Performance', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Large text, high contrast, screen reader & data saver'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AdminDashboardScreen(),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: colors.secondaryContainer,
                child: Icon(Icons.admin_panel_settings_outlined, color: colors.onSecondaryContainer),
              ),
              title: const Text('Admin Dashboard', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Manage guides, schemes, translations, verification & analytics'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SmartJourneyScreen(),
                ),
              ),
              leading: CircleAvatar(
                backgroundColor: colors.primaryContainer,
                child: Icon(Icons.route_outlined, color: colors.onPrimaryContainer),
              ),
              title: const Text('Smart Service Journey', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Readiness score, info freshness, office routing & duplicate check'),
              trailing: const Icon(Icons.chevron_right),
            ),
          ),
        ],
      ),
    );
  }
}
