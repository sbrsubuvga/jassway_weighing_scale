#include "sensor_dll_bindings.h"
#include <windows.h>
#include <vector>
#include <sstream>

SensorDllBindings::SensorDllBindings()
    : dllHandle_(nullptr),
      openFunc_(nullptr),
      closeFunc_(nullptr),
      getWeightFunc_(nullptr),
      zeroFunc_(nullptr),
      tareFunc_(nullptr),
      setCallBackFunc_(nullptr),
      enumUsbDeviceStrFunc_(nullptr),
      setCommModeFunc_(nullptr),
      setUsbDeviceStrFunc_(nullptr),
      getWeightExFunc_(nullptr) {
  LoadDll();
}

SensorDllBindings::~SensorDllBindings() {
  UnloadDll();
}

bool SensorDllBindings::LoadDll() {
  // Try to load from current directory first (where the plugin DLL is located)
  dllHandle_ = LoadLibrary(L"SensorDll.dll");
  
  // If not found, try loading from plugin directory
  if (!dllHandle_) {
    // Get the directory where the plugin DLL is located
    wchar_t pluginPath[MAX_PATH];
    HMODULE hPlugin = NULL;
    if (GetModuleHandleEx(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | 
                          GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                          (LPCTSTR)LoadDll, &hPlugin)) {
      if (GetModuleFileName(hPlugin, pluginPath, MAX_PATH)) {
        wchar_t* lastSlash = wcsrchr(pluginPath, L'\\');
        if (lastSlash) {
          *lastSlash = L'\0';
          wchar_t dllPath[MAX_PATH];
          swprintf_s(dllPath, MAX_PATH, L"%s\\SensorDll.dll", pluginPath);
          dllHandle_ = LoadLibrary(dllPath);
        }
      }
    }
  }
  
  // Try system path
  if (!dllHandle_) {
    dllHandle_ = LoadLibrary(L"SensorDll.dll");
  }
  
  // Try alternative paths
  if (!dllHandle_) {
    dllHandle_ = LoadLibrary(L"64bit_Sensor.dll\\SensorDll.dll");
    if (!dllHandle_) {
      dllHandle_ = LoadLibrary(L"32bit_Sensor.dll\\SensorDll.dll");
    }
  }

  if (!dllHandle_) {
    return false;
  }

  openFunc_ = (OpenFunc)GetProcAddress((HMODULE)dllHandle_, "__Open");
  closeFunc_ = (CloseFunc)GetProcAddress((HMODULE)dllHandle_, "__Close");
  getWeightFunc_ = (GetWeightFunc)GetProcAddress((HMODULE)dllHandle_, "__GetWeight");
  zeroFunc_ = (ZeroFunc)GetProcAddress((HMODULE)dllHandle_, "__Zero");
  tareFunc_ = (TareFunc)GetProcAddress((HMODULE)dllHandle_, "__Tare");
  setCallBackFunc_ = (SetCallBackFunc)GetProcAddress((HMODULE)dllHandle_, "__SetCallBackFunc");
  enumUsbDeviceStrFunc_ = (EnumUsbDeviceStrFunc)GetProcAddress((HMODULE)dllHandle_, "__EnumUsbDeviceStr");
  setCommModeFunc_ = (SetCommModeFunc)GetProcAddress((HMODULE)dllHandle_, "__SetCommMode");
  setUsbDeviceStrFunc_ = (SetUsbDeviceStrFunc)GetProcAddress((HMODULE)dllHandle_, "__SetUsbDeviceStr");
  getWeightExFunc_ = (GetWeightExFunc)GetProcAddress((HMODULE)dllHandle_, "__GetWeightEx");

  return (openFunc_ != nullptr && closeFunc_ != nullptr);
}

void SensorDllBindings::UnloadDll() {
  if (dllHandle_) {
    FreeLibrary((HMODULE)dllHandle_);
    dllHandle_ = nullptr;
  }
}

bool SensorDllBindings::Open(const char* commName, int baudRate) {
  if (!openFunc_) {
    return false;
  }
  return openFunc_(commName, baudRate);
}

bool SensorDllBindings::OpenUsb(const char* deviceString) {
  if (!setCommModeFunc_ || !setUsbDeviceStrFunc_ || !openFunc_) {
    return false;
  }
  
  setCommModeFunc_(4);  // USB mode
  setUsbDeviceStrFunc_(deviceString);
  return openFunc_("", 0);
}

bool SensorDllBindings::Close() {
  if (!closeFunc_) {
    return false;
  }
  return closeFunc_();
}

std::string SensorDllBindings::GetWeight() {
  if (getWeightExFunc_) {
    char buffer[256] = {0};
    if (getWeightExFunc_(buffer)) {
      return std::string(buffer);
    }
  }
  
  if (getWeightFunc_) {
    char* result = getWeightFunc_();
    if (result) {
      return std::string(result);
    }
  }
  
  return "";
}

bool SensorDllBindings::Zero(const char* id) {
  if (!zeroFunc_) {
    return false;
  }
  return zeroFunc_(id);
}

bool SensorDllBindings::Tare(const char* id) {
  if (!tareFunc_) {
    return false;
  }
  return tareFunc_(id);
}

std::vector<std::string> SensorDllBindings::EnumerateUsbDevices() {
  std::vector<std::string> devices;
  
  if (!setCommModeFunc_ || !enumUsbDeviceStrFunc_) {
    return devices;
  }
  
  setCommModeFunc_(4);  // USB mode
  
  char buffer[4096] = {0};
  if (enumUsbDeviceStrFunc_(buffer)) {
    std::string deviceList(buffer);
    std::istringstream stream(deviceList);
    std::string line;
    
    while (std::getline(stream, line)) {
      if (!line.empty()) {
        devices.push_back(line);
      }
    }
  }
  
  return devices;
}

