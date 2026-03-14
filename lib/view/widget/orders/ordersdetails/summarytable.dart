import 'package:admin_e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Summarytable extends StatelessWidget {
  const Summarytable({
    super.key,
    required this.subtotalprice,
    required this.shippingprice,
    required this.discount,
    required this.totalprice,
  });
  final String subtotalprice;
  final String shippingprice;
  final String discount;
  final String totalprice;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Summary",
              style: TextStyle(
                color: colorApp.primary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),

            // Row: Subtotal
            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Subtotal",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
                Text(
                  subtotalprice,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Shipping",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
                Text(
                  shippingprice,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),

            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Discount",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
                Text(
                  "$discount \$",
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Divider(color: Colors.grey.shade300),
            const SizedBox(height: 10),

            // Row: Total
            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Total",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                Text(
                  "$totalprice \$",
                  style: TextStyle(
                    color: colorApp.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
