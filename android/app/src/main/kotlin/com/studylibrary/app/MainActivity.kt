package com.studylibrary.app

import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import android.view.WindowManager

class MainActivity : FlutterFragmentActivity() {
    private val CHANNEL = "com.studylibrary.app/installer"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "canInstallPackages" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        result.success(packageManager.canRequestPackageInstalls())
                    } else {
                        result.success(true)
                    }
                }
                "openInstallPermissionSettings" -> {
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                        val intent = Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES).apply {
                            data = Uri.parse("package:$packageName")
                            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        }
                        startActivity(intent)
                        result.success(true)
                    } else {
                        result.success(true)
                    }
                }
                "verifyApk" -> {
                    val filePath = call.argument<String>("filePath")
                    if (filePath == null) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    val file = File(filePath)
                    if (!file.exists() || file.length() < 1024 * 1024) {
                        result.success(false)
                        return@setMethodCallHandler
                    }
                    try {
                        val archiveInfo = packageManager.getPackageArchiveInfo(filePath, 0)
                        if (archiveInfo != null && archiveInfo.packageName == packageName) {
                            result.success(true)
                        } else {
                            result.success(false)
                        }
                    } catch (e: Exception) {
                        result.success(false)
                    }
                }
                "installApk" -> {
                    val filePath = call.argument<String>("filePath")
                    if (filePath == null) {
                        result.error("INVALID_PATH", "File path is null", null)
                        return@setMethodCallHandler
                    }
                    val file = File(filePath)
                    if (!file.exists()) {
                        result.error("FILE_NOT_FOUND", "APK file does not exist", null)
                        return@setMethodCallHandler
                    }
                    try {
                        val authority = "${applicationContext.packageName}.fileprovider"
                        val contentUri: Uri = try {
                            FileProvider.getUriForFile(this, authority, file)
                        } catch (ex: Exception) {
                            val cacheFile = File(cacheDir, "studylibrary_install.apk")
                            file.copyTo(cacheFile, overwrite = true)
                            FileProvider.getUriForFile(this, authority, cacheFile)
                        }
                        val intent = Intent(Intent.ACTION_VIEW).apply {
                            setDataAndType(contentUri, "application/vnd.android.package-archive")
                            addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                            addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP)
                        }
                        startActivity(intent)
                        result.success(true)
                    } catch (e: Exception) {
                        result.error("INSTALL_FAILED", e.message, null)
                    }
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "study_library/secure_screen").setMethodCallHandler { call, result ->
            when (call.method) {
                "setSecureFlag" -> {
                    val secure = call.argument<Boolean>("secure") ?: false
                    if (secure) {
                        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    } else {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "study_library/app_widget").setMethodCallHandler { call, result ->
            when (call.method) {
                "updateSeatWidget" -> {
                    val occupied = (call.argument<Int>("occupied") ?: 0).toLong()
                    val total = (call.argument<Int>("total") ?: 0).toLong()
                    val libraryName = call.argument<String>("libraryName") ?: "Cozy Corner Library"
                    SeatOccupancyWidgetProvider.updateAllWidgets(applicationContext, libraryName, occupied, total)
                    result.success(true)
                }
                "updateStudentWidget" -> {
                    val studentName = call.argument<String>("studentName") ?: "Student"
                    val deskLabel = call.argument<String>("deskLabel") ?: "No Desk"
                    val daysRemaining = (call.argument<Int>("daysRemaining") ?: -999).toLong()
                    val libraryName = call.argument<String>("libraryName") ?: "Cozy Corner Library"
                    SeatOccupancyWidgetProvider.updateAllStudentWidgets(
                        applicationContext,
                        libraryName,
                        studentName,
                        deskLabel,
                        daysRemaining
                    )
                    result.success(true)
                }
                "clearWidget" -> {
                    SeatOccupancyWidgetProvider.clearAllWidgets(applicationContext)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }
}
