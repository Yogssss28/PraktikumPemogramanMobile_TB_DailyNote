import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/note_model.dart';
import '../services/note_service.dart';
import '../widgets/dialogs.dart';
import 'edit_note_screen.dart';

const _kPrimary = Color(0xFF4B44D6);
const _kRed = Color(0xFFE53935);

class DetailScreen extends StatefulWidget {
  final NoteModel note;
  const DetailScreen({super.key, required this.note});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _noteService = NoteService();

  String _formatFull(dynamic ts) {
    if (ts == null) return '';
    final dt = ts.toDate() as DateTime;
    try {
      final day = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(dt);
      final time = DateFormat('HH.mm').format(dt);
      return '$day · $time';
    } catch (_) {
      return DateFormat('d MMMM yyyy · HH.mm').format(dt);
    }
  }

  Future<void> _hapus() async {
  final ok = await showDeleteDialog(context);
  if (ok == true) {
    await _noteService.hapusCatatan(widget.note.id);
    if (mounted) {
      Navigator.pop(context);
    }
  }
}

  Future<void> _edit() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditNoteScreen(note: widget.note)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.black87, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Detail catatan',
            style: TextStyle(
                color: Colors.black87,
                fontSize: 17,
                fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _formatFull(widget.note.createdAt),
              style: TextStyle(fontSize: 13, color: Colors.grey[400]),
            ),
            const SizedBox(height: 12),
            Text(
              widget.note.title,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              widget.note.content,
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  height: 1.6),
            ),
          ],
        ),
      ),

      // ── Bottom buttons ────────────────────────────────────────────────────
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _edit,
                icon: const Text('✏️'),
                label: const Text('Edit',
                    style: TextStyle(
                        color: _kPrimary, fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEEEDFB),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _hapus,
                icon: const Text('🗑️'),
                label: const Text('Hapus',
                    style: TextStyle(
                        color: _kRed, fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFEBEE),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
