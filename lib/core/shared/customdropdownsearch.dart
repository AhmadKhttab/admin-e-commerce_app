import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';

class Customdropdownsearch extends StatefulWidget {
  final String? title;
  final List<SelectedListItem> listdata;
  final TextEditingController dropdownSelectedName;
  final TextEditingController dropdownSelectedId;
  final bool isReadOnly;
  final IconData? icon;

  const Customdropdownsearch({
    super.key,
    this.title,
    required this.listdata,
    required this.dropdownSelectedName,
    required this.dropdownSelectedId,
    this.isReadOnly = true,
    this.icon,
  });

  @override
  State<Customdropdownsearch> createState() => _CustomdropdownsearchState();
}

class _CustomdropdownsearchState extends State<Customdropdownsearch> {
  void showDropDownSearch() {
    DropDownState(
      dropDown: DropDown(
        isDismissible: true,

        bottomSheetTitle: Text(
          widget.title ?? "",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),

        submitButtonText: 'Save',

        clearButtonText: 'Clear',

        submitButtonStyle: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff4E4BFF),
        ),

        data: widget.listdata,

        onSelected: (List<dynamic> selectedList) {
          if (selectedList.isNotEmpty) {
            final SelectedListItem item =
                selectedList.first as SelectedListItem;

            widget.dropdownSelectedName.text = item.data;
            widget.dropdownSelectedId.text = item.data;

            setState(() {});
          }
        },
      ),
    ).showModal(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// label
        Text(
          widget.title ?? "",
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: widget.dropdownSelectedName,
          readOnly: true,
          cursorColor: Colors.black,

          onTap: () {
            FocusScope.of(context).unfocus();
            showDropDownSearch();
          },

          decoration: InputDecoration(
            hintText: "${widget.title}",

            prefixIcon: Icon(widget.icon ?? Icons.category, color: Colors.grey),

            suffixIcon: const Icon(Icons.arrow_drop_down, color: Colors.grey),

            filled: true,
            fillColor: Colors.grey.shade100,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 14,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.blue),
            ),
          ),
        ),
      ],
    );
  }
}
