import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/models/quote_model.dart';
import '../services/quote_service.dart';

class QuoteController extends GetxController {
  final QuoteApi _quoteApi = QuoteApi();
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<QuoteModel> quote = Rxn<QuoteModel>();

  @override
  void onInit() {
    fetchQuote();
    super.onInit();
  }

  Future<void> fetchQuote() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _quoteApi.fetchMotivational();
      final trimmedQuote = result.q.trim();

      if (trimmedQuote.isEmpty) {
        throw Exception("Empty quote received");
      }
      if (trimmedQuote.length > 150) {
        throw Exception("Quote too long");
      }
      quote.value = result;
    } catch (e) {
      errorMessage.value = 'Failed to fetch quote';

      Get.snackbar('Error', 'Unable to load motivational quote',colorText: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }
}
