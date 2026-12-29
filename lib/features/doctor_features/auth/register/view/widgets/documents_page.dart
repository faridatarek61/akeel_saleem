import 'package:akel_saleem/core/data/auth_paramter.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/screens/register_page_layout.dart';
import 'package:akel_saleem/features/doctor_features/auth/register/view/widgets/helper.dart';
import 'package:akel_saleem/utils/style/color_manager.dart';
import 'package:file_selector/file_selector.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DocumentsPage extends StatefulWidget {
  final AuthParameter params;
  final bool isLoading;
  final ValueChanged<AuthParameter> onSubmit;

  const DocumentsPage({
    super.key,
    required this.params,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<DocumentsPage> createState() => _DocumentsPageState();
}

class _DocumentsPageState extends State<DocumentsPage> {
  static const int _maxBytes = 5 * 1024 * 1024;

  late String? _license = widget.params.licenseFilePath;
  late String? _identity = widget.params.identityFilePath;
  late String? _certificates = widget.params.certificatesFilePath;

  Future<String?> _pick() async {
    const documents = XTypeGroup(
      label: 'documents',
      extensions: ['pdf', 'jpg', 'jpeg', 'png'],
      mimeTypes: ['application/pdf', 'image/jpeg', 'image/png'],
    );

    final XFile? file = await openFile(acceptedTypeGroups: [documents]);
    if (file == null) return null;

    final size = await file.length();
    if (size > _maxBytes) {
      if (mounted) {
        showRegisterMessage(context, context.tr('maxFileSize5Mb'));
      }
      return null;
    }
    return file.path;
  }  void _submit() {
    if (_license == null || _identity == null || _certificates == null) {
      showRegisterMessage(context, context.tr('uploadAllRequiredDocs'));
      return;
    }

    widget.onSubmit(
      widget.params.copyWith(
        licenseFilePath: _license,
        identityFilePath: _identity,
        certificatesFilePath: _certificates,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RegisterPageLayout(
      title: context.tr('documents'),
      subtitle: context.tr('uploadRequiredDocs'),
      isLoading: widget.isLoading,
      onPressed: _submit,
      children: [
        _UploadTile(
          title: context.tr('medicalLicense'),
          isUploaded: _license != null,
          onTap: () async {
            final path = await _pick();
            if (path != null) setState(() => _license = path);
          },
        ),
        const SizedBox(height: 12),
        _UploadTile(
          title: context.tr('personalId'),
          isUploaded: _identity != null,
          onTap: () async {
            final path = await _pick();
            if (path != null) setState(() => _identity = path);
          },
        ),
        const SizedBox(height: 12),
        _UploadTile(
          title: context.tr('academicCertificates'),
          isUploaded: _certificates != null,
          onTap: () async {
            final path = await _pick();
            if (path != null) setState(() => _certificates = path);
          },
        ),
      ],
    );
  }
}

class _UploadTile extends StatelessWidget {
  final String title;
  final bool isUploaded;
  final VoidCallback onTap;

  const _UploadTile({
    required this.title,
    required this.isUploaded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF1FA67A);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isUploaded ? const Color(0xFFE6F6EF) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUploaded ? green.withValues(alpha: 0.4) : Colors.white,
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.description_outlined, color: Colors.grey.shade600),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: regBold(13)),
                  const SizedBox(height: 2),
                  Text(
                    isUploaded ? context.tr('uploaded') : context.tr('uploadHint'),
                    style: regGrey(11),
                  ),
                ],
              ),
            ),
            CircleAvatar(
              radius: 20,
              backgroundColor: isUploaded ? green : ColorManager.linear3,
              child: Icon(
                isUploaded ? Icons.check : Icons.cloud_upload_outlined,
                size: 20,
                color: isUploaded ? Colors.white : ColorManager.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}