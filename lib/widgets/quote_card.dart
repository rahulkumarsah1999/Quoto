import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/quote_controller.dart';

class QuoteCard extends StatelessWidget {
   QuoteCard({super.key} );
  final QuoteController controller = Get.put(QuoteController());


  @override
  Widget build(BuildContext context) {
    return Obx( (){

     final quote = controller.quote.value;
      if (quote == null) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(35),
    child: BackdropFilter(
      filter: ImageFilter.blur(
        sigmaX: 20,
        sigmaY: 20,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(35),
          color: Colors.black12,
          border: Border.all(
            color: Colors.black.withValues(alpha: 0.2),
          ),
        ),
        child: RefreshIndicator(
          onRefresh: () => controller.fetchQuote(),
          child: const SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: 200,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

return ClipRRect(
  borderRadius: BorderRadius.circular(35),
  child: BackdropFilter(
    filter: ImageFilter.blur(
      sigmaX: 20,
      sigmaY: 20,
    ),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        color: Colors.black12,
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.2),
        ),
      ),
      child: RefreshIndicator(
        onRefresh: () => controller.fetchQuote(),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              const Icon(
                Icons.format_quote,
                color: Colors.blueAccent,
                size: 30,
              ),
              const SizedBox(height: 10),
              Text(
                quote.q,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.blueGrey.shade700,
                  fontSize: 24,
                  height: 1,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '- ${quote.a}',
                style: const TextStyle(
                  color: Colors.blue,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  ),
);

      });

  }
}
