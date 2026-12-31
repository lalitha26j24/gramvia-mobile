import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/scanned_document.dart';
import '../services/document_scanner_service.dart';

class DocumentScannerScreen extends StatefulWidget {
  const DocumentScannerScreen({super.key});

  @override
  State<DocumentScannerScreen> createState() => _DocumentScannerScreenState();
}

class _DocumentScannerScreenState extends State<DocumentScannerScreen> {
  final _service = DocumentScannerService.instance;
  final _searchController = TextEditingController();

  List<ScannedDocument> _documents = const [];
  DocumentCategory? _selectedCategory;
  String _selectedFolder = 'All';
  bool _loading = true;
  bool _flashEnabled = false;
  bool _autoEdgeDetect = true;

  @override
  void initState() {
    super.initState();
    _loadDocuments();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadDocuments() async {
    final loaded = await _service.loadDocuments();
    if (!mounted) return;
    setState(() {
      _documents = loaded;
      _loading = false;
    });
  }

  List<ScannedDocument> get _filteredDocuments {
    final query = _searchController.text.trim().toLowerCase();
    return _documents.where((doc) {
      if (_selectedCategory != null && doc.category != _selectedCategory) {
        return false;
      }
      if (_selectedFolder != 'All' && doc.folder != _selectedFolder) {
        return false;
      }
      if (query.isEmpty) return true;
      return doc.title.toLowerCase().contains(query) ||
          doc.ocrText.toLowerCase().contains(query) ||
          doc.folder.toLowerCase().contains(query) ||
          doc.tags.any((t) => t.toLowerCase().contains(query));
    }).toList();
  }

  Future<void> _persistAndRefresh(List<ScannedDocument> updated) async {
    setState(() => _documents = updated);
    await _service.saveDocuments(updated);
  }

  Future<void> _openCameraScannerSheet() async {
    final preset = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final colors = Theme.of(context).colorScheme;
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.document_scanner_outlined),
                      const SizedBox(width: 8),
                      Text(
                        'Camera Scanner',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Toggle flash',
                        onPressed: () {
                          setState(() => _flashEnabled = !_flashEnabled);
                          setSheetState(() {});
                        },
                        icon: Icon(_flashEnabled ? Icons.flash_on : Icons.flash_off),
                      ),
                      IconButton(
                        tooltip: 'Auto edge detection',
                        onPressed: () {
                          setState(() => _autoEdgeDetect = !_autoEdgeDetect);
                          setSheetState(() {});
                        },
                        icon: Icon(
                          _autoEdgeDetect ? Icons.crop_free : Icons.crop,
                          color: _autoEdgeDetect ? colors.primary : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 190,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _autoEdgeDetect ? colors.primary : Colors.white24,
                        width: 2,
                      ),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 220,
                          height: 130,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.greenAccent, width: 1.5),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.center_focus_strong, color: Colors.greenAccent, size: 36),
                              SizedBox(height: 8),
                              Text(
                                'Align document inside frame',
                                style: TextStyle(color: Colors.white70, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 10,
                          left: 12,
                          child: Chip(
                            visualDensity: VisualDensity.compact,
                            label: Text(_autoEdgeDetect ? 'Edge Detect ON' : 'Manual Crop'),
                          ),
                        ),
                        if (_flashEnabled)
                          const Positioned(
                            top: 14,
                            right: 14,
                            child: Icon(Icons.flash_on, color: Colors.amber, size: 20),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Capture & run OCR',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        onPressed: () => Navigator.pop(sheetContext, 'receipt'),
                        icon: const Icon(Icons.receipt_long),
                        label: const Text('Scan Receipt'),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: () => Navigator.pop(sheetContext, 'certificate'),
                        icon: const Icon(Icons.workspace_premium),
                        label: const Text('Scan Certificate'),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: () => Navigator.pop(sheetContext, 'invoice'),
                        icon: const Icon(Icons.request_quote),
                        label: const Text('Scan Invoice'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.pop(sheetContext, 'id'),
                        icon: const Icon(Icons.badge_outlined),
                        label: const Text('Scan ID'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.pop(sheetContext, 'letter'),
                        icon: const Icon(Icons.mail_outline),
                        label: const Text('Scan Notice'),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (preset == null || !mounted) return;

    final ocrText = _service.extractOcrFromPreset(preset);
    final classification = _service.classifyDocument(ocrText, title: preset);
    final title = '${classification.category.label} ${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}';

    final newDoc = ScannedDocument(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      category: classification.category,
      confidence: classification.confidence,
      ocrText: ocrText,
      folder: classification.suggestedFolder,
      createdAt: DateTime.now(),
      isEncrypted: true,
      tags: classification.suggestedTags,
    );

    await _persistAndRefresh([newDoc, ..._documents]);
    if (!mounted) return;
    await _showDocumentPreview(newDoc);
  }

  Future<void> _showDocumentPreview(ScannedDocument doc) async {
    final titleController = TextEditingController(text: doc.title);
    var selectedFolder = doc.folder;
    var selectedCategory = doc.category;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final colors = Theme.of(context).colorScheme;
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
                        Icon(Icons.lock_outline, size: 18, color: colors.primary),
                        const SizedBox(width: 6),
                        Text(
                          'Encrypted Vault Preview',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(color: colors.primary),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Toggle favorite',
                          onPressed: () async {
                            final updated = _documents
                                .map((d) => d.id == doc.id ? d.copyWith(isFavorite: !d.isFavorite) : d)
                                .toList();
                            await _persistAndRefresh(updated);
                            if (context.mounted) Navigator.pop(sheetContext);
                          },
                          icon: Icon(doc.isFavorite ? Icons.star : Icons.star_border),
                        ),
                        IconButton(
                          tooltip: 'Delete document',
                          onPressed: () async {
                            final updated = _documents.where((d) => d.id != doc.id).toList();
                            await _persistAndRefresh(updated);
                            if (context.mounted) Navigator.pop(sheetContext);
                          },
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Document Title',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<DocumentCategory>(
                            value: selectedCategory,
                            decoration: const InputDecoration(
                              labelText: 'Category',
                              border: OutlineInputBorder(),
                            ),
                            items: DocumentCategory.values
                                .map((c) => DropdownMenuItem(value: c, child: Text(c.label)))
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setSheetState(() => selectedCategory = value);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: DocumentScannerService.defaultFolders.contains(selectedFolder)
                                ? selectedFolder
                                : 'General',
                            decoration: const InputDecoration(
                              labelText: 'Folder',
                              border: OutlineInputBorder(),
                            ),
                            items: DocumentScannerService.defaultFolders
                                .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                                .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setSheetState(() => selectedFolder = value);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: [
                        Chip(
                          avatar: const Icon(Icons.auto_awesome, size: 16),
                          label: Text('AI Confidence: ${(doc.confidence * 100).round()}%'),
                        ),
                        Chip(
                          avatar: const Icon(Icons.shield_outlined, size: 16),
                          label: Text(doc.isEncrypted ? 'Encrypted Storage' : 'Unencrypted'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text('Extracted OCR Text', style: Theme.of(context).textTheme.titleMedium),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: doc.ocrText));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('OCR text copied to clipboard')),
                            );
                          },
                          icon: const Icon(Icons.copy, size: 16),
                          label: const Text('Copy'),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: SelectableText(
                        doc.ocrText,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: () async {
                        final updated = _documents
                            .map((d) => d.id == doc.id
                                ? d.copyWith(
                                    title: titleController.text.trim().isEmpty
                                        ? d.title
                                        : titleController.text.trim(),
                                    category: selectedCategory,
                                    folder: selectedFolder,
                                  )
                                : d)
                            .toList();
                        await _persistAndRefresh(updated);
                        if (context.mounted) Navigator.pop(sheetContext);
                      },
                      icon: const Icon(Icons.save_outlined),
                      label: const Text('Save Changes'),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );

    titleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final filtered = _filteredDocuments;

    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _openCameraScannerSheet,
          icon: const Icon(Icons.document_scanner),
          label: const Text('Scan'),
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
                        'Document Scanner',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'OCR, classification & encrypted vault',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                Chip(
                  avatar: Icon(Icons.lock, size: 16, color: colors.primary),
                  label: Text('${_documents.length}'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search titles, OCR text, folders...',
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
                  ...DocumentCategory.values.map(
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
                children: ['All', ...DocumentScannerService.defaultFolders].map((folder) {
                  final selected = _selectedFolder == folder;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(folder),
                      selected: selected,
                      onSelected: (_) => setState(() => _selectedFolder = folder),
                    ),
                  );
                }).toList(),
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
                    Icon(Icons.document_scanner_outlined, size: 48, color: colors.primary),
                    const SizedBox(height: 12),
                    Text(
                      'No scanned documents yet',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Tap Scan to capture a document with camera edge detection, OCR extraction, auto-classification, and secure local storage.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              )
            else
              ...filtered.map(
                (doc) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    onTap: () => _showDocumentPreview(doc),
                    leading: CircleAvatar(
                      backgroundColor: colors.primaryContainer,
                      child: Icon(Icons.description_outlined, color: colors.onPrimaryContainer),
                    ),
                    title: Row(
                      children: [
                        Expanded(
                          child: Text(
                            doc.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        if (doc.isFavorite)
                          const Icon(Icons.star, size: 16, color: Colors.amber),
                      ],
                    ),
                    subtitle: Text(
                      '${doc.category.label} · ${doc.folder} · ${(doc.confidence * 100).round()}% OCR',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.lock_outline, size: 18),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
