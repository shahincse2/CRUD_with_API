import 'package:crud_with_api/features/controller/product_controller.dart';
import 'package:flutter/material.dart';
import 'core/constant/app_string.dart';
import 'features/widgets/dialog_box.dart';
import 'features/widgets/product_search_delegate.dart';

class CRUDApp extends StatefulWidget {
  const CRUDApp({super.key});

  @override
  State<CRUDApp> createState() => _CRUDAppState();
}

class _CRUDAppState extends State<CRUDApp> {
  ProductController productController = ProductController();

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    setState(() {
      productController.isLoading = true;
    });

    bool success = await productController.fetchProducts();

    if (!mounted) return;
    setState(() {
      productController.isLoading = false;
    });
    if (!success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to fetch products')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'CRUD APP with API',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 4,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xffE6733A),
        toolbarHeight: 100,
        elevation: 4,
        shadowColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              showSearch(
                context: context,
                delegate: ProductSearchDelegate(productController),
              );
            },
            icon: Icon(Icons.search),
            color: Colors.white,
          ),
        ],
      ),
      body: productController.isLoading
          ? const Center(child: CircularProgressIndicator())
          : productController.products.isEmpty
          ? const Center(child: Text('No Products Found'))
          : Padding(
              padding: const EdgeInsets.all(8),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.5,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: productController.products.length,
                itemBuilder: (context, index) {
                  final product = productController.products[index];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          child: Image.network(
                            product.img.toString(),
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[200],
                                child: const Center(
                                  child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Center(child: CircularProgressIndicator());
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            product.productName.toString(),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          "Price: \$${product.unitPrice} | QTY: ${product.qty}",
                        ),
                        Row(
                          children: [
                            Spacer(),
                            IconButton(
                              onPressed: () async {
                                final result = await showDialog(
                                  context: context,
                                  builder: (context) {
                                    return DialogBox(
                                      dialogTitle: 'Edit Product',
                                      productController: productController,
                                      product: product,
                                      buttonText: AppString.buttonText,
                                      productNameLabel:
                                          AppString.productNameLabel,
                                      productNameHintText:
                                          AppString.productNameHintText,
                                      productNameErrorText:
                                          AppString.productNameErrorText,
                                      productPriceLabel:
                                          AppString.productPriceLabel,
                                      productPriceHintText:
                                          AppString.productPriceHintText,
                                      productPriceErrorText:
                                          AppString.productPriceErrorText,
                                      productTotalPriceLabel:
                                          AppString.productTotalPriceLabel,
                                      productTotalPriceHintText:
                                          AppString.productTotalPriceHintText,
                                      productTotalPriceErrorText:
                                          AppString.productTotalPriceErrorText,
                                      productQtyLabel:
                                          AppString.productQtyLabel,
                                      productQtyHintText:
                                          AppString.productQtyHintText,
                                      productQtyErrorText:
                                          AppString.productQtyErrorText,
                                      productCodeLabel:
                                          AppString.productCodeLabel,
                                      productCodeHintText:
                                          AppString.productCodeHintText,
                                      productCodeErrorText:
                                          AppString.productCodeErrorText,
                                      productImageLabel:
                                          AppString.productImageLabel,
                                      productImageHintText:
                                          AppString.productImageHintText,
                                      productImageErrorText:
                                          AppString.productImageErrorText,
                                    );
                                  },
                                );
                                if (result == true) {
                                  await productController.fetchProducts();
                                  if (!mounted) return;
                                  setState(() {});
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Product Updated Successfully',
                                      ),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Failed to update product'),
                                    ),
                                  );
                                }
                              },
                              icon: Icon(Icons.edit),
                              color: Color(0xffE6733A),
                            ),
                            Spacer(),
                            IconButton(
                              onPressed: () async {
                                final confirm = await showDeleteDialog(context);

                                if (confirm == true) {
                                  if (product.id == null) return;
                                  final success = await productController
                                      .deleteProduct(product.id.toString());

                                  if (!mounted) return;

                                  if (success) {
                                    await productController.fetchProducts();
                                    setState(() {});
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Product Deleted Successfully',
                                        ),
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Failed to delete product',
                                        ),
                                      ),
                                    );
                                  }
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Delete Cancelled'),
                                    ),
                                  );
                                }
                              },
                              icon: Icon(Icons.delete),
                              color: Colors.red,
                            ),
                            Spacer(),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await showDialog(
            context: context,
            builder: (context) {
              return DialogBox(
                dialogTitle: AppString.dialogTitle,
                productController: productController,
                buttonText: AppString.buttonText,
                productNameLabel: AppString.productNameLabel,
                productNameHintText: AppString.productNameHintText,
                productNameErrorText: AppString.productNameErrorText,
                productPriceLabel: AppString.productPriceLabel,
                productPriceHintText: AppString.productPriceHintText,
                productPriceErrorText: AppString.productPriceErrorText,
                productTotalPriceLabel: AppString.productTotalPriceLabel,
                productTotalPriceHintText: AppString.productTotalPriceHintText,
                productTotalPriceErrorText:
                    AppString.productTotalPriceErrorText,
                productQtyLabel: AppString.productQtyLabel,
                productQtyHintText: AppString.productQtyHintText,
                productQtyErrorText: AppString.productQtyErrorText,
                productCodeLabel: AppString.productCodeLabel,
                productCodeHintText: AppString.productCodeHintText,
                productCodeErrorText: AppString.productCodeErrorText,
                productImageLabel: AppString.productImageLabel,
                productImageHintText: AppString.productImageHintText,
                productImageErrorText: AppString.productImageErrorText,
              );
            },
          );
          if (result == true) {
            await productController.fetchProducts();

            if (!mounted) return;

            setState(() {});

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Product Added Successfully')),
            );
          }
        },
        backgroundColor: Color(0xffE6733A),
        child: Icon(Icons.add, color: Colors.white, size: 24),
      ),
    );
  }

  Future<bool?> showDeleteDialog(BuildContext context) async {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('Delete Product'),
          content: Text('Are you sure you want to delete this product?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
