####################################
# FLUTTER ANDROID CONFIG
####################################

# Keep Flutter classes
-keep class io.flutter.** { *; }
-dontwarn io.flutter.**

# Keep plugin registrant
-keep class io.flutter.plugins.** { *; }

####################################
# GOOGLE ML KIT + COMMONS
####################################

# Keep ML Kit
-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**

# Keep androidx.camera if using camera
-keep class androidx.camera.** { *; }
-dontwarn androidx.camera.**

####################################
# TENSORFLOW LITE + GPU Delegate
####################################

-keep class org.tensorflow.** { *; }
-dontwarn org.tensorflow.**

####################################
# FIREBASE (Jika digunakan)
####################################

# Firebase Core
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Google Play Services
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**

####################################
# OPTIONAL: Prevent shrinking for Application classes (safe default)
####################################

-keep class **.R$* { *; }
-keepclassmembers class * {
    public <init>(...);
}

####################################
# IF NEEDED: Kotlin Metadata
####################################
-keep class kotlin.Metadata { *; }

####################################
# Avoid issues with reflection
####################################

-keepclassmembers class * {
   @androidx.annotation.Keep *;
}

-keepclasseswithmembers class * {
    native <methods>;
}
