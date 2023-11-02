BEFORE DEPLOYING
=====

- [x] bundle frameworks in local directory and build with ``-rpath @loader_path/Frameworks``
- [ ] macos automate build
- [ ] cross compile to linux / win
- [ ] document build instructions
- [ ] write something about it on gitlab
- [ ] models: cgns import
- [ ] upload rendering to shadertoy button


COMPILE HINTS
=====
```
// On linux compile with:
// g++ -std=c++17 main.cpp glad/src/glad.c -I./glad/include -o prog -lSDL2 -ldl
// On windows compile with (if using mingw)
// g++ main.cpp ./glad/src/glad.c -I./glad/include -o prog.exe -lmingw32 -lSDL2main -lSDL2
//
// up-new (gentoo):
// clang++ main.cpp menuWindow.cpp glslWindow.cpp ./glad/src/glad.c ./imgui-1.89.9/imgui.cpp ./imgui-1.89.9/imgui_demo.cpp ./imgui-1.89.9/imgui_draw.cpp ./imgui-1.89.9/imgui_tables.cpp ./imgui-1.89.9/imgui_widgets.cpp ./imgui-1.89.9/backends/imgui_impl_opengl3.cpp ./imgui-1.89.9/backends/imgui_impl_sdl2.cpp -o myOpenGLApp -std=c++11 -lSDL2 -ldl -I /usr/portage/media-libs/libsdl2/files -I ./glad/include -I ./imgui-1.89.9 -I ./imgui-1.89.9/backends
```