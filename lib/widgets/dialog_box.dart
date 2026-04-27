import 'package:crud_with_api/widgets/build_text_field.dart';
import 'package:flutter/material.dart';

class DialogBox extends StatefulWidget {
  const DialogBox({super.key});

  @override
  State<DialogBox> createState() => _DialogBoxState();
}

class _DialogBoxState extends State<DialogBox> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _priceTEController = TextEditingController();
  final TextEditingController _qtyTEController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      backgroundColor: Colors.white,
      elevation: 4,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Add Product',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffE6733A),
                ),
              ),
              const SizedBox(height: 16),
              BuildTextField(
                hintText: 'Add Product Name',
                labelText: 'Add Product Name',
                errorText: 'Please Enter Product Name',
                controller: _nameTEController,
                keyboardType: TextInputType.text,
              ),

              const SizedBox(height: 16),

              BuildTextField(
                hintText: 'Add Product Price',
                labelText: 'Add Product Price',
                errorText: 'Please Enter Product Price',
                controller: _priceTEController,
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 16),

              BuildTextField(
                hintText: 'Add Product Quantity',
                labelText: 'Add Product Quantity',
                errorText: 'Please Enter Product Quantity',
                controller: _qtyTEController,
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Successfully Saved')),
                        );
                        Navigator.pop(context);
                      } else {
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     SnackBar(
                        //       content: Text('Please Fill All Fields'),
                        //   ),
                        // );
                        buildShowAlertBox(context);
                      }
                    },
                    child: Text('Save'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<dynamic> buildShowAlertBox(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Error',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          content: Text(
            'Please Fill All Fields',
            style: TextStyle(color: Colors.black, fontSize: 18),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
