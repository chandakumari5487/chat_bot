import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import '../../core/error/app_exceptions.dart';
import '../../models/chat_message.dart';
import '../../services/api_service.dart';

class PdfController extends GetxController {
  final ApiService apiService = ApiService();
  final RxString extractedText = ''.obs;
  final RxString fileName = ''.obs;
  final RxBool isFileLoaded = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool isAnswering = false.obs;
  final RxList<ChatMessage> messages = <ChatMessage>[].obs;

  Future<void> pickAndExtractFile() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'txt'],
        withData: true,
      );
      if (result == null || result.files.isEmpty) return;
      isLoading.value = true;
      final file = result.files.first;
      fileName.value = file.name;
      String text = '';
      try {
        text =
            file.extension == 'pdf'
                ? await _extractPdfText(file)
                : await _extractTxtText(file);
      } catch (e) {
        // Get.snackbar("File Error", AppError.message(e));
        return;
      }
      extractedText.value = text.trim();
      isFileLoaded.value = extractedText.value.isNotEmpty;
      messages.clear();
      if (isFileLoaded.value) {
        // Get.snackbar("Success", "File loaded successfully");
      }
    } catch (e) {
      // Get.snackbar("Error", AppError.message(e));
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> askQuestion(String question) async {
    if (question.trim().isEmpty || !isFileLoaded.value || isAnswering.value) {
      return;
    }
    try {
      messages.add(ChatMessage(text: question, isUser: true));
      isAnswering.value = true;
      final answer = await apiService.askGemini(
        document: extractedText.value,
        question: question,
      );

      messages.add(ChatMessage(text: answer, isUser: false));
    } catch (e) {
      final msg = AppError.message(e);
      messages.add(ChatMessage(text: msg, isUser: false));
      // Get.snackbar("Error", msg);
    } finally {
      isAnswering.value = false;
    }
  }

  Future<String> _extractPdfText(PlatformFile file) async {
    Uint8List bytes =
        kIsWeb ? file.bytes! : await File(file.path!).readAsBytes();
    final doc = PdfDocument(inputBytes: bytes);
    final text = PdfTextExtractor(doc).extractText();
    doc.dispose();
    return text;
  }

  Future<String> _extractTxtText(PlatformFile file) async {
    return kIsWeb
        ? utf8.decode(file.bytes!)
        : await File(file.path!).readAsString();
  }

  void clearChat() => messages.clear();

  void removeFile() {
    extractedText.value = '';
    fileName.value = '';
    isFileLoaded.value = false;
    messages.clear();
  }
}
