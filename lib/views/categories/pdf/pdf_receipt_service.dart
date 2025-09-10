import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/widgets.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_success_model.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/bll_response.dart';
import 'package:qrpay/backend/model/common/common_success_model.dart';

import '../../../routes/routes.dart';

class PdfReceiptService {
  Future<Uint8List> downloadEleReceipt(BillResponseModel details) async {
    final pdf = pw.Document();

    final logo =
        (await rootBundle.load('assets/logo/logo.png')).buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a5,
          margin: pw.EdgeInsets.zero,
          buildBackground: (context) => pw.Container(
            color: PdfColors.white,
          ),
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              headerItem(logo: logo, date: '', time: ''),
              pw.SizedBox(height: 24),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NGN ${NumberFormat.simpleCurrency(name: 'NGN', decimalDigits: 2).format("${details.data.billData?.metaData?.totalAmountPaid ?? 0.00}").replaceAll('₦', '')}",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                          fontSize: 20),
                      textAlign: pw.TextAlign.left,
                    ),
                    pw.SizedBox(height: 24.h),
                    pw.SizedBox(height: 24),
                    detailItem(
                      title: 'Bill Payment',
                      text: "Electricity",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Receipt Number',
                      text: "${details.data.billData?.metaData?.receiptNo}",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Units',
                      text: "${details.data.billData?.metaData?.units}",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Token',
                      text: "${details.data.billData?.metaData?.token}",
                    ),
                    pw.SizedBox(height: 16.h),
                    statusItem(
                      text: details.data.billData!.status!,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Transaction ID',
                      text: "${details.data.billData?.metaData?.orderId}",
                    ),
                    pw.SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<Uint8List> downloadTvReceipt(BillResponseModel details) async {
    final pdf = pw.Document();

    final logo =
        (await rootBundle.load('assets/logo/logo.png')).buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a5,
          margin: pw.EdgeInsets.zero,
          buildBackground: (context) => pw.Container(
            color: PdfColors.white,
          ),
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              headerItem(logo: logo, date: '', time: ''),
              pw.SizedBox(height: 24),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NGN ${NumberFormat.simpleCurrency(name: 'NGN', decimalDigits: 2).format("${details.data.billData?.metaData?.totalAmountPaid ?? 0.00}").replaceAll('₦', '')}",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                          fontSize: 20),
                      textAlign: pw.TextAlign.left,
                    ),
                    pw.SizedBox(height: 24.h),
                    pw.SizedBox(height: 24),
                    detailItem(
                      title: 'Bill Payment',
                      text: "Tv Suscription",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Receipt Number',
                      text: "${details.data.billData?.metaData?.receiptNo}",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Units',
                      text: "${details.data.billData?.metaData?.units}",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Token',
                      text: "${details.data.billData?.metaData?.token}",
                    ),
                    pw.SizedBox(height: 16.h),
                    statusItem(
                      text: details.data.billData!.status!,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Transaction ID',
                      text: "${details.data.billData?.metaData?.orderId}",
                    ),
                    pw.SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<Uint8List> downloadDataReceipt(DataSuccessModel details) async {
    final pdf = pw.Document();

    final logo =
        (await rootBundle.load('assets/logo/logo.png')).buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a5,
          margin: pw.EdgeInsets.zero,
          buildBackground: (context) => pw.Container(
            color: PdfColors.white,
          ),
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              headerItem(logo: logo, date: '', time: ''),
              pw.SizedBox(height: 24),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NGN ${NumberFormat.simpleCurrency(name: 'NGN', decimalDigits: 2).format("${details.data?.data?.amount ?? 0.00}").replaceAll('₦', '')}",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                          fontSize: 20),
                      textAlign: pw.TextAlign.left,
                    ),
                    pw.SizedBox(height: 24.h),
                    pw.SizedBox(height: 24),
                    detailItem(
                      title: 'Bill Payment',
                      text: "Data",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Receipt Number',
                      text: "${details.data?.data?.id}",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Phone Number',
                      text: "${details.data?.data?.receiver?.number}",
                    ),
                    pw.SizedBox(height: 16.h),
                    statusItem(
                      text: details.data!.data!.status!,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Transaction ID',
                      text: "${details.data?.data?.reference}",
                    ),
                    pw.SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<Uint8List> downloadTopupReceipt(
      CommonSuccessModel details, String amount, String number) async {
    final pdf = pw.Document();

    final logo =
        (await rootBundle.load('assets/logo/logo.png')).buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a5,
          margin: pw.EdgeInsets.zero,
          buildBackground: (context) => pw.Container(
            color: PdfColors.white,
          ),
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              headerItem(logo: logo, date: '', time: ''),
              pw.SizedBox(height: 24),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NGN ${NumberFormat.simpleCurrency(name: 'NGN', decimalDigits: 2).parse(amount ?? "0.00")}",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                          fontSize: 20),
                      textAlign: pw.TextAlign.left,
                    ),
                    pw.SizedBox(height: 24.h),
                    detailItem(
                      title: 'Bill Payment:',
                      text: "Airtime",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Phone Number:',
                      text: number,
                    ),
                    pw.SizedBox(height: 16.h),
                    statusItem(
                      text: details.message.success.first,
                    ),
                    pw.SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<Uint8List> downloadTransferReceipt(
    CommonSuccessModel details,
    String number,
    String amount,
    String ban,
    String remar,
    String recever,
  ) async {
    final pdf = pw.Document();

    final logo =
        (await rootBundle.load('assets/logo/logo.png')).buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a5,
          margin: pw.EdgeInsets.zero,
          buildBackground: (context) => pw.Container(
            color: PdfColors.white,
          ),
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              headerItem(logo: logo, date: '', time: ''),
              pw.SizedBox(height: 24),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NGN ${NumberFormat.simpleCurrency(name: 'NGN', decimalDigits: 2).parse(amount)}",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                          fontSize: 20),
                      textAlign: pw.TextAlign.left,
                    ),
                    pw.SizedBox(height: 24.h),
                    pw.SizedBox(height: 24),
                    /*  detailItem(
                      title: 'Receipt Number:',
                      text: "${''}",
                    ),
                  pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Sender:',
                      text: sender,
                    ),*/
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Beneficiary:',
                      text: recever,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Account Number:',
                      text: number,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Bank Name:',
                      text: ban,
                    ),
                    pw.SizedBox(height: 16.h),
                    statusItem(
                      text: details.message.success.first,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Remark:',
                      text: remar,
                    ),
                    pw.SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<Uint8List> downloadSendReceipt(
    CommonSuccessModel details,
    String amount,
    String remar,
    String recever,
  ) async {
    final pdf = pw.Document();

    final logo =
        (await rootBundle.load('assets/logo/logo.png')).buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a5,
          margin: pw.EdgeInsets.zero,
          buildBackground: (context) => pw.Container(
            color: PdfColors.white,
          ),
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              headerItem(logo: logo, date: '', time: ''),
              pw.SizedBox(height: 24),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NGN ${NumberFormat.simpleCurrency(name: 'NGN', decimalDigits: 2).parse(amount)}",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                          fontSize: 20),
                      textAlign: pw.TextAlign.left,
                    ),
                    pw.SizedBox(height: 24.h),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Beneficiary:',
                      text: recever,
                    ),
                    pw.SizedBox(height: 16.h),
                    statusItem(
                      text: details.message.success.first,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Remark:',
                      text: remar,
                    ),
                    pw.SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<Uint8List> downloadDepostReceipt(BillResponseModel details) async {
    final pdf = pw.Document();

    final logo =
        (await rootBundle.load('assets/logo/logo.png')).buffer.asUint8List();

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a6,
          margin: pw.EdgeInsets.zero,
          buildBackground: (context) => pw.Container(
            color: PdfColors.white,
          ),
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              headerItem(logo: logo, date: '2025-01-15', time: '18:20 pm'),
              pw.SizedBox(height: 24),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NGN ${NumberFormat.simpleCurrency(name: 'NGN', decimalDigits: 2).format("${details.data.billData?.metaData?.totalAmountPaid ?? 0.00}").replaceAll('₦', '')}",
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.black,
                      ),
                      textAlign: pw.TextAlign.left,
                    ),
                    pw.SizedBox(height: 24.h),
                    pw.SizedBox(height: 24),
                    detailItem(
                      title: 'Bill Payment',
                      text: "Electricity",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Receipt Number',
                      text: "${details.data.billData?.metaData?.receiptNo}",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Units',
                      text: "${details.data.billData?.metaData?.units}",
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'To',
                      text: "${details.data.billData?.metaData?.token}",
                    ),
                    statusItem(
                      text: details.data.billData!.status!,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Transaction ID',
                      text: "${details.data.billData?.metaData?.orderId}",
                    ),
                    pw.SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<Uint8List> downloadTransReceipt({required String status, required String remar, required String charges, required String amount, required String title, required String transac, required  DateTime date, required DateTime tme, required String recever, required String sender , required String toen, required String number}) async {
    final pdf = pw.Document();

    final logo = (await rootBundle.load('assets/logo/logo.png'))
        .buffer
        .asUint8List();

    pdf.addPage(
      pw.Page(
        pageTheme: pw.PageTheme(
          pageFormat: PdfPageFormat.a5,
          margin: pw.EdgeInsets.zero,
          buildBackground: (context) => pw.Container(
            color: PdfColors.white,
          ),
        ),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              headerItem(logo: logo,
                  date: DateFormat('yyyy-MM-dd').format(date),
                  time: DateFormat('hh:mm a').format(tme)),
              pw.SizedBox(height: 24),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "NGN ${NumberFormat.simpleCurrency(name: 'NGN', decimalDigits: 2).parse(amount.split(' ')[0])}",
                      style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                          fontSize: 20
                      ),
                      textAlign: pw.TextAlign.left,
                    ),
                    pw.SizedBox(height: 24.h),

                    pw.SizedBox(height: 24),
                    detailItem(
                      title: 'Receipt Number',
                      text: transac,
                    ),
                    pw.SizedBox(height: 16.h),
                    detailItem(
                      title: 'Type',
                      text: title,
                    ),
                    pw.SizedBox(height: 16.h),
                    charges == ''  ?  pw.SizedBox() :  detailItem(
                      title: 'Charges:',
                      text: recever,
                    ),
                    charges == ''  ?  pw.SizedBox() :  pw.SizedBox(height: 16.h),

                    sender == ''  ?  pw.SizedBox() : detailItem(
                      title: 'Sender:',
                      text: sender,
                    ),

                    sender == ''  ?  pw.SizedBox() :  pw.SizedBox(height: 16.h),

                    recever == ''  ?  pw.SizedBox() :  detailItem(
                      title: 'Beneficiary:',
                      text: recever,
                    ),
                    recever == ''  ?  pw.SizedBox() :  pw.SizedBox(height: 16.h),

                    toen == ''  ?  pw.SizedBox() :  detailItem(
                      title: 'token:',
                      text: recever,
                    ),
                    toen == ''  ?  pw.SizedBox() :  pw.SizedBox(height: 16.h),

                    number == ''  ?  pw.SizedBox() :  detailItem(
                      title: 'number:',
                      text: recever,
                    ),
                    number == ''  ?  pw.SizedBox() :  pw.SizedBox(height: 16.h),

                    remar == ''  ?  pw.SizedBox() :  detailItem(
                      title: 'remark:',
                      text: recever,
                    ),
                    remar == ''  ?  pw.SizedBox() :  pw.SizedBox(height: 16.h),

                    statusItem(
                      text: status,
                    ),

                    pw.SizedBox(height: 10.h),

                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
    return pdf.save();
  }

  Future<void> saveReceipt(String filename, Uint8List bytelist) async {
    final output = await getApplicationDocumentsDirectory();
    var filePath = "${output.absolute.path}/$filename.pdf";
    final file = File(filePath);
    await file.writeAsBytes(bytelist);
    //await OpenFilex.open(filePath);
    Get.toNamed(Routes.pdfViewer, arguments: [filePath, filename]);
  }

  pw.Padding headerItem({
    required Uint8List logo,
    required String date,
    required String time,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Image(
            pw.MemoryImage(logo),
            width: 200,
            height: 46,
            fit: pw.BoxFit.cover,
          ),
          pw.Column(
            children: [
              pw.Text(
                'Transaction Receipt',
                style: pw.TextStyle(
                  // font: font,
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 16,
                  color: PdfColors.black,
                ),
              ),
              pw.SizedBox(
                height: 4,
              ),
              pw.Text(
                "$date"
                " $time",
                style: pw.TextStyle(
                  //font: font,
                  fontWeight: pw.FontWeight.normal,
                  fontSize: 14,
                  color: PdfColors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  pw.Container detailItem({
    required String title,
    required String text,
  }) {
    return pw.Container(
      // height: 64.h,
      decoration: const pw.BoxDecoration(
        border: pw.Border(
            bottom: pw.BorderSide(
          color: PdfColor.fromInt(0xffEBEBF0),
        )),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                title,
                style: pw.TextStyle(
                  font: pw.Font.courier(),
                  fontSize: 14,
                  fontWeight: pw.FontWeight.normal,
                  color: PdfColors.black,
                ),
                textAlign: pw.TextAlign.left,
              ),
              pw.SizedBox(
                width: 4.h,
              ),
              pw.SizedBox(
                width: 325.w,
                child: pw.Text(
                  text,
                  style: pw.TextStyle(
                    font: pw.Font.courier(),
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                  textAlign: pw.TextAlign.left,
                  //softWrap: true,
                ),
              ),
            ],
          ),
          pw.SizedBox(height: 10),
        ],
      ),
    );
  }

  pw.Container statusItem({required String text}) {
    return pw.Container(
        decoration: const pw.BoxDecoration(
          border: pw.Border(
              bottom: pw.BorderSide(
            color: PdfColor.fromInt(0xffEBEBF0),
          )),
        ),
        child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Status:',
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontWeight: pw.FontWeight.normal,
                      font: pw.Font.courier(),
                      color: PdfColors.black,
                    ),
                    textAlign: pw.TextAlign.left,
                  ),
                  pw.SizedBox(width: 4),
                  pw.SizedBox(
                    width: 325,
                    child: pw.Text(
                      "${text.capitalizeFirst}",
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        font: pw.Font.courier(),
                        color: text.contains('fail')
                            ? PdfColors.red200
                            : PdfColors.green200,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  )
                ],
              ),
              pw.SizedBox(height: 10)
            ]));
  }
}
