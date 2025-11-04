// // lib/core/services/tts_service.dart

// import 'package:get/get.dart';
// import 'package:legal_helper/core/services/storage_service.dart';

// class TtsService extends GetxService {
//   final FlutterTts _flutterTts = FlutterTts();
//   final StorageService _storageService = Get.find<StorageService>();
//   final RxBool isSpeaking = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _initTts();
//   }

//   Future<void> _initTts() async {
//     await _flutterTts.awaitSpeakCompletion(true);

//     _flutterTts.setStartHandler(() {
//       isSpeaking.value = true;
//     });

//     _flutterTts.setCompletionHandler(() {
//       isSpeaking.value = false;
//     });

//     _flutterTts.setErrorHandler((msg) {
//       isSpeaking.value = false;
//       Get.snackbar('Speech Error', 'Failed to speak: $msg');
//     });

//     await _setLanguage();
//   }

//   Future<void> _setLanguage() async {
//     // Map app language to TTS language
//     String langCode = _storageService.selectedLanguage; // 'en', 'hi', 'mr'
//     String ttsLang = "en-US";
//     if (langCode == 'hi') ttsLang = "hi-IN";
//     if (langCode == 'mr') ttsLang = "mr-IN";

//     await _flutterTts.setLanguage(ttsLang);
//   }

//   Future<void> speak(String text) async {
//     if (text.isEmpty) return;

//     await _setLanguage(); // Ensure language is set before speaking

//     if (isSpeaking.value) {
//       await stop();
//     }

//     await _flutterTts.speak(text);
//   }

//   Future<void> stop() async {
//     await _flutterTts.stop();
//     isSpeaking.value = false;
//   }
// }
