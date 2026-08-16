import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

/// Shows a small bottom sheet letting the user pick Camera or Gallery,
/// then returns the picked image as a File (or null if cancelled).
Future<File?> showProfileImagePicker(BuildContext context) async {
  final picker = ImagePicker();

  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) => SafeArea(
      child: Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera, color: Color(0xff2563EB)),
            title: const Text("Take a photo"),
            onTap: () => Navigator.pop(ctx, ImageSource.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library, color: Color(0xff2563EB)),
            title: const Text("Choose from gallery"),
            onTap: () => Navigator.pop(ctx, ImageSource.gallery),
          ),
        ],
      ),
    ),
  );

  if (source == null) return null;

  final picked = await picker.pickImage(
    source: source,
    imageQuality: 80,
    maxWidth: 800,
  );

  if (picked == null) return null;
  return File(picked.path);
}
