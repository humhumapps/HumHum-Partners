# This is a configuration file for ProGuard.
# http://proguard.sourceforge.net/index.html#manual/usage.html

# Optimizations: If you don't want to optimize, use the
# proguard-android.txt configuration file instead of this one, which
# turns off the optimization flags.  Adding optimization introduces
# certain risks, since for example not all optimizations performed by
# ProGuard works on all versions of Dalvik.  The following flags turn
# off various optimizations known to have issues, but the list may not
# be complete or up to date. (The "arithmetic" optimization can be
# used if you are only targeting Android 2.0 or later.)  Make sure you
# test thoroughly if you go this route.
-optimizations !code/simplification/arithmetic,!code/simplification/cast,!field,!class/merging
-optimizationpasses 5
-allowaccessmodification
-dontpreverify

# The remainder of this file is identical to the non-optimized version
# of the Proguard configuration file (except that the other file has
# flags to turn off optimization).

-dontusemixedcaseclassnames
-dontskipnonpubliclibraryclasses
-verbose

-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception
-keep public class com.google.vending.licensing.ILicensingService
-keep public class com.android.vending.licensing.ILicensingService

# For native methods, see http://proguard.sourceforge.net/manual/examples.html#native
-keepclasseswithmembernames class * {
    native <methods>;
}

# keep setters in Views so that animations can still work.
# see http://proguard.sourceforge.net/manual/examples.html#beans
-keepclassmembers public class * extends android.view.View {
   void set*(***);
   *** get*();
}

# We want to keep methods in Activity that could be used in the XML attribute onClick
-keepclassmembers class * extends android.app.Activity {
   public void *(android.view.View);
}

# For enumeration classes, see http://proguard.sourceforge.net/manual/examples.html#enumerations
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

-keepclassmembers class * implements android.os.Parcelable {
  public static final android.os.Parcelable$Creator CREATOR;
}

-keepclassmembers class **.R$* {
    public static <fields>;
}

# The support library contains references to newer platform versions.
# Don't warn about those in case this app is linking against an older
# platform version.  We know about them, and they are safe.
-dontwarn android.support.**

# Understand the @Keep support annotation.
-keep class android.support.annotation.Keep

-keep @android.support.annotation.Keep class * {*;}

-keepclasseswithmembers class * {
    @android.support.annotation.Keep <methods>;
}

-keepclasseswithmembers class * {
    @android.support.annotation.Keep <fields>;
}

-keepclasseswithmembers class * {
    @android.support.annotation.Keep <init>(...);
}

-keep class android.os.** { *; }
-keep interface android.os.** { *; }

##---------------Begin: proguard configuration for Support Libraries  ----------

-keep class androidx.appcompat.** { *; }
-keep interface androidx.appcompat.** { *; }

-keep class androidx.constraintlayout.** { *; }
-keep interface androidx.constraintlayout.** { *; }

-keep class com.google.android.material.** { *; }
-keep interface com.google.android.material.** { *; }

-keep class androidx.legacy.** { *; }
-keep interface androidx.legacy.** { *; }

-keep class androidx.recyclerview.** { *; }
-keep interface androidx.recyclerview.** { *; }

-keep class androidx.multidex.** { *; }
-keep interface androidx.multidex.** { *; }

##---------------End: proguard configuration for Support Libraries  ----------

##---------------Begin: proguard configuration for Google Libraries  ----------

-keep class com.google.android.gms.** { *; }
-keep interface com.google.android.gms.** { *; }

-keep class com.google.android.play.** { *; }
-keep interface com.google.android.play.** { *; }

-keep class com.google.maps.** { *; }
-keep interface com.google.maps.** { *; }

##---------------End: proguard configuration for Google Libraries  ----------

##---------------Begin: proguard configuration for Firebase Libraries  ----------

-keep class com.google.firebase.** { *; }
-keep interface com.google.firebase.** { *; }

-keep class com.crashlytics.sdk.** { *; }
-keep interface com.crashlytics.sdk.** { *; }

##---------------End: proguard configuration for Firebase Libraries  ----------

##---------------Begin: proguard configuration for OkHttp Library  ----------

# JSR 305 annotations are for embedding nullability information.
-dontwarn javax.annotation.**

# A resource is loaded with a relative path so the package of this class must be preserved.
-keepnames class okhttp3.internal.publicsuffix.PublicSuffixDatabase

# Animal Sniffer compileOnly dependency to ensure APIs are compatible with older versions of Java.
-dontwarn org.codehaus.mojo.animal_sniffer.*

# OkHttp platform used only on JVM and when Conscrypt dependency is available.
-dontwarn okhttp3.internal.platform.ConscryptPlatform

##---------------End: proguard configuration for OkHttp Library  ----------

##---------------Begin: proguard configuration for Gson  ----------
# Gson uses generic type information stored in a class file when working with fields. Proguard
# removes such information by default, so configure it to keep all of it.
-keepattributes Signature

# For using GSON @Expose annotation
-keepattributes *Annotation*

# Gson specific classes
-dontwarn sun.misc.**
#-keep class com.google.gson.stream.** { *; }

# Application classes that will be serialized/deserialized over Gson
-keep class com.humhum.partner.** { *; }

# Prevent proguard from stripping interface information from TypeAdapterFactory,
# JsonSerializer, JsonDeserializer instances (so they can be used in @JsonAdapter)
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer

##---------------End: proguard configuration for Gson  ----------

##---------------Begin: proguard configuration for Other Libraries  ----------

-keep class de.hdodenhof.circleimageview.** { *; }
-keep interface de.hdodenhof.circleimageview.** { *; }

-keep class com.squareup.picasso.** { *; }
-keep interface com.squareup.picasso.** { *; }

-keep class com.github.jkwiecien.** { *; }
-keep interface com.github.jkwiecien.** { *; }

-keep class net.grandcentrix.tray.** { *; }
-keep interface net.grandcentrix.tray.** { *; }

-keep class com.getkeepsafe.taptargetview.** { *; }
-keep interface ccom.getkeepsafe.taptargetview.** { *; }

-keep class com.android.support.** { *; }
-keep interface com.android.support.** { *; }

-keepclassmembernames class io.netty.** { *; }
-keepclassmembernames class org.jctools.** { *; }

##---------------End: proguard configuration for Other Libraries  ----------
