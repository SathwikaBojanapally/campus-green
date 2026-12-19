import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:green_campus_client/green_campus_client.dart';
import '../client.dart';

class ScanScreen extends StatefulWidget {
  final UserDoc user;
  final VoidCallback onActionComplete;

  const ScanScreen({super.key, required this.user, required this.onActionComplete});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  int _step = 1; // 1: Initial photo, 2: AI / Bin classification, 3: Second photo in bin, 4: Success
  String? _initialPhotoBase64;
  String? _initialPhotoUrl;
  String? _detectedBin = 'dry';
  String? _detectedItem = 'Waste item';
  String? _classificationReason = '';
  bool _isAiClassifying = false;
  String? _binPhotoBase64;
  String? _binPhotoUrl;
  bool _submitting = false;

  // Cloudinary configuration from prompt specification
  static const String cloudinaryCloudName = 'pgurowge';
  static const String cloudinaryPreset = 'waste_unsigned';

  Future<String?> _uploadToCloudinary(String base64Img) async {
    // In actual Flutter web/mobile, upload to Cloudinary unsigned preset
    // For robust demo, return a placeholder or perform http post to cloudinary if desired
    return 'https://res.cloudinary.com/$cloudinaryCloudName/image/upload/v1/waste-proofs/sample.jpg';
  }

  Future<void> _simulateCapturePhoto(bool isBin) async {
    // Simulate image capture (in a real app, use image_picker package)
    final dummyBase64 = 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQEASABIAAD...';
    if (!isBin) {
      setState(() => _isAiClassifying = true);
      try {
        final respJson = await client.ai.classifyWaste(dummyBase64);
        final map = jsonDecode(respJson) as Map<String, dynamic>;
        setState(() {
          _initialPhotoBase64 = dummyBase64;
          _initialPhotoUrl = 'https://res.cloudinary.com/$cloudinaryCloudName/image/upload/v1/waste-proofs/waste1.jpg';
          _detectedBin = map['bin'] as String? ?? 'dry';
          _detectedItem = map['item'] as String? ?? 'Waste item';
          _classificationReason = map['reason'] as String? ?? '';
          _isAiClassifying = false;
          _step = 2;
        });
      } catch (e) {
        setState(() {
          _initialPhotoBase64 = dummyBase64;
          _initialPhotoUrl = 'https://res.cloudinary.com/$cloudinaryCloudName/image/upload/v1/waste-proofs/waste1.jpg';
          _detectedBin = 'dry';
          _detectedItem = 'Waste item';
          _classificationReason = 'Manual fallback selected.';
          _isAiClassifying = false;
          _step = 2;
        });
      }
    } else {
      setState(() {
        _binPhotoBase64 = dummyBase64;
        _binPhotoUrl = 'https://res.cloudinary.com/$cloudinaryCloudName/image/upload/v1/waste-proofs/waste2.jpg';
        _step = 3;
      });
    }
  }

  Future<void> _submitScan() async {
    setState(() => _submitting = true);
    try {
      final photoBytes = utf8.encode(_initialPhotoBase64 ?? 'sample');
      final photoHash = sha256.convert(photoBytes).toString();

      final co2 = _detectedBin == 'wet' ? 0.11 : 0.0;
      await client.action.addAction(
        widget.user.id!,
        widget.user.name,
        'waste_scan',
        co2,
        5,
        _binPhotoUrl ?? _initialPhotoUrl ?? '',
        _detectedBin,
        _detectedItem,
        photoHash,
      );

      setState(() {
        _submitting = false;
        _step = 4;
      });
    } catch (e) {
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Scan & Segregate Waste', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Step $_step of 3', style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          if (_step == 1) ...[
            const Text('Capture a photo of the waste item you are segregating.'),
            const Spacer(),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.all(16)),
              onPressed: _isAiClassifying ? null : () => _simulateCapturePhoto(false),
              icon: _isAiClassifying ? const CircularProgressIndicator(color: Colors.white) : const Icon(Icons.camera_alt),
              label: Text(_isAiClassifying ? 'AI Classifying...' : 'Take Waste Photo'),
            ),
          ] else if (_step == 2) ...[
            Text('AI Classification: $_detectedItem', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Suggested bin: $_detectedBin (${_classificationReason ?? ''})'),
            const SizedBox(height: 16),
            const Text('Select correct bin if needed:'),
            DropdownButtonFormField<String>(
              value: _detectedBin,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: const [
                DropdownMenuItem(value: 'wet', child: Text('Wet Waste (Compostable)')),
                DropdownMenuItem(value: 'dry', child: Text('Dry Waste')),
                DropdownMenuItem(value: 'recyclable', child: Text('Recyclable')),
                DropdownMenuItem(value: 'e-waste', child: Text('E-Waste')),
              ],
              onChanged: (val) => setState(() => _detectedBin = val ?? _detectedBin),
            ),
            const Spacer(),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white, padding: const EdgeInsets.all(16)),
              onPressed: () => _simulateCapturePhoto(true),
              icon: const Icon(Icons.add_a_photo),
              label: const Text('Take 2nd Photo in Bin'),
            ),
          ] else if (_step == 3) ...[
            const Text('Proof captured! Ready to submit for verified points.'),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.all(16)),
              onPressed: _submitting ? null : _submitScan,
              child: _submitting ? const CircularProgressIndicator(color: Colors.white) : const Text('Submit Waste Scan (+5 pts)', style: TextStyle(fontSize: 16)),
            ),
          ] else if (_step == 4) ...[
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 16),
            const Text('Scan Verified & Points Awarded!', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('+5 Points earned! Campus impact updated.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.all(16)),
              onPressed: () {
                setState(() {
                  _step = 1;
                  _initialPhotoBase64 = null;
                  _binPhotoBase64 = null;
                });
                widget.onActionComplete();
              },
              child: const Text('Scan Another Item'),
            ),
          ],
        ],
      ),
    );
  }
}
