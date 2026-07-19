#include <windows.h>
#include <iostream>

class AionexApp {
public:
    AionexApp() {
        std::cout << "AIONEX Desktop Application (Windows)" << std::endl;
    }
    
    int run() {
        MSG msg = {};
        while (GetMessage(&msg, nullptr, 0, 0)) {
            TranslateMessage(&msg);
            DispatchMessage(&msg);
        }
        return 0;
    }
};

int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, 
                   LPSTR lpCmdLine, int nCmdShow) {
    AionexApp app;
    return app.run();
}
