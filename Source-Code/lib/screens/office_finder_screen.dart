import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/government_office.dart';
import '../services/office_finder_service.dart';

class OfficeFinderScreen extends StatefulWidget {
  const OfficeFinderScreen({super.key});

  @override
  State<OfficeFinderScreen> createState() => _OfficeFinderScreenState();
}

class _OfficeFinderScreenState extends State<OfficeFinderScreen> {
  final _service = OfficeFinderService.instance;
  final _searchController = TextEditingController();

  OfficeType? _selectedType;
  GovernmentOffice? _focusedOffice;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  IconData _iconForType(OfficeType type) {
    switch (type) {
      case OfficeType.panchayat:
        return Icons.account_balance_outlined;
      case OfficeType.bdo:
        return Icons.domain_outlined;
      case OfficeType.district:
        return Icons.location_city_outlined;
      case OfficeType.eSevai:
        return Icons.computer_outlined;
    }
  }

  void _copyValue(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$label copied to clipboard')),
    );
  }

  Future<void> _showOfficeDetails(GovernmentOffice office) async {
    setState(() => _focusedOffice = office);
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
                    child: Icon(_iconForType(office.type), color: colors.onPrimaryContainer),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          office.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        Row(
                          children: [
                            Text(office.type.label, style: Theme.of(context).textTheme.labelMedium),
                            if (office.isVerified) ...[
                              const SizedBox(width: 6),
                              Icon(Icons.verified, size: 15, color: Colors.green.shade700),
                              const SizedBox(width: 2),
                              Text(
                                'Verified',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.green.shade700,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.location_on_outlined),
                title: Text(office.address),
                subtitle: Text('GPS: ${office.coordinatesLabel} · ${office.distanceKm.toStringAsFixed(1)} km away'),
                trailing: IconButton(
                  tooltip: 'Copy address',
                  onPressed: () => _copyValue('Address', office.address),
                  icon: const Icon(Icons.copy, size: 18),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.phone_outlined),
                title: Text(office.phone),
                subtitle: Text(office.hours),
                trailing: IconButton(
                  tooltip: 'Copy phone',
                  onPressed: () => _copyValue('Phone', office.phone),
                  icon: const Icon(Icons.copy, size: 18),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.email_outlined),
                title: Text(office.email),
                trailing: IconButton(
                  tooltip: 'Copy email',
                  onPressed: () => _copyValue('Email', office.email),
                  icon: const Icon(Icons.copy, size: 18),
                ),
              ),
              const SizedBox(height: 8),
              Text('Available Services', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: office.services
                    .map((s) => Chip(visualDensity: VisualDensity.compact, label: Text(s)))
                    .toList(),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  _copyValue('Directions link', office.directionsUrl);
                  Navigator.pop(sheetContext);
                },
                icon: const Icon(Icons.directions_outlined),
                label: const Text('Copy Map Directions Link'),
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
    final results = _service.search(
      query: _searchController.text,
      type: _selectedType,
    );
    final activePin = _focusedOffice ?? (results.isNotEmpty ? results.first : null);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Office Finder'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search office, service, or address...',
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
                    selected: _selectedType == null,
                    onSelected: (_) => setState(() => _selectedType = null),
                  ),
                ),
                ...OfficeType.values.map(
                  (type) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(type.label),
                      selected: _selectedType == type,
                      onSelected: (selected) => setState(
                        () => _selectedType = selected ? type : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (activePin != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.map_outlined, color: colors.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Map Preview · ${activePin.distanceKm.toStringAsFixed(1)} km away',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      Chip(
                        visualDensity: VisualDensity.compact,
                        label: Text(activePin.type.label),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    activePin.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Pin: ${activePin.coordinatesLabel}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: () => _copyValue('Directions link', activePin.directionsUrl),
                        icon: const Icon(Icons.directions, size: 18),
                        label: const Text('Directions'),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: () => _copyValue('Phone', activePin.phone),
                        icon: const Icon(Icons.phone_outlined, size: 18),
                        label: const Text('Call Info'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          Text(
            '${results.length} verified office${results.length == 1 ? '' : 's'} found',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          ...results.map(
            (office) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                onTap: () => _showOfficeDetails(office),
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Icon(_iconForType(office.type), color: colors.onPrimaryContainer),
                ),
                title: Row(
                  children: [
                    Expanded(
                      child: Text(
                        office.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    if (office.isVerified)
                      Icon(Icons.verified, size: 16, color: Colors.green.shade700),
                  ],
                ),
                subtitle: Text(
                  '${office.type.label} · ${office.distanceKm.toStringAsFixed(1)} km · ${office.phone}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.chevron_right),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
