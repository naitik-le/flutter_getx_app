import 'package:flutter/material.dart';
import 'package:flutter_getx_app/core/constants/app_colors.dart';
import 'package:flutter_getx_app/core/constants/app_constants.dart';
import 'package:flutter_getx_app/core/widgets/app_button.dart';
import 'package:flutter_getx_app/core/widgets/app_text.dart';
import 'package:flutter_getx_app/core/widgets/app_text_field.dart';
import 'package:get/get.dart';
import '../../data/models/product_model.dart';
import '../controllers/products_controller.dart';

class ProductFormSheet extends StatefulWidget {
  final ProductModel? product;

  const ProductFormSheet({Key? key, this.product}) : super(key: key);

  @override
  State<ProductFormSheet> createState() => _ProductFormSheetState();
}

class _ProductFormSheetState extends State<ProductFormSheet> {
  final _formKey = GlobalKey<FormState>();
  
  late final TextEditingController _titleController;
  late final TextEditingController _priceController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _categoryController;
  late final TextEditingController _imageController;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _titleController = TextEditingController(text: p?.title ?? '');
    _priceController = TextEditingController(text: p?.price != null ? p!.price.toString() : '');
    _descriptionController = TextEditingController(text: p?.description ?? '');
    _categoryController = TextEditingController(text: p?.category ?? "men's clothing");
    _imageController = TextEditingController(text: p?.image ?? 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_.jpg');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final controller = Get.find<ProductsController>();
    final title = _titleController.text;
    final price = double.tryParse(_priceController.text) ?? 0.0;
    final description = _descriptionController.text;
    final category = _categoryController.text;
    final image = _imageController.text;

    if (widget.product == null) {
      // Add
      final product = ProductModel(
        title: title,
        price: price,
        description: description,
        category: category,
        image: image,
      );
      controller.addProduct(product);
    } else {
      // Edit
      final product = widget.product!.copyWith(
        title: title,
        price: price,
        description: description,
        category: category,
        image: image,
      );
      controller.updateProduct(product);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isEdit = widget.product != null;

    return Container(
      padding: EdgeInsets.only(
        left: AppConstants.spaceMr,
        right: AppConstants.spaceMr,
        top: AppConstants.spaceMr,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppConstants.spaceMr,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppConstants.radiusXLr)),
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    isEdit ? 'Edit Product' : 'Add Product',
                    type: AppTextType.h2,
                    fontWeight: FontWeight.bold,
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Get.back(),
                  ),
                ],
              ),
              SizedBox(height: AppConstants.spaceMr),
              // Fields
              AppTextField(
                controller: _titleController,
                labelText: 'Product Title',
                hintText: 'Enter product name',
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Title is required' : null,
              ),
              SizedBox(height: AppConstants.spaceSr),
              AppTextField(
                controller: _priceController,
                labelText: 'Price',
                hintText: 'Enter price (e.g. 19.99)',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) return 'Price is required';
                  if (double.tryParse(val) == null) return 'Enter a valid number';
                  return null;
                },
              ),
              SizedBox(height: AppConstants.spaceSr),
              AppTextField(
                controller: _categoryController,
                labelText: 'Category',
                hintText: "Enter category (e.g. electronics)",
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Category is required' : null,
              ),
              SizedBox(height: AppConstants.spaceSr),
              AppTextField(
                controller: _imageController,
                labelText: 'Image URL',
                hintText: 'Enter image web address',
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Image URL is required' : null,
              ),
              SizedBox(height: AppConstants.spaceSr),
              AppTextField(
                controller: _descriptionController,
                labelText: 'Description',
                hintText: 'Enter product details',
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.done,
                validator: (val) => (val == null || val.trim().isEmpty) ? 'Description is required' : null,
              ),
              SizedBox(height: AppConstants.spaceLr),
              // Submit Button
              AppButton(
                text: isEdit ? 'Save Changes' : 'Create Product',
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
