package tech.geelab.captcha.geelab_captcha_flutter_plugin

import android.app.Activity
import android.content.Context
import android.content.res.Configuration
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import org.json.JSONArray
import org.json.JSONObject
import tech.geelab.captcha.GeelabCaptchaClient
import tech.geelab.captcha.GeelabCaptchaConfig

class GeelabCaptchaFlutterPlugin : FlutterPlugin, MethodCallHandler, ActivityAware {
  private var activity: Activity? = null
  private lateinit var channel: MethodChannel
  private var captchaClient: GeelabCaptchaClient? = null

  override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(binding.binaryMessenger, "geelab_captcha_flutter_plugin")
    channel.setMethodCallHandler(this)
  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    when (call.method) {
      "initWithCaptcha" -> initWithCaptcha(activity ?: run { result.error("NO_ACTIVITY", "An Activity is required", null); return }, call.arguments as? Map<*, *>)
      "verify" -> captchaClient?.verifyWithCaptcha()
      "close" -> captchaClient?.cancel()
      "configurationChanged" -> captchaClient?.configurationChanged(Configuration())
      "getPlatformVersion" -> result.success(GeelabCaptchaClient.getVersion())
      else -> { result.notImplemented(); return }
    }
    result.success(null)
  }

  private fun initWithCaptcha(context: Context, arguments: Map<*, *>?) {
    val captchaId = arguments?.get("captchaId") as? String ?: return
    val builder = GeelabCaptchaConfig.Builder()
    val config = arguments["config"] as? Map<*, *>
    val params = HashMap<String, Any>()
    config?.let {
      (it["resourcePath"] as? String)?.let(builder::setResourcePath)
      (it["debugEnable"] as? Boolean)?.let(builder::setDebug)
      (it["canceledOnTouchOutside"] as? Boolean)?.let(builder::setCanceledOnTouchOutside)
      (it["timeout"] as? Int)?.let(builder::setTimeOut)
      (it["language"] as? String)?.let(builder::setLanguage)
      (it["staticServers"] as? List<*>)?.filterIsInstance<String>()?.toTypedArray()?.let(builder::setStaticServers)
      (it["apiServers"] as? List<*>)?.filterIsInstance<String>()?.toTypedArray()?.let(builder::setApiServers)
      (it["protocol"] as? String)?.let { value -> params["protocol"] = value }
      (it["userInterfaceStyle"] as? Int)?.let { value -> params["displayMode"] = value }
      (it["backgroundColor"] as? String)?.let { value -> params["bgColor"] = if (value.length == 8) "#$value" else "#FF$value" }
      (it["additionalParameter"] as? Map<*, *>)?.forEach { (key, value) -> if (key is String && value != null) params[key] = if (value is List<*>) JSONArray(value) else value }
    }
    builder.setParams(params)
    captchaClient = GeelabCaptchaClient.getClient(context).also { client ->
      (config?.get("logEnable") as? Boolean)?.let(client::setLogEnable)
      client.init(captchaId, builder.build())
      client.addOnSuccessListener { status, response -> channel.invokeMethod("onResult", mapOf("status" to if (status) "1" else "0", "result" to jsonMap(response))) }
      client.addOnFailureListener { error ->
        val json = JSONObject(error)
        channel.invokeMethod("onError", mapOf("code" to json.optString("code"), "msg" to json.optString("msg"), "desc" to json.optJSONObject("desc")?.toString()))
      }
      client.addOnWebViewShowListener { channel.invokeMethod("onShow", mapOf("show" to "1")) }
    }
  }

  private fun jsonMap(source: String): Map<String, Any> {
    val json = JSONObject(source)
    return buildMap { json.keys().forEach { put(it, json.get(it)) } }
  }

  override fun onAttachedToActivity(binding: ActivityPluginBinding) { activity = binding.activity }
  override fun onDetachedFromActivityForConfigChanges() = onDetachedFromActivity()
  override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) = onAttachedToActivity(binding)
  override fun onDetachedFromActivity() { captchaClient?.destroy(); captchaClient = null; activity = null }
  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) { channel.setMethodCallHandler(null) }
}
