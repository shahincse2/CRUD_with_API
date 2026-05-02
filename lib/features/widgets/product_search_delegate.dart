import 'package:crud_with_api/features/controller/product_controller.dart';
import 'package:crud_with_api/features/widgets/dialog_box.dart';
import 'package:flutter/material.dart';

class ProductSearchDelegate extends SearchDelegate {
  final ProductController controller;

  ProductSearchDelegate(this.controller);

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return const Center(child: Text("Type something to search"));
    }

    return FutureBuilder(
      future: controller.searchProduct(query),
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if(query.isEmpty){
          return Center(child: Text('Type something to search'));
        }

        if (controller.searchResults.isEmpty) {
          return const Center(child: Text("No Results Found"));
        }

        // 🔥 SAME GRID DESIGN
        return Padding(
          padding: const EdgeInsets.all(8),
          child: GridView.builder(
            itemCount: controller.searchResults.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.5,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemBuilder: (context, index) {
              final product = controller.searchResults[index];

              return Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Image.network(
                        product.img ?? '',
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const Icon(Icons.error),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.productName ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Price: \$${product.totalPrice} | QTY: ${product.qty}",
                    ),

                    // 🔥 ACTION BUTTONS (same)
                    Row(
                      children: [
                        const Spacer(),

                        // ✏️ EDIT
                        IconButton(
                          icon: const Icon(Icons.edit, color: Color(0xffE6733A)),
                          onPressed: () async {
                            final result = await showDialog(
                              context: context,
                              builder: (_) => DialogBox(
                                dialogTitle: 'Edit Product',
                                productController: controller,
                                product: product,
                                buttonText: "Update",

                                productNameLabel: "Name",
                                productNameHintText: "Enter name",
                                productNameErrorText: "Required",

                                productPriceLabel: "Price",
                                productPriceHintText: "Enter price",
                                productPriceErrorText: "Required",

                                productTotalPriceLabel: "Total",
                                productTotalPriceHintText: "",
                                productTotalPriceErrorText: "",

                                productQtyLabel: "Qty",
                                productQtyHintText: "Enter qty",
                                productQtyErrorText: "Required",

                                productCodeLabel: "Code",
                                productCodeHintText: "Enter code",
                                productCodeErrorText: "Required",

                                productImageLabel: "Image",
                                productImageHintText: "Enter URL",
                                productImageErrorText: "Required",
                              ),
                            );

                            if (result == true) {
                              await controller.searchProduct(query);
                            }
                          },
                        ),

                        const Spacer(),

                        // 🗑 DELETE
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            final success = await controller
                                .deleteProduct(product.id.toString());

                            if (success) {
                              await controller.searchProduct(query);
                            }
                          },
                        ),

                        const Spacer(),
                      ],
                    )
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return const Center(
      child: Text("Search by product name or code"),
    );
  }
}






// class ProductSearchDelegate extends SearchDelegate {
//   final ProductController productController;
//
//   ProductSearchDelegate(this.productController);
//
//   @override
//   List<Widget>? buildActions(BuildContext context) {
//     return [
//       IconButton(
//         onPressed: () {
//           query = '';
//         },
//         icon: Icon(Icons.clear),
//       ),
//     ];
//   }
//
//   @override
//   Widget? buildLeading(BuildContext context) {
//     return IconButton(
//       onPressed: () {
//         close(context, null);
//         productController.fetchProducts();
//       },
//       icon: Icon(Icons.arrow_back),
//     );
//   }
//
//   @override
//   Widget buildResults(BuildContext context) {
//     return FutureBuilder(
//       future: productController.searchProduct(query),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }
//         if (productController.products.isEmpty) {
//           return Center(child: Text('No Products Found'));
//         }
//         if(query.isEmpty){
//           return Center(child: Text('Type something to search'));
//         }
//
//         return ListView.builder(
//           itemCount: productController.products.length,
//           itemBuilder: (context, index) {
//             final product = productController.products[index];
//             return ListTile(
//               leading: Image.network(product.img ?? ''),
//               title: Text(product.productName ?? ''),
//               subtitle: Text(
//                 'Price: \$${product.unitPrice} | QTY: ${product.qty}',
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
//   @override
//   Widget buildSuggestions(BuildContext context) {
//     return Center(child: Text('Search Products by name or code'));
//   }
// }
