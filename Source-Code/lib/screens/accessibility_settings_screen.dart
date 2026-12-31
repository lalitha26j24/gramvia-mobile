import 'package:material_ui/material_ui.dart';

import '../services/accessibility_controller.dart';

class AccessibilitySettingsScreen extends StatelessWidget {
  const AccessibilitySettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AccessibilityController.instance;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accessibility & Performance'),
      ),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final size = MediaQuery.sizeOf(context);
          final screenClass = size.width < 360
              ? 'Compact phone'
              : size.width < 600
                  ? 'Standard phone'
                  : 'Tablet / Large screen';
          final scalePercent = (controller.textScale * 100).round();

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          'Display & Readability',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Expanded(child: Text('Text Size')),
                          Text(
                            '$scalePercent%',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      Slider(
                        value: controller.textScale,
                        min: 0.9,
                        max: 1.5,
                        divisions: 6,
                        label: '$scalePercent%',
                        onChanged: controller.setTextScale,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('High Contrast Mode'),
                        subtitle: const Text('Improves legibility for low vision and bright sunlight'),
                        value: controller.highContrast,
                        onChanged: controller.setHighContrast,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Enhanced Screen Reader Labels'),
                        subtitle: const Text('Adds descriptive TalkBack semantics to controls'),
                        value: controller.enhancedScreenReader,
                        onChanged: controller.setEnhancedScreenReader,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          'Low-End Device & Low Internet',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(height: 6),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Low-End Android Mode'),
                        subtitle: const Text('Reduces animations and heavy visual effects'),
                        value: controller.lowEndMode,
                        onChanged: controller.setLowEndMode,
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Data Saver (Low Internet)'),
                        subtitle: const Text('Prefers cached offline content over network sync'),
                        value: controller.dataSaver,
                        onChanged: controller.setDataSaver,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.devices_outlined),
                  title: const Text('Responsive Layout Diagnostics'),
                  subtitle: Text(
                    '$screenClass (${size.width.round()} × ${size.height.round()} dp)',
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
