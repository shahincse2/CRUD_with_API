import 'package:crud_with_api/features/controller/product_controller.dart';
import 'package:crud_with_api/features/model/product_model.dart';
import 'package:crud_with_api/features/widgets/build_text_field.dart';
import 'package:flutter/material.dart';

class DialogBox extends StatefulWidget {
  const DialogBox({
    super.key,
    required this.dialogTitle,
    required this.productController,
    required this.buttonText,
    required this.productNameLabel,
    required this.productNameHintText,
    required this.productNameErrorText,
    required this.productPriceLabel,
    required this.productPriceHintText,
    required this.productPriceErrorText,
    required this.productTotalPriceLabel,
    required this.productTotalPriceHintText,
    required this.productTotalPriceErrorText,
    required this.productQtyLabel,
    required this.productQtyHintText,
    required this.productQtyErrorText,
    required this.productCodeLabel,
    required this.productCodeHintText,
    required this.productCodeErrorText,
    required this.productImageLabel,
    required this.productImageHintText,
    required this.productImageErrorText,
    this.product,
  });

  final ProductController productController;
  final String dialogTitle;
  final String buttonText;
  final Data? product;
  final String productNameLabel, productNameHintText, productNameErrorText;
  final String productPriceLabel, productPriceHintText, productPriceErrorText;
  final String productTotalPriceLabel,
      productTotalPriceHintText,
      productTotalPriceErrorText;
  final String productQtyLabel, productQtyHintText, productQtyErrorText;
  final String productCodeLabel, productCodeHintText, productCodeErrorText;
  final String productImageLabel, productImageHintText, productImageErrorText;

  @override
  State<DialogBox> createState() => _DialogBoxState();
}

class _DialogBoxState extends State<DialogBox> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // ৩টি আলাদা কন্ট্রোলার
  final TextEditingController _imgTEController = TextEditingController();
  final TextEditingController _nameTEController = TextEditingController();
  final TextEditingController _priceTEController = TextEditingController();
  final TextEditingController _totalPriceTEController = TextEditingController();
  final TextEditingController _qtyTEController = TextEditingController();
  final TextEditingController _productCodeTEController =
      TextEditingController();

  bool isSubmitting = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if(widget.product != null){
      _nameTEController.text = widget.product!.productName ?? '';
      _priceTEController.text = widget.product!.unitPrice ?? '';
      _totalPriceTEController.text = widget.product!.totalPrice ?? '';
      _qtyTEController.text = widget.product!.qty ?? '';
      _productCodeTEController.text = widget.product!.productCode ?? '';
      _imgTEController.text = widget.product!.img ?? '';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.dialogTitle,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xffE6733A),
                  ),
                ),
                const SizedBox(height: 24,),

                // Product ProductCode
                BuildTextField(
                  hintText: widget.productCodeHintText,
                  labelText: widget.productCodeLabel,
                  errorText: widget.productCodeErrorText,
                  controller: _productCodeTEController,
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 24),

                // Product Name
                BuildTextField(
                  hintText: widget.productNameHintText,
                  labelText: widget.productNameLabel,
                  errorText: widget.productNameErrorText,
                  controller: _nameTEController,
                  keyboardType: TextInputType.text,
                ),
                const SizedBox(height: 16),

                // Product Price
                BuildTextField(
                  hintText: widget.productPriceHintText,
                  labelText: widget.productPriceLabel,
                  errorText: widget.productPriceErrorText,
                  controller: _priceTEController,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),

                // Product Quantity
                BuildTextField(
                  hintText: widget.productQtyHintText,
                  labelText: widget.productQtyLabel,
                  errorText: widget.productQtyErrorText,
                  controller: _qtyTEController,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 24),

                // Product TotalPrice
                BuildTextField(
                  hintText: widget.productTotalPriceHintText,
                  labelText: widget.productTotalPriceLabel,
                  errorText: widget.productTotalPriceErrorText,
                  controller: _totalPriceTEController,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 24),

                // Product Image
                BuildTextField(
                  hintText: widget.productImageHintText,
                  labelText: widget.productImageLabel,
                  errorText: widget.productImageErrorText,
                  controller: _imgTEController,
                  keyboardType: TextInputType.text,
                ),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // ✅ Cancel
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Cancel'),
                    ),

                    // ✅ Submit
                    isSubmitting
                        ? const CircularProgressIndicator()
                        : ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffE6733A),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {

                          setState(() => isSubmitting = true);

                          bool success;

                          if (widget.product == null) {
                            // CREATE
                            success = await widget.productController.createProduct(
                              name: _nameTEController.text.trim(),
                              unitPrice: _priceTEController.text.trim(),
                              productCode: _productCodeTEController.text.trim(),
                              totalPrice: _totalPriceTEController.text.trim(),
                              img: _imgTEController.text.trim(),
                              qty: _qtyTEController.text.trim(),
                            );
                          } else {
                            // UPDATE
                            success = await widget.productController.updateProduct(
                              id: widget.product!.id.toString(),
                              name: _nameTEController.text.trim(),
                              unitPrice: _priceTEController.text.trim(),
                              productCode: _productCodeTEController.text.trim(),
                              totalPrice: _totalPriceTEController.text.trim(),
                              img: _imgTEController.text.trim(),
                              qty: _qtyTEController.text.trim(),
                            );
                          }

                          setState(() => isSubmitting = false);

                          if (success) {
                            Navigator.pop(context, true);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Operation Failed')),
                            );
                          }

                        } else {
                          buildShowAlertBox(context);
                        }
                      },
                      child: Text(widget.buttonText),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // এই মেথডটি _DialogBoxState ক্লাসের ভেতরে থাকতে হবে
  Future<dynamic> buildShowAlertBox(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text(
            'Error',
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          content: const Text(
            'Please Fill All Fields',
            style: TextStyle(color: Colors.black, fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'OK',
                style: TextStyle(color: Color(0xffE6733A)),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _nameTEController.dispose();
    _priceTEController.dispose();
    _qtyTEController.dispose();
    _totalPriceTEController.dispose();
    _productCodeTEController.dispose();
    _imgTEController.dispose();
    super.dispose();
  }
}
