import 'package:flutter/material.dart';
import '../../common/widgets/custom_app_bar.dart';
import '../../common/widgets/custom_bottom_nav_bar.dart';
import '../widgets/faq_Item.dart';
import '../widgets/faq_category_list.dart';
import '../widgets/faq_search_bar.dart';

class FAQsPage extends StatefulWidget {
  const FAQsPage({super.key});

  @override
  State<FAQsPage> createState() => _FAQsPageState();
}

class _FAQsPageState extends State<FAQsPage> {
  bool isExpanded = false;

  final categories = ["General", "Account", "Service", "Payment", "My Orders"];

  final faqs = [
    {
      "question": "How do I make a purchase?",
      "answer":
      "When you find a product you want to purchase, tap on it to view the product details. Check the price, description, and available options (if applicable), and then tap the 'Add to Cart' button. Follow the on-screen instructions to complete the purchase, including providing shipping details and payment information."
    },
    {"question": "What payment methods are \n accepted?"},
    {"question": "How do I track my orders?"},
    {"question": "Can I cancel or return an order?"},
    {"question": "How can I contact customer \n support for assistance??"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "FAQs",
        action: true,
        active: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Divider(thickness: 1, color: Colors.grey),
            const SizedBox(height: 20),
            FAQCategoryList(categories: categories),
            const SizedBox(height: 12),
            const FAQSearchBar(),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: faqs.length,
                itemBuilder: (context, index) {
                  final faq = faqs[index];
                  return FAQItem(
                    faq: faq,
                    isFirst: index == 0,
                    isExpanded: isExpanded,
                    onExpand: (expanded) {
                      setState(() => isExpanded = expanded);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(isActive: 4),
    );
  }
}


