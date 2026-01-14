#ifndef SENSOR_DLL_BINDINGS_H_
#define SENSOR_DLL_BINDINGS_H_

#include <string>
#include <vector>

// Forward declarations for DLL function types
typedef bool (__stdcall *OpenFunc)(const char*, int);
typedef bool (__stdcall *CloseFunc)();
typedef char* (__stdcall *GetWeightFunc)();
typedef bool (__stdcall *ZeroFunc)(const char*);
typedef bool (__stdcall *TareFunc)(const char*);
typedef void (__stdcall *SetCallBackFunc)(const char*, void*);
typedef bool (__stdcall *EnumUsbDeviceStrFunc)(char*);
typedef bool (__stdcall *SetCommModeFunc)(unsigned short);
typedef bool (__stdcall *SetUsbDeviceStrFunc)(const char*);
typedef bool (__stdcall *GetWeightExFunc)(char*);

class SensorDllBindings {
 public:
  SensorDllBindings();
  ~SensorDllBindings();

  bool Open(const char* commName, int baudRate);
  bool OpenUsb(const char* deviceString);
  bool Close();
  std::string GetWeight();
  bool Zero(const char* id);
  bool Tare(const char* id);
  std::vector<std::string> EnumerateUsbDevices();

 private:
  void* dllHandle_;
  OpenFunc openFunc_;
  CloseFunc closeFunc_;
  GetWeightFunc getWeightFunc_;
  ZeroFunc zeroFunc_;
  TareFunc tareFunc_;
  SetCallBackFunc setCallBackFunc_;
  EnumUsbDeviceStrFunc enumUsbDeviceStrFunc_;
  SetCommModeFunc setCommModeFunc_;
  SetUsbDeviceStrFunc setUsbDeviceStrFunc_;
  GetWeightExFunc getWeightExFunc_;

  bool LoadDll();
  void UnloadDll();
};

#endif  // SENSOR_DLL_BINDINGS_H_

