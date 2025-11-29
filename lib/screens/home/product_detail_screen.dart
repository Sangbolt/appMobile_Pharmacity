import 'package:flutter/material.dart';
import '../../models/product_models.dart';
import '../../services/cart_service.dart';
import '../../utils/image_utils.dart';
import '../../utils/formatters.dart';


class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final name = product.tenthuoc ?? 'Thuốc không tên';
    final priceText = formatCurrency(product.giaban);
    final oldPriceText = product.giacu != null ? formatCurrency(product.giacu!) : null;

    final imageUrl = buildProductImageUrl(product.hinhanh);

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.white,
              width: double.infinity,
              height: 220,
              child: Center(
                child: imageUrl != null
                    ? Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.broken_image, size: 80),
                )
                    : const Icon(Icons.medication_outlined, size: 80),
              ),
            ),
            const SizedBox(height: 12),
            // Tên + giá
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                name,
                style: theme.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    priceText,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (oldPriceText != null)
                    Text(
                      oldPriceText,
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.local_pharmacy_outlined, size: 18),
                  const SizedBox(width: 4),
                  Text(product.loaithuoc ?? ''),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Nút thêm vào giỏ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    CartService().addProduct(product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đã thêm vào giỏ hàng')),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Thêm vào giỏ'),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Thông tin chi tiết
            _Section(
              title: 'Hoạt chất',
              content: product.hoatchat,
            ),
            _Section(
              title: 'Số đăng ký',
              content: product.sodangky,
            ),
            _Section(
              title: 'Quy cách đóng gói',
              content: product.quycachdonggoi,
            ),
            _Section(
              title: 'Đơn vị tính',
              content: product.donvitinh,
            ),
            _Section(
              title: 'Nhà sản xuất',
              content: product.nhasx,
            ),
            _Section(
              title: 'Liều dùng / Cách dùng',
              content: product.lieudung,
            ),
            _Section(
              title: 'Chống chỉ định',
              content: product.chongchidinh,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String? content;

  const _Section({required this.title, this.content});

  @override
  Widget build(BuildContext context) {
    if (content == null || content!.trim().isEmpty) {
      return const SizedBox.shrink();
    }
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            content!,
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
