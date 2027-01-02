package com.profero.app

import android.content.ClipDescription
import android.content.ClipboardManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.OpenableColumns
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "com.profero.app/platform"
        private const val GEMINI_PACKAGE = "com.google.android.apps.bard"
        private const val GEMINI_WEB_URL = "https://gemini.google.com"
        private const val CHATGPT_PACKAGE = "com.openai.chatgpt"
        private const val CHATGPT_WEB_URL = "https://chatgpt.com"
        private const val CLAUDE_PACKAGE = "com.anthropic.claude"
        private const val CLAUDE_WEB_URL = "https://claude.ai"
        private const val MAX_SHARE_BYTES = 5 * 1024 * 1024 // 5 MB safety limit
    }

    private var methodChannel: MethodChannel? = null
    private var pendingInitialShare: Map<String, String>? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        pendingInitialShare = extractSharePayload(intent)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        methodChannel = channel

        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "getInitialShare" -> {
                    val payload = pendingInitialShare
                    pendingInitialShare = null
                    result.success(payload)
                }
                "hasPlainTextClipboard" -> {
                    result.success(hasPlainTextClipboard())
                }
                "openGemini" -> {
                    result.success(openLlmApp("gemini"))
                }
                "openLlmApp" -> {
                    val provider = call.argument<String>("provider") ?: "gemini"
                    result.success(openLlmApp(provider))
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val payload = extractSharePayload(intent) ?: return
        val channel = methodChannel
        if (channel != null) {
            channel.invokeMethod("onShareReceived", payload)
        } else {
            pendingInitialShare = payload
        }
    }

    private fun hasPlainTextClipboard(): Boolean {
        val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as? ClipboardManager
            ?: return false
        val desc = clipboard.primaryClipDescription ?: return false
        return desc.hasMimeType(ClipDescription.MIMETYPE_TEXT_PLAIN) ||
            desc.hasMimeType(ClipDescription.MIMETYPE_TEXT_HTML)
    }

    private fun openLlmApp(provider: String): Boolean {
        val (pkg, webUrl) = when (provider.lowercase()) {
            "chatgpt" -> CHATGPT_PACKAGE to CHATGPT_WEB_URL
            "claude" -> CLAUDE_PACKAGE to CLAUDE_WEB_URL
            else -> GEMINI_PACKAGE to GEMINI_WEB_URL
        }
        return try {
            val launchIntent = packageManager.getLaunchIntentForPackage(pkg)
            if (launchIntent != null) {
                launchIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                startActivity(launchIntent)
                true
            } else {
                val webIntent = Intent(Intent.ACTION_VIEW, Uri.parse(webUrl)).apply {
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(webIntent)
                true
            }
        } catch (_: Exception) {
            try {
                val webIntent = Intent(Intent.ACTION_VIEW, Uri.parse(webUrl)).apply {
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                startActivity(webIntent)
                true
            } catch (_: Exception) {
                false
            }
        }
    }

    private fun extractSharePayload(intent: Intent?): Map<String, String>? {
        if (intent == null || intent.action != Intent.ACTION_SEND) return null
        val mimeType = intent.type ?: "text/plain"

        val streamUri: Uri? = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            intent.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java)
        } else {
            @Suppress("DEPRECATION")
            intent.getParcelableExtra(Intent.EXTRA_STREAM)
        }

        if (streamUri != null) {
            val content = readTextFromUri(streamUri)
            if (!content.isNullOrBlank()) {
                val fileName = resolveDisplayName(streamUri) ?: "shared_export"
                return mapOf(
                    "type" to "file",
                    "fileName" to fileName,
                    "mimeType" to mimeType,
                    "content" to content,
                )
            }
        }

        val sharedText = intent.getStringExtra(Intent.EXTRA_TEXT)
        if (!sharedText.isNullOrBlank()) {
            return mapOf(
                "type" to "text",
                "mimeType" to mimeType,
                "text" to sharedText,
            )
        }

        return null
    }

    private fun readTextFromUri(uri: Uri): String? {
        return try {
            contentResolver.openInputStream(uri)?.use { input ->
                val out = ByteArrayOutputStream()
                val buf = ByteArray(8192)
                var total = 0
                while (true) {
                    val read = input.read(buf)
                    if (read <= 0) break
                    total += read
                    if (total > MAX_SHARE_BYTES) break
                    out.write(buf, 0, read)
                }
                out.toString(Charsets.UTF_8.name())
            }
        } catch (_: Exception) {
            null
        }
    }

    private fun resolveDisplayName(uri: Uri): String? {
        return try {
            contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
                ?.use { cursor ->
                    if (cursor.moveToFirst()) {
                        val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                        if (idx >= 0) cursor.getString(idx) else null
                    } else null
                }
        } catch (_: Exception) {
            null
        }
    }
}
