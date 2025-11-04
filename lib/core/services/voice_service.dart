// // lib/core/services/voice_service.dart
// import 'package:get/get.dart';
// // import 'package:permission_handler/permission_handler.dart';
// // import 'package:speech_to_text/speech_to_text.dart';
// // import 'package:speech_to_text/speech_recognition_result.dart';

// class VoiceService extends GetxService {
//   final SpeechToText _speechToText = SpeechToText();
//   final RxBool isInitialized = false.obs;
//   final RxBool isListening = false.obs;
//   final RxString recognizedText = ''.obs;
//   final RxString currentLocaleId = 'en_US'.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _initialize();
//   }

//   Future<void> _initialize() async {
//     final hasPermission = await _requestPermissions();
//     if (hasPermission) {
//       final available = await _speechToText.initialize(
//         onError: (error) => print('Speech init error: $error'),
//         onStatus: _onStatusChanged,
//       );
//       if (available) {
//         isInitialized.value = true;
//         var systemLocale = await _speechToText.systemLocale();
//         if (systemLocale != null) {
//           currentLocaleId.value = systemLocale.localeId;
//         }
//       } else {
//         Get.snackbar(
//             'Speech Error', 'Speech recognition not available on this device.');
//       }
//     }
//   }

//   Future<bool> _requestPermissions() async {
//     final micStatus = await Permission.microphone.request();
//     if (micStatus != PermissionStatus.granted) {
//       Get.snackbar('Permission Denied',
//           'Microphone access is required for voice input.');
//       return false;
//     }

//     final speechStatus = await Permission.speech.request();
//     if (speechStatus != PermissionStatus.granted) {
//       Get.snackbar(
//           'Permission Denied', 'Speech recognition access is required.');
//       return false;
//     }
//     return true;
//   }

//   void _onStatusChanged(String status) {
//     isListening.value = status == 'listening';
//     if (status == 'done' || status == 'notListening') {
//       isListening.value = false;
//     }
//   }

//   void _onResult(SpeechRecognitionResult result) {
//     recognizedText.value = result.recognizedWords;
//   }

//   Future<void> startListening({String? localeId}) async {
//     if (!isInitialized.value || isListening.value) return;

//     final hasPermission = await _requestPermissions();
//     if (!hasPermission) return;

//     recognizedText.value = ''; // Clear previous text
//     await _speechToText.listen(
//       onResult: _onResult,
//       localeId: localeId ?? currentLocaleId.value,
//       listenFor: const Duration(minutes: 1),
//       pauseFor: const Duration(seconds: 5),
//     );
//     isListening.value = true;
//   }

//   Future<void> stopListening() async {
//     if (isListening.value) {
//       await _speechToText.stop();
//       isListening.value = false;
//     }
//   }
// }
