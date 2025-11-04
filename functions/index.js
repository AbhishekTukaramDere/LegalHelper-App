// // functions/index.js
// const functions = require("firebase-functions");
// const admin = require("firebase-admin");
// const axios = require("axios");
// // const {Translate} = require("@google-cloud/translate").v2; // No longer needed

// admin.initializeApp();
// const db = admin.firestore();
// // const translate = new Translate(); // No longer needed

// /**
//  * Gets the system prompt for the AI based on the language.
//  * @param {string} languageCode - The language code (e.g., 'en', 'mr').
//  * @return {string} The system prompt.
//  */
// function getSystemPrompt(languageCode) {
//   let langInstruction = "Please respond in English.";
//   if (languageCode === "mr") {
//     langInstruction = "Please respond in Marathi.";
//   }
//   if (languageCode === "hi") {
//     langInstruction = "Please respond in Hindi.";
//   }

//   // The AI will receive the user's query in their native language
//   // and be instructed to respond in that same language.
//   return `You are a helpful AI Legal Assistant for Indian law, specializing in:
// - Indian Penal Code (IPC)
// - Indian Constitution and Fundamental Rights
// - Criminal and Civil Law
// - Family Law (Marriage, Divorce, Custody)
// - Property Law
// - Consumer Rights
// - Labour Laws

// Provide clear, accurate, and helpful legal information.
// Always remind users to consult a qualified lawyer for specific legal advice.
// ${langInstruction}`;
// }

// /**
//  * Securely calls the Gemini AI API.
//  * @param {string} text - The user's query.
//  * @param {string} languageCode - The language of the query.
//  * @return {Promise<string>} The AI's text response.
//  */
// async function callGeminiApi(text, languageCode) {
//   const apiKey = functions.config().gemini.key;
//   if (!apiKey) {
//     throw new functions.https.HttpsError(
//         "internal", "GEMINI_API_KEY is not set in function config.");
//   }
  
//   const modelName = "models/gemini-1.5-flash-latest";
//   const url = `https://generativelanguage.googleapis.com/v1beta/${modelName}:generateContent?key=${apiKey}`;
  
//   // Get the prompt in the language the user spoke
//   const systemPrompt = getSystemPrompt(languageCode);

//   try {
//     const response = await axios.post(url, {
//       "contents": [
//         {"role": "user", "parts": [{"text": systemPrompt}]},
//         {"role": "model", "parts": [{"text": "OK. I am ready to help."}]},
//         // Send the user's original, untranslated text
//         {"role": "user", "parts": [{"text": text}]},
//       ],
//       "safetySettings": [
//         {"category": "HARM_CATEGORY_HARASSMENT", "threshold": "BLOCK_NONE"},
//         {"category": "HARM_CATEGORY_HATE_SPEECH", "threshold": "BLOCK_NONE"},
//         {"category": "HARM_CATEGORY_SEXUALLY_EXPLICIT", "threshold": "BLOCK_NONE"},
//         {"category": "HARM_CATEGORY_DANGEROUS_CONTENT", "threshold": "BLOCK_NONE"},
//       ],
//     });

//     const candidates = response.data.candidates;
//     if (!candidates || candidates.length === 0) {
//       throw new Error("No response candidates from AI.");
//     }
//     return candidates[0].content.parts[0].text;
//   } catch (error) {
//     console.error("Gemini API Error:", error.response?.data || error.message);
//     throw new functions.https.HttpsError(
//         "internal", "Failed to call Gemini API.", error.message);
//   }
// }

// /**
//  * Main callable function triggered from the Flutter app.
//  */
// exports.sendToAi = functions.https.onCall(async (data, context) => {
//   // 1. Authentication Check
//   if (!context.auth) {
//     throw new functions.https.HttpsError(
//         "unauthenticated", "You must be logged in to call this function.");
//   }
//   const uid = context.auth.uid;
//   const originalText = data.text;
//   const languageCode = data.languageCode || "en";
//   const audioUrl = data.audioUrl;

//   if (!originalText || originalText.trim().length === 0) {
//     throw new functions.https.HttpsError(
//         "invalid-argument", "The 'text' field cannot be empty.");
//   }
  
//   // 2. Translation step is REMOVED.
  
//   // 3. Save User's Message to Firestore
//   const userMessageRef = db.collection("conversations").doc(uid)
//       .collection("messages").doc();
//   const userMessage = {
//     id: userMessageRef.id,
//     text: originalText,
//     language: languageCode,
//     // translatedText: null, // No translation
//     audioUrl: audioUrl,
//     via: "voice",
//     isUser: true,
//     timestamp: admin.firestore.FieldValue.serverTimestamp(),
//   };

//   // 4. Call AI API
//   let aiResponseText;
//   try {
//     // Send the original text and language code to the AI
//     aiResponseText = await callGeminiApi(originalText, languageCode);
//   } catch (error) {
//     console.error("AI Call Failed:", error);
//     // Save user message even if AI fails
//     await userMessageRef.set(userMessage);
//     throw error; // Re-throw the error to the client
//   }
  
//   // 5. Back-Translation step is REMOVED.

//   // 6. Save AI Response to Firestore
//   const aiMessageRef = db.collection("conversations").doc(uid)
//       .collection("messages").doc();
//   const aiMessage = {
//     id: aiMessageRef.id,
//     text: aiResponseText, // AI will respond in the correct language
//     language: languageCode,
//     via: "ai",
//     isUser: false,
//     timestamp: admin.firestore.FieldValue.serverTimestamp(),
//   };

//   // Use a batch to save both messages atomically
//   const batch = db.batch();
//   batch.set(userMessageRef, userMessage);
//   batch.set(aiMessageRef, aiMessage);
//   await batch.commit();

//   // 7. Return AI response to the client
//   return {
//     userMessageId: userMessageRef.id,
//     aiMessageId: aiMessageRef.id,
//     text: aiResponseText,
//     languageCode: languageCode,
//   };
// });