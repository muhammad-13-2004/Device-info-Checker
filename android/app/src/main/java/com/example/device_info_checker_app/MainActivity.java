package com.example.device_info_checker_app;

import android.os.Build;
import android.os.Bundle;

import androidx.annotation.NonNull;

import java.util.HashMap;
import java.util.Map;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.BasicMessageChannel;
import io.flutter.plugin.common.StringCodec;

public class MainActivity extends FlutterActivity {

    private static final String METHOD_CHANNEL = "com.example.device_info/methods";
    private static final String MESSAGE_CHANNEL = "com.example.device_info/messages";

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);

        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), METHOD_CHANNEL)
                .setMethodCallHandler((call, result) -> {
                    if (call.method.equals("getDeviceInfo")) {
                        Map<String, String> data = new HashMap<>();
                        data.put("Brand", Build.BRAND);
                        data.put("Model", Build.MODEL);
                        data.put("Manufacturer", Build.MANUFACTURER);
                        data.put("Android Version", Build.VERSION.RELEASE);
                        data.put("SDK Version", String.valueOf(Build.VERSION.SDK_INT));
                        result.success(data);
                    } else {
                        result.notImplemented();
                    }
                });

        new BasicMessageChannel<String>(
                flutterEngine.getDartExecutor().getBinaryMessenger(),
                MESSAGE_CHANNEL,
                StringCodec.INSTANCE
        ).setMessageHandler((message, reply) -> {
            String response = "Android received: " + message;
            reply.reply(response);
        });
    }
}
