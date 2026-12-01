import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: Icon(
        Icons.filter_center_focus,
      ),
      onPressed: () {
        print('Botó polsat!');
        // String barcodeScanRes = 'http://paucasesnovescifp.cat';
        String barcodeScanRes = 'geo:39.7253953,2.9146821';

        final scanListProvider = Provider.of<ScanListProvider>(context, listen: false);

        scanListProvider.nouScan(barcodeScanRes);
      },
    );
  }
}
