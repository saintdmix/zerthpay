import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';

import '../../../widgets/appbar/appbar_widget.dart';
import '../../../widgets/buttons/primary_button.dart';

class PdfViewerView extends StatefulWidget {
  final String file;
  final String name;

  const PdfViewerView({super.key, required this.file, required this.name});

  @override
  State<StatefulWidget> createState() => _PdfViewerView();
}

class _PdfViewerView extends State<PdfViewerView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: widget.name,
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          height: 680.h,
          child: Column(
            children: [
              Expanded(
                child: PDFView(
                  filePath: widget.file,
                ),
              ),
              SizedBox(
                height: 16.h,
              ),
              Row(
                children: [
                  const SizedBox(width: 16),
                  Expanded(
                    child: PrimaryButton(
                      title: "Share",
                      onPressed: () {
                        Share.shareXFiles([XFile(widget.file)],
                            subject: widget.name);
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: PrimaryButton(
                      title: "Report",
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
              ),
              SizedBox(
                height: 24.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
