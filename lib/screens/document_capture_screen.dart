
import 'package:flutter/material.dart';
import 'package:myapp/services/translation_service.dart';
import 'package:myapp/utils/colors.dart';
import 'package:provider/provider.dart';

class DocumentCaptureScreen extends StatefulWidget {
  const DocumentCaptureScreen({super.key});

  @override
  State<DocumentCaptureScreen> createState() => _DocumentCaptureScreenState();
}

class _DocumentCaptureScreenState extends State<DocumentCaptureScreen> {
  bool _hasCaptured = false;

  void _capture() {
    setState(() {
      _hasCaptured = true;
    });
  }

  void _retake() {
    setState(() {
      _hasCaptured = false;
    });
  }

  void _usePhoto() {
    Navigator.pushNamed(context, '/document_result');
  }

  @override
  Widget build(BuildContext context) {
    final tr = Provider.of<TranslationService>(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                tr.translate('positionInFrame'),
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            Expanded(
              child: _hasCaptured ? _buildPreview(tr) : _buildCameraView(),
            ),
            _buildControls(tr),
          ],
        ),
      ),
    );
  }

  Widget _buildCameraView() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 2, style: BorderStyle.solid),
          borderRadius: BorderRadius.circular(12)
        ),
        child: const Center(
          child: Icon(Icons.camera_alt_outlined, color: Colors.white, size: 80),
        ),
      ),
    );
  }

  Widget _buildPreview(TranslationService tr) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Container(
        color: Colors.grey[800],
        child: Center(
          child: Text(tr.translate('capturedImagePlaceholder'), style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  Widget _buildControls(TranslationService tr) {
    if (_hasCaptured) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: _retake,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black),
              child: Text(tr.translate('retake')),
            ),
            ElevatedButton(
              onPressed: _usePhoto,
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue, foregroundColor: Colors.white),
              child: Text(tr.translate('usePhoto')),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.photo_library, color: Colors.white, size: 30)),
          GestureDetector(
            onTap: _capture,
            child: Container(
              height: 70, 
              width: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: AppColors.primaryBlue, width: 4)
              ),
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.flash_on, color: Colors.white, size: 30)),
        ],
      ),
    );
  }
}
