#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>
#include <flutter/standard_method_codec.h>
#include <windows.h>
#include <memory>
#include <string>
#include <vector>

#include "jassway_weighing_scale_plugin.h"
#include "sensor_dll_bindings.h"

namespace {

class JasswayWeighingScalePlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  JasswayWeighingScalePlugin();

  virtual ~JasswayWeighingScalePlugin();

 private:
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
  
  SensorDllBindings* sensorDll_;
};

// static
void JasswayWeighingScalePlugin::RegisterWithRegistrar(
    flutter::PluginRegistrarWindows *registrar) {
  auto channel =
      std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
          registrar->messenger(), "jassway_weighing_scale",
          &flutter::StandardMethodCodec::GetInstance());

  auto plugin = std::make_unique<JasswayWeighingScalePlugin>();

  channel->SetMethodCallHandler(
      [plugin_pointer = plugin.get()](const auto &call, auto result) {
        plugin_pointer->HandleMethodCall(call, std::move(result));
      });

  registrar->AddPlugin(std::move(plugin));
}

JasswayWeighingScalePlugin::JasswayWeighingScalePlugin() {
  sensorDll_ = new SensorDllBindings();
}

JasswayWeighingScalePlugin::~JasswayWeighingScalePlugin() {
  if (sensorDll_) {
    delete sensorDll_;
  }
}

void JasswayWeighingScalePlugin::HandleMethodCall(
    const flutter::MethodCall<flutter::EncodableValue> &method_call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  
  if (method_call.method_name().compare("open") == 0) {
    const auto* arguments = std::get_if<flutter::EncodableMap>(method_call.arguments());
    if (!arguments) {
      result->Error("INVALID_ARGUMENT", "Invalid arguments");
      return;
    }
    
    std::string commName;
    int baudRate = 9600;
    
    auto commNameIt = arguments->find(flutter::EncodableValue("commName"));
    if (commNameIt != arguments->end()) {
      commName = std::get<std::string>(commNameIt->second);
    }
    
    auto baudRateIt = arguments->find(flutter::EncodableValue("baudRate"));
    if (baudRateIt != arguments->end()) {
      baudRate = std::get<int>(baudRateIt->second);
    }
    
    bool success = sensorDll_->Open(commName.c_str(), baudRate);
    result->Success(flutter::EncodableValue(success));
    
  } else if (method_call.method_name().compare("openUsb") == 0) {
    const auto* arguments = std::get_if<flutter::EncodableMap>(method_call.arguments());
    if (!arguments) {
      result->Error("INVALID_ARGUMENT", "Invalid arguments");
      return;
    }
    
    std::string deviceString;
    auto deviceIt = arguments->find(flutter::EncodableValue("deviceString"));
    if (deviceIt != arguments->end()) {
      deviceString = std::get<std::string>(deviceIt->second);
    }
    
    bool success = sensorDll_->OpenUsb(deviceString.c_str());
    result->Success(flutter::EncodableValue(success));
    
  } else if (method_call.method_name().compare("close") == 0) {
    bool success = sensorDll_->Close();
    result->Success(flutter::EncodableValue(success));
    
  } else if (method_call.method_name().compare("getWeight") == 0) {
    std::string weight = sensorDll_->GetWeight();
    result->Success(flutter::EncodableValue(weight));
    
  } else if (method_call.method_name().compare("zero") == 0) {
    const auto* arguments = std::get_if<flutter::EncodableMap>(method_call.arguments());
    if (!arguments) {
      result->Error("INVALID_ARGUMENT", "Invalid arguments");
      return;
    }
    
    std::string id = "1234";
    auto idIt = arguments->find(flutter::EncodableValue("id"));
    if (idIt != arguments->end()) {
      id = std::get<std::string>(idIt->second);
    }
    
    bool success = sensorDll_->Zero(id.c_str());
    result->Success(flutter::EncodableValue(success));
    
  } else if (method_call.method_name().compare("tare") == 0) {
    const auto* arguments = std::get_if<flutter::EncodableMap>(method_call.arguments());
    if (!arguments) {
      result->Error("INVALID_ARGUMENT", "Invalid arguments");
      return;
    }
    
    std::string id = "1234";
    auto idIt = arguments->find(flutter::EncodableValue("id"));
    if (idIt != arguments->end()) {
      id = std::get<std::string>(idIt->second);
    }
    
    bool success = sensorDll_->Tare(id.c_str());
    result->Success(flutter::EncodableValue(success));
    
  } else if (method_call.method_name().compare("enumerateUsbDevices") == 0) {
    std::vector<std::string> devices = sensorDll_->EnumerateUsbDevices();
    flutter::EncodableList deviceList;
    for (const auto& device : devices) {
      deviceList.push_back(flutter::EncodableValue(device));
    }
    result->Success(flutter::EncodableValue(deviceList));
    
  } else if (method_call.method_name().compare("setWeightCallback") == 0) {
    // Callback setup handled by native side
    result->Success(flutter::EncodableValue(true));
    
  } else if (method_call.method_name().compare("setStatusCallback") == 0) {
    // Callback setup handled by native side
    result->Success(flutter::EncodableValue(true));
    
  } else {
    result->NotImplemented();
  }
}

}  // namespace

void JasswayWeighingScalePluginRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  JasswayWeighingScalePlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
