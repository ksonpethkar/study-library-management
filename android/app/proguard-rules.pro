# Flutter
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Firebase
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }

# Gson / JSON
-keepattributes Signature
-keepattributes *Annotation*
-dontwarn sun.misc.**

# ML Kit
-keep class com.google.mlkit.** { *; }

# Keep all models
-keep class com.example.study_library.** { *; }
-keep class com.studylibrary.study_library.** { *; }
-keep class com.studylibrary.app.** { *; }

# Play Core & Split Install
-dontwarn com.google.android.play.core.**

# ML Kit Text Recognition languages not bundled
-dontwarn com.google.mlkit.vision.text.**
-dontwarn com.google.mlkit.**

# AndroidX FileProvider & Biometric
-keep class androidx.core.content.FileProvider { *; }
-keep class androidx.biometric.** { *; }
-dontwarn androidx.biometric.**

# Cryptography & Security
-keep class org.bouncycastle.** { *; }
-dontwarn org.bouncycastle.**

# Flutter Local Notifications (Gson serialization)
-keep class com.dexterous.** { *; }
-dontwarn com.dexterous.**
-keep class com.google.gson.** { *; }
-dontwarn com.google.gson.**

# Flutter Secure Storage & TTS
-keep class com.it_nomads.fluttersecurestorage.** { *; }
-dontwarn com.it_nomads.fluttersecurestorage.**
-keep class com.tundralabs.fluttertts.** { *; }
-dontwarn com.tundralabs.fluttertts.**

# Mobile Scanner
-keep class dev.steenbakker.mobile_scanner.** { *; }
-dontwarn dev.steenbakker.mobile_scanner.**
