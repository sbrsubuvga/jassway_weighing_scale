// sensorTest.cpp : 此文件包含 "main" 函数。程序执行将在此处开始并结束。
//

#include <iostream>
#include "windows.h"

extern "C"
{
	using __Open = BOOL(CALLBACK*)(char*, int);
	using __Close = BOOL(CALLBACK*)();
	using __GetWeight = char* (CALLBACK*)();
	using __Zero = BOOL (CALLBACK*)(char*);
	using __Tare = BOOL (CALLBACK*)(char*);
	using Fp = void (CALLBACK*)(double, double, double, int, int, int, int, int, int, int, int);
	using __SetCallBackFunc = void (CALLBACK*)(char*, Fp);

}

int main()
{
    std::cout << "Hello World!" << std::endl;
	/*for (size_t i = 0; i < 100; i++) {
		std::cout << "第" << i << "次" << std::endl;
		try {
			HMODULE hModule = LoadLibrary(L"SensorDll.dll");
			if (hModule) {
				std::cout << "load library ok" << std::endl;
				__Open open = (__Open)GetProcAddress(hModule, "__Open");
				__GetWeight getWeight = (__GetWeight)GetProcAddress(hModule, "__GetWeight");
				__Close close = (__Close)GetProcAddress(hModule, "__Close");
				BOOL x = open(const_cast<char*>("COM2"), 9600);
				if (!x) {
					std::cout << "invoke open method error" << std::endl;
					try {
						FreeLibrary(hModule);
						std::cout << "free library ok 1" << std::endl;
					} catch (...) {
						std::cout << "free library error 1" << std::endl;
					}
				} else {
					try {
						char* weight = getWeight();
						if (weight != nullptr) {
							std::string s = weight;
							std::cout << "the weight is :" << s << std::endl;
						} else {
							std::cout << "getWeight error" << std::endl;
						}
						close();
						FreeLibrary(hModule);
					} catch (...) {
						std::cout << "getWeight or close error" << std::endl;
					}
				}
			} else {
				std::cout << "load library return null" << std::endl;
			}
		} catch (...) {
			std::cout << "unknow exception catched" << std::endl;
		}
		std::cout << std::endl;
	}
	std::cout << "done" << std::endl;*/
	try {
		HMODULE hModule = LoadLibrary(L"SensorDll.dll");
		__Open open = (__Open)GetProcAddress(hModule, "__Open");
		__GetWeight getWeight = (__GetWeight)GetProcAddress(hModule, "__GetWeight");
		__Close close = (__Close)GetProcAddress(hModule, "__Close");
		BOOL x = open(const_cast<char*>("COM2"), 9600);
		for (size_t i = 0; i < 1000; i++) {
			Sleep(200);
			char* weight = getWeight();
			std::cout << "第" << i << "次,重量:" << weight << std::endl;
		}
		close();
		FreeLibrary(hModule);
	} catch (...) {
		std::cout << "unknow exception catched" << std::endl;
	}
	std::cout << "done !!" << std::endl;
}

// 运行程序: Ctrl + F5 或调试 >“开始执行(不调试)”菜单
// 调试程序: F5 或调试 >“开始调试”菜单

// 入门使用技巧: 
//   1. 使用解决方案资源管理器窗口添加/管理文件
//   2. 使用团队资源管理器窗口连接到源代码管理
//   3. 使用输出窗口查看生成输出和其他消息
//   4. 使用错误列表窗口查看错误
//   5. 转到“项目”>“添加新项”以创建新的代码文件，或转到“项目”>“添加现有项”以将现有代码文件添加到项目
//   6. 将来，若要再次打开此项目，请转到“文件”>“打开”>“项目”并选择 .sln 文件
