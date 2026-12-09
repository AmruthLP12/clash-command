# flutter_local_notifications stores scheduled notifications as Gson JSON;
# R8 strips the generic type info and scheduling then fails in release builds.
-keep class com.dexterous.** { *; }
-keepattributes Signature
-keepattributes *Annotation*
-keep class * extends com.google.gson.reflect.TypeToken
-keep,allowobfuscation,allowshrinking class com.google.gson.reflect.TypeToken
