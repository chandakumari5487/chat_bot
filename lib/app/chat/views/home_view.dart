import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/app_constants.dart';
import '../../utils/app_resposive.dart';
import '../controllers/pdf_controller.dart';
import 'chat_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PdfController>();

    final width =
        AppResponsive.isDesktop(context)
            ? 700.0
            : AppResponsive.isTablet(context)
            ? 550.0
            : double.infinity;

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppConstants.bgdColor,
        body: Center(
          child: Container(
            width: width,
            padding: const EdgeInsets.all(24),
            color: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// LOGO
                Icon(
                  Icons.picture_as_pdf,
                  size: AppResponsive.isMobile(context) ? 80 : 110,
                  color: AppConstants.primaryColor,
                ),

                const SizedBox(height: 24),

                /// TITLE
                Text(
                  'Upload a PDF or TXT file\nTo start asking questions',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: AppResponsive.isMobile(context) ? 18 : 22,
                    fontWeight: FontWeight.w600,
                    color: AppConstants.primaryColor,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'AI powered document chat assistant',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppConstants.textSecondaryColor,
                  ),
                ),

                const SizedBox(height: 40),

                /// FILE CARD
                Obx(() {
                  if (!controller.isFileLoaded.value) return const SizedBox();

                  return Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.fileName.value,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${controller.extractedText.value.length} characters extracted',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppConstants.textSecondaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: controller.removeFile,
                          icon: const Icon(Icons.close, color: Colors.red),
                        ),
                      ],
                    ),
                  );
                }),

                /// UPLOAD BUTTON
                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed:
                          controller.isLoading.value
                              ? null
                              : controller.pickAndExtractFile,
                      icon:
                          controller.isLoading.value
                              ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                              : const Icon(Icons.upload_file),
                      label: Text(
                        controller.isLoading.value
                            ? 'Extracting...'
                            : controller.isFileLoaded.value
                            ? 'Upload Different File'
                            : 'Upload PDF / TXT',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// CHAT BUTTON
                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed:
                          controller.isFileLoaded.value
                              ? () => Get.to(() => const ChatView())
                              : null,
                      icon: const Icon(Icons.chat),
                      label: const Text('Start Asking Questions'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
