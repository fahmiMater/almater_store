import 'package:flutter/material.dart';

class Productcard extends StatelessWidget {
  const Productcard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      // استخدم EdgeInsets الصحيح
      padding: const EdgeInsets.all(10),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          // نريد أن يكون ارتفاع الـ Card مطابق لمحتواه، لا يملأ المساحة
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  // صورة بحجم ثابت + تقليم للزوايا
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      height: 100,
                      width: 100,
                      // استخدمت رابط placeholder صالح — غيّره إلى رابط المنتج الحقيقي
                      child: Image.network(
                        'https://via.placeholder.com/150',
                        fit: BoxFit.cover,
                        errorBuilder: (ctx, err, stack) => Container(
                          color: Colors.grey[200],
                          child: const Icon(Icons.image_not_supported),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // لفّ ListTile بـ Expanded حتى يحصل على قيود عرض صحيحة
                  Expanded(
                    child: ListTile(
                      // ListTile داخل Expanded لا يسبب مشاكل layout
                      contentPadding: EdgeInsets.zero,
                      title: const Text("Product 1"),
                      subtitle: const Text("product description"),
                      // جعل الـ trailing صغيرًا حتى لا يضغط على المساحة
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.star, size: 18),
                          SizedBox(width: 4),
                          Icon(Icons.star, size: 18),
                          SizedBox(width: 4),
                          Icon(Icons.star, size: 18),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6),
              child: Row(
                children: [
                  // تفاصيل السعر على اليسار
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Price : 500', style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('disc: 50'),
                      ],
                    ),
                  ),
                  // زر الإضافة على اليمين
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Add to cart"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
