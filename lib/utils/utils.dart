
import 'package:flutter/material.dart';
import 'package:qr_scan/models/scan_model.dart';
import 'package:url_launcher/url_launcher.dart';

void launchUrlScan(BuildContext context, ScanModel scan) async {
  final url = Uri.parse(scan.valor);

  if (scan.tipus == 'geo') {
    Navigator.pushNamed(context, 'mapa', arguments: scan);
  } else if (scan.tipus == 'http') {
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}