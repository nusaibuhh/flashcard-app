import 'package:flutter/material.dart';
import 'package:pixel_study/domain/models/deck.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';
import 'package:pixel_study/ui/core/widgets/pixel_art_painters.dart';
import 'package:pixel_study/ui/core/widgets/pixel_button.dart';

class NewDeckResult {
  const NewDeckResult({
    required this.title,
    required this.cardCount,
    required this.iconType,
  });

  final String title;
  final int cardCount;
  final DeckIconType iconType;
}

/// Frontend-only dialog for creating a new mock flashcard deck.
class NewDeckDialog extends StatefulWidget {
  const NewDeckDialog({super.key});

  @override
  State<NewDeckDialog> createState() => _NewDeckDialogState();
}

class _NewDeckDialogState extends State<NewDeckDialog> {
  final _titleController = TextEditingController();
  final _countController = TextEditingController(text: '40');
  DeckIconType _selectedIcon = DeckIconType.shield;
  String? _errorText;

  @override
  void dispose() {
    _titleController.dispose();
    _countController.dispose();
    super.dispose();
  }

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _errorText = 'Please enter a deck title.');
      return;
    }
    final count = int.tryParse(_countController.text.trim()) ?? 40;
    Navigator.of(context).pop(
      NewDeckResult(
        title: title,
        cardCount: count.clamp(1, 999),
        iconType: _selectedIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Create New Deck',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: PixelColors.textPrimary,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Deck Title',
                hintText: 'e.g. ITIL 4 Foundation',
                errorText: _errorText,
                filled: true,
                fillColor: PixelColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _countController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Card Count',
                filled: true,
                fillColor: PixelColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Choose Icon',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: PixelColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: DeckIconType.values.map((type) {
                final selected = type == _selectedIcon;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIcon = type),
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected
                            ? PixelColors.coralPrimary
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: PixelDeckIcon(iconType: type, size: 42),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        PixelButton(
          label: 'Add Deck',
          height: 40,
          horizontalPadding: 18,
          fontSize: 14,
          onPressed: _submit,
        ),
      ],
    );
  }
}
