package com.studylibrary.app

import android.app.DownloadManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import android.view.WindowManager

class MainActivity : FlutterFragmentActivity() {
    private val CHANNEL = "com.studylibrary.app/installer"
    private val UPI_CHANNEL = "study_library/upi_intent"
    private val REQ_UPI_PAY = 4109
    private var pendingUpiResult: MethodChannel.Result? = null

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
                "startBackgroundDownload" -> {
                    val url = call.argument<String>("url")
                    val fileName = call.argument<String>("fileName") ?: "StudyLibrary-update.apk"
                    val title = call.argument<String>("title") ?: "Downloading App Update"
                    if (url.isNullOrBlank() || !url.startsWith("https://")) {
                        result.error("INVALID_URL", "Download URL must start with https://", null)
                        return@setMethodCallHandler
                    }
                    try {
                        val dm = getSystemService(Context.DOWNLOAD_SERVICE) as DownloadManager
                        val targetDir = getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS)
                        if (targetDir == null) {
                            result.error("STORAGE_UNAVAILABLE", "External downloads directory is unavailable", null)
                            return@setMethodCallHandler
                        }
                        val targetFile = File(targetDir, fileName)
                        if (targetFile.exists()) {
                            targetFile.delete()
                        }
                        val request = DownloadManager.Request(Uri.parse(url)).apply {
                            setTitle(title)
                            setDescription("Downloading in background...")
                            setMimeType("application/vnd.android.package-archive")
                            setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED)
                            setAllowedOverMetered(true)
                            setAllowedOverRoaming(true)
                            setDestinationUri(Uri.fromFile(targetFile))
                        }
                        val downloadId = dm.enqueue(request)
                        result.success(
                            mapOf(
                                "downloadId" to downloadId,
                                "filePath" to targetFile.absolutePath
                            )
                        )
                    } catch (e: Exception) {
                        result.error("DOWNLOAD_START_FAILED", e.message, null)
                    }
                }
                "getDownloadStatus" -> {
                    val downloadId = (call.argument<Number>("downloadId"))?.toLong() ?: -1L
                    if (downloadId <= 0L) {
                        result.success(mapOf("status" to "unknown"))
                        return@setMethodCallHandler
                    }
                    try {
                        val dm = getSystemService(Context.DOWNLOAD_SERVICE) as DownloadManager
                        val query = DownloadManager.Query().setFilterById(downloadId)
                        dm.query(query).use { cursor ->
                            if (cursor != null && cursor.moveToFirst()) {
                                val statusCol = cursor.getColumnIndex(DownloadManager.COLUMN_STATUS)
                                val downloadedCol = cursor.getColumnIndex(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR)
                                val totalCol = cursor.getColumnIndex(DownloadManager.COLUMN_TOTAL_SIZE_BYTES)
                                val reasonCol = cursor.getColumnIndex(DownloadManager.COLUMN_REASON)
                                val rawStatus = if (statusCol >= 0) cursor.getInt(statusCol) else -1
                                val statusStr = when (rawStatus) {
                                    DownloadManager.STATUS_PENDING -> "pending"
                                    DownloadManager.STATUS_RUNNING -> "running"
                                    DownloadManager.STATUS_PAUSED -> "paused"
                                    DownloadManager.STATUS_SUCCESSFUL -> "successful"
                                    DownloadManager.STATUS_FAILED -> "failed"
                                    else -> "unknown"
                                }
                                result.success(
                                    mapOf(
                                        "status" to statusStr,
                                        "bytesDownloaded" to if (downloadedCol >= 0) cursor.getLong(downloadedCol) else 0L,
                                        "totalBytes" to if (totalCol >= 0) cursor.getLong(totalCol) else 0L,
                                        "reason" to if (reasonCol >= 0) cursor.getInt(reasonCol) else 0
                                    )
                                )
                            } else {
                                result.success(mapOf("status" to "unknown"))
                            }
                        }
                    } catch (e: Exception) {
                        result.success(mapOf("status" to "unknown"))
                    }
                }
                "cancelBackgroundDownload" -> {
                    val downloadId = (call.argument<Number>("downloadId"))?.toLong() ?: -1L
                    try {
                        if (downloadId > 0L) {
                            val dm = getSystemService(Context.DOWNLOAD_SERVICE) as DownloadManager
                            dm.remove(downloadId)
                        }
                        result.success(true)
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
                    val libraryName = call.argument<String>("libraryName") ?: "Study Library"
                    SeatOccupancyWidgetProvider.updateAllWidgets(applicationContext, libraryName, occupied, total)
                    result.success(true)
                }
                "updateStudentWidget" -> {
                    val studentName = call.argument<String>("studentName") ?: "Student"
                    val deskLabel = call.argument<String>("deskLabel") ?: "No Desk"
                    val daysRemaining = (call.argument<Int>("daysRemaining") ?: -999).toLong()
                    val libraryName = call.argument<String>("libraryName") ?: "Study Library"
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

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, UPI_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "launchUpiIntent" -> {
                    val uriStr = call.argument<String>("uri")
                    if (uriStr.isNullOrBlank() || !uriStr.startsWith("upi://")) {
                        result.error("INVALID_UPI_URI", "URI must start with upi://", null)
                        return@setMethodCallHandler
                    }
                    if (pendingUpiResult != null) {
                        pendingUpiResult?.success(
                            mapOf("status" to "cancelled", "rawResponse" to "Superseded by new request")
                        )
                        pendingUpiResult = null
                    }
                    try {
                        val payIntent = Intent(Intent.ACTION_VIEW, Uri.parse(uriStr))
                        val chooser = Intent.createChooser(payIntent, "Pay with UPI App")
                        if (payIntent.resolveActivity(packageManager) != null) {
                            pendingUpiResult = result
                            @Suppress("DEPRECATION")
                            startActivityForResult(chooser, REQ_UPI_PAY)
                        } else {
                            result.success(mapOf("status" to "unavailable", "rawResponse" to "No UPI app found"))
                        }
                    } catch (e: Exception) {
                        pendingUpiResult = null
                        result.success(mapOf("status" to "unavailable", "rawResponse" to (e.message ?: "")))
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode != REQ_UPI_PAY) return
        val callback = pendingUpiResult ?: return
        pendingUpiResult = null

        val rawResponse = data?.getStringExtra("response")
            ?: data?.getStringExtra("Response")
            ?: ""

        if (rawResponse.isBlank()) {
            val status = if (resultCode == RESULT_CANCELED) "cancelled" else "unknown"
            callback.success(mapOf("status" to status, "rawResponse" to ""))
            return
        }

        val params = mutableMapOf<String, String>()
        rawResponse.split("&").forEach { pair ->
            val idx = pair.indexOf("=")
            if (idx > 0) {
                val key = pair.substring(0, idx).trim().lowercase()
                val value = pair.substring(idx + 1).trim()
                params[key] = value
            }
        }

        val statusRaw = (params["status"] ?: "").lowercase()
        val normalizedStatus = when {
            statusRaw == "success" -> "success"
            statusRaw == "submitted" || statusRaw == "pending" -> "pending"
            statusRaw == "failure" || statusRaw == "failed" -> "failed"
            resultCode == RESULT_CANCELED -> "cancelled"
            else -> "unknown"
        }

        callback.success(
            mapOf(
                "status" to normalizedStatus,
                "rawResponse" to rawResponse,
                "approvalRefNo" to (params["approvalrefno"] ?: ""),
                "txnId" to (params["txnid"] ?: ""),
                "txnRef" to (params["txnref"] ?: ""),
                "responseCode" to (params["responsecode"] ?: ""),
            )
        )
    }
}
