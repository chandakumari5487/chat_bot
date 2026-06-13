import 'dart:io';
import 'dart:async';

class ErrorHandler {
  static String handle(dynamic error) {
    final msg = error.toString();

    // ───────── NETWORK ─────────
    if (error is SocketException || msg.contains("SocketException")) {
      return "No Internet Connection. Please check your internet.";
    }

    // ───────── TIMEOUT ─────────
    if (error is TimeoutException || msg.contains("TimeoutException")) {
      return "Server is taking too long. Please try again.";
    }

    // ───────── DATA FORMAT ─────────
    if (msg.contains("FormatException")) {
      return "Invalid data received. Please try again.";
    }

    // ───────── DATABASE ─────────
    if (msg.contains("DatabaseException")) {
      return "Local storage error. Please restart the app.";
    }

    // ───────── AUTH ─────────
    if (msg.contains("401")) {
      return "Session expired. Please login again.";
    }

    // ───────── NOT FOUND ─────────
    if (msg.contains("404")) {
      return "Requested data not found.";
    }

    // ───────── SERVER ─────────
    if (msg.contains("500")) {
      return "Server error. Please try later.";
    }

    // ───────── DEFAULT ─────────
    return "Something went wrong. Please try again.";
  }
}
