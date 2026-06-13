import 'dart:async';
import 'dart:io';

class AppError {
  AppError._();
  static String message(dynamic error) {
    final msg = error.toString().toLowerCase();
    if (error is SocketException ||
        msg.contains("socketexception") ||
        msg.contains("failed host lookup") ||
        msg.contains("network is unreachable") ||
        msg.contains("connection refused") ||
        msg.contains("err_internet_disconnected")) {
      return "No internet connection. Please check your network.";
    }
    if (error is TimeoutException ||
        msg.contains("timeoutexception") ||
        msg.contains("timed out") ||
        msg.contains("deadline exceeded")) {
      return "Request timed out. Please try again.";
    }

    if (msg.contains("formatexception") ||
        msg.contains("invalid format") ||
        msg.contains("unexpected character")) {
      return "Invalid data format received.";
    }

    if (msg.contains("400")) {
      return "Bad request. Please check your input.";
    }

    if (msg.contains("401")) {
      return "Invalid API key or unauthorized access.";
    }

    if (msg.contains("403")) {
      return "Access denied.";
    }

    if (msg.contains("404")) {
      return "Requested resource not found.";
    }

    if (msg.contains("429")) {
      return "Too many requests. Please wait a moment.";
    }

    if (msg.contains("500")) {
      return "Internal server error.";
    }

    if (msg.contains("503")) {
      return "Service temporarily unavailable.";
    }

    if (msg.contains("filesystemexception") ||
        msg.contains("file not found") ||
        msg.contains("no such file")) {
      return "File not found or corrupted.";
    }

    if (msg.contains("pdf")) {
      return "Unable to read the PDF file.";
    }

    if (msg.contains("json")) {
      return "Invalid server response.";
    }

    if (msg.contains("model")) {
      return "AI model error occurred.";
    }

    if (msg.contains("empty")) {
      return "Empty response received.";
    }

    return "Something went wrong. Please try again.";
  }
}
