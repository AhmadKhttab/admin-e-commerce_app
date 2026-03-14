import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Itemstable extends StatelessWidget {
  const Itemstable({super.key, required this.items});

  /// كل عنصر عبارة عن: name / qty / price
  final List<Map<String, String>> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Items",
              style: TextStyle(
                color: colorApp.primary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),

            Table(
              columnWidths: const {
                0: FlexColumnWidth(5),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(3),
              },
              border: TableBorder(
                horizontalInside: BorderSide(color: Colors.grey.shade200),
                top: BorderSide(color: Colors.grey.shade200),
                bottom: BorderSide(color: Colors.grey.shade200),
                left: BorderSide(color: Colors.grey.shade200),
                right: BorderSide(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(12),
              ),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              children: [
                // ✅ Header Row (مرة واحدة)
                TableRow(
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: colorApp.primary.withOpacity(.08),
                  ),
                  children: [
                    _cell("Item", align: TextAlign.start, isHeader: true),
                    _cell("QTY", align: TextAlign.center, isHeader: true),
                    _cell("Price", align: TextAlign.end, isHeader: true),
                  ],
                ),

                // ✅ Rows لكل العناصر
                ...items.map((e) {
                  final name = e["name"] ?? "—";
                  final qty = e["qty"] ?? "0";
                  final price = e["price"] ?? "0";

                  return TableRow(
                    children: [
                      _cell(name, align: TextAlign.start, bold: true),
                      _cell(qty, align: TextAlign.center, bold: true),
                      _cell(
                        price,
                        align: TextAlign.end,
                        bold: true,
                        primary: true,
                      ),
                    ],
                  );
                }).toList(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _cell(
    String text, {
    required TextAlign align,
    bool isHeader = false,
    bool bold = false,
    bool primary = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Text(
        text,
        textAlign: align,
        style: TextStyle(
          color: isHeader || primary ? colorApp.primary : null,
          fontWeight: isHeader || bold ? FontWeight.bold : FontWeight.w600,
        ),
      ),
    );
  }
}
