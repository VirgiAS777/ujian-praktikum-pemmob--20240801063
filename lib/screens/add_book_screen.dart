import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/book.dart';
import '../services/location_service.dart';

class AddBookScreen extends StatefulWidget {
  final Future<void> Function(Book) onSave;
  const AddBookScreen({super.key, required this.onSave});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _locationService = LocationService();

  double _latitude = 0.0;
  double _longitude = 0.0;
  bool _isGettingLocation = false;
  bool _isSubmitting = false;

  Future<void> _fetchLocation() async {
    setState(() => _isGettingLocation = true);
    try {
      final coords = await _locationService.getCurrentCoordinates();
      if (!mounted) return;
      setState(() {
        _latitude = coords['latitude'] ?? 0.0;
        _longitude = coords['longitude'] ?? 0.0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Koordinat: $_latitude, $_longitude')),
      );
    } finally {
      if (mounted) setState(() => _isGettingLocation = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    try {
      final newBook = Book(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: _titleController.text.trim(),
        author: _authorController.text.trim(),
        isRead: false,
        latitude: _latitude,
        longitude: _longitude,
      );
      await widget.onSave(newBook);
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.addBook)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: l10n.title, hintText: l10n.enterBookTitle, border: const OutlineInputBorder()),
                validator: (val) => (val == null || val.trim().isEmpty) ? l10n.enterBookTitle : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _authorController,
                decoration: InputDecoration(labelText: l10n.author, hintText: l10n.enterAuthorName, border: const OutlineInputBorder()),
                validator: (val) => (val == null || val.trim().isEmpty) ? l10n.enterAuthorName : null,
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.location_on, color: Colors.teal),
                  title: Text(l10n.location),
                  subtitle: Text('Lat: $_latitude, Lng: $_longitude'),
                  trailing: _isGettingLocation
                      ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
                      : TextButton(onPressed: _fetchLocation, child: Text(l10n.getLocation)),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _isSubmitting ? null : _submit,
                child: _isSubmitting
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : Text(l10n.saveBook),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
