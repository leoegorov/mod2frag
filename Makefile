OUT = mod2frag
C   = clang
CC  = clang++

SRC_C    = $(wildcard *.c) ./glad/src/glad.c ./nativefiledialog/src/nfd_common.c
SRC_CPP  = $(wildcard *.cpp) $(wildcard ./imgui-1.89.9/*.cpp) $(wildcard ./imgui-1.89.9/backends/imgui_impl_opengl3.cpp ./imgui-1.89.9/backends/imgui_impl_sdl2.cpp)
SRC_OBJC = $(wildcard *.m) ./nativefiledialog/src/nfd_cocoa.m

OBJ = $(SRC_C:.c=.o) $(SRC_CPP:.cpp=.o) $(SRC_OBJC:.m=.o)

INCLUDE = -I ./SDL2.framework/Headers -I ./glad/include \
		-I ./imgui-1.89.9 -I ./imgui-1.89.9/backends \
		-I ./nativefiledialog/src -I ./nativefiledialog/src/include
FRAMEWORKS = -F /Library/Frameworks \
		-framework SDL2 -framework AppKit -framework CoreFoundation
SDL = ./SDL2.framework
RPATH = -rpath @executable_path/../Frameworks
IFR = $(INCLUDE) $(FRAMEWORKS) $(RPATH)

.PHONY: run_macos all clean
all: run_macos

%.o: %.c
	$(C) $(IFR) -c $< -o $@ -g
%.o: %.m
	$(C) $(IFR) -c $< -o $@ -g
%.o: %.cpp
	$(CC) -std=c++11 $(IFR) -c $< -o $@ -g

build_macos: $(OBJ)
	$(CC) $(OBJ) -o $(OUT) $(IFR)
debug_macos: $(OBJ)
	$(CC) $(OBJ) -o $(OUT) $(IFR) -g -O0
bundle_macos: build_macos
	mkdir -p "./build/$(OUT).app"/Contents/{MacOS,Frameworks,Resources}
	cp -R "$(SDL)" "./build/$(OUT).app/Contents/Frameworks/"
	cp Info.plist "./build/$(OUT).app/Contents/"
	cp ./$(OUT) "./build/$(OUT).app/Contents/MacOS/$(OUT)"
	cp mod2frag.icns "./build/$(OUT).app/Contents/Resources/"
	cp -r ./shaderfiles "./build/$(OUT).app/Contents/Resources/"
	cp vertex_shader.glsl "./build/$(OUT).app/Contents/Resources/"
run_macos: bundle_macos
	open ./build/$(OUT).app

clean:
	rm -f $(OUT) $(OBJ)
	rm -rf "./build/$(APP_NAME).app"