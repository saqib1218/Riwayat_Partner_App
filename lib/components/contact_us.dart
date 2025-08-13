import 'package:flutter/material.dart';
import 'package:riwayat_app/components/button.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  String? _selectedReason;
  String _message = '';

  List<String> reasons = ['OTP not received', 'Other'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: const EdgeInsets.all(40),
        height: 400,
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButtonFormField(
              value: _selectedReason,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                label: Text(
                  'Reason',
                  style: TextStyle(
                    color: Color(0xff600e10),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              items: reasons.map((item) {
                return DropdownMenuItem<String>(value: item, child: Text(item));
              }).toList(),
              onChanged: (value) {
                setState() {
                  _selectedReason = value!;
                }
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              maxLength: 100,
              maxLines: 4,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                hintText: 'Add details here...',
                hintStyle: TextStyle(color: Color(0xff9c9c9c)),
                label: Text(
                  'Message',
                  style: TextStyle(
                    color: Color(0xff600e10),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              onTapOutside: (PointerDownEvent event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              // validator: (value) {
              //   if (value == null || value.isEmpty) {
              //     return 'Enter message';
              //   }
              //   return null;
              // },
              onSaved: (value) {
                _message = value!;
              },
            ),
            SizedBox(height: 30),
            Button(
              text: "Submit",
              textColor: Colors.white,
              color: Color(0xffd25f1e),
              onTap: () => {
              },
            ),
          ],
        ),
      ),
    );
  }
}
