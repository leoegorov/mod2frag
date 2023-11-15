OUT = mod2frag
C   = clang
CC  = clang++
export MACOSX_DEPLOYMENT_TARGET = 10.15

SRC_C    = $(wildcard *.c) ./glad/src/glad.c ./nativefiledialog/src/nfd_common.c
SRC_CPP  = $(wildcard *.cpp) $(wildcard ./imgui-1.89.9/*.cpp) \
			$(wildcard ./imgui-1.89.9/backends/imgui_impl_opengl3.cpp ./imgui-1.89.9/backends/imgui_impl_sdl2.cpp)
SRC_OBJC = $(wildcard *.m) ./nativefiledialog/src/nfd_cocoa.m

INCLUDE = -I ./SDL2.framework/Headers -I ./glad/include \
			-I ./imgui-1.89.9 -I ./imgui-1.89.9/backends \
			-I ./nativefiledialog/src -I ./nativefiledialog/src/include
FRAMEWORKS = -F /Library/Frameworks \
			-framework SDL2 -framework AppKit -framework CoreFoundation
RPATH = -rpath @executable_path/../Frameworks
IFR = $(INCLUDE) $(FRAMEWORKS) $(RPATH)
SDL = ./SDL2.framework

MACOSARMOBJ = $(SRC_C:.c=.macosarm.o) $(SRC_CPP:.cpp=.macosarm.o) $(SRC_OBJC:.m=.macosarm.o)
MACOSX64OBJ = $(SRC_C:.c=.macosx64.o) $(SRC_CPP:.cpp=.macosx64.o) $(SRC_OBJC:.m=.macosx64.o)
OBJ         = $(MACOSARMOBJ) $(MACOSX64OBJ) 

.PHONY: run_macos all clean
all: run_macos_arm

%.macosarm.o: %.c
	$(C) $(IFR) -c $< -o $@ -g
%.macosarm.o: %.m
	$(C) $(IFR) -c $< -o $@ -g
%.macosarm.o: %.cpp
	$(CC) -std=c++17 $(IFR) -c $< -o $@ -g
link_macos_arm: $(MACOSARMOBJ)
	$(CC) $(MACOSARMOBJ) -o $(OUT) $(IFR)
debug_macos_arm: $(MACOSARMOBJ)
	$(CC) $(MACOSARMOBJ) -o $(OUT) $(IFR) -g -O0
bundle_macos_arm: link_macos_arm
	mkdir -p "./build/$(OUT).app"/Contents/{MacOS,Frameworks,Resources}
	cp -R "$(SDL)" "./build/$(OUT).app/Contents/Frameworks/"
	cp Info.plist "./build/$(OUT).app/Contents/"
	cp ./$(OUT) "./build/$(OUT).app/Contents/MacOS/$(OUT)"
	cp mod2frag.icns "./build/$(OUT).app/Contents/Resources/"
	cp -r ./shaderfiles "./build/$(OUT).app/Contents/Resources/"
	cp vertex_shader.glsl "./build/$(OUT).app/Contents/Resources/"
run_macos_arm: bundle_macos_arm
	open ./build/$(OUT).app

%.macosx64.o: %.c
	$(C) -arch x86_64 $(IFR) -c $< -o $@ -g
%.macosx64.o: %.m
	$(C) -arch x86_64 $(IFR) -c $< -o $@ -g
%.macosx64.o: %.cpp
	$(CC) -arch x86_64 -std=c++11 $(IFR) -c $< -o $@ -g
link_macos_x64: $(MACOSX64OBJ)
	$(CC) -arch x86_64 $(MACOSX64OBJ) -o $(OUT) $(IFR)
debug_macos_x64: $(MACOSX64OBJ)
	$(CC) -arch x86_64 $(MACOSX64OBJ) -o $(OUT) $(IFR) -g -O0
bundle_macos_x64: link_macos_x64
	mkdir -p "./build/$(OUT).app"/Contents/{MacOS,Frameworks,Resources}
	cp -R "$(SDL)" "./build/$(OUT).app/Contents/Frameworks/"
	cp Info.plist "./build/$(OUT).app/Contents/"
	cp ./$(OUT) "./build/$(OUT).app/Contents/MacOS/$(OUT)"
	cp mod2frag.icns "./build/$(OUT).app/Contents/Resources/"
	cp -r ./shaderfiles "./build/$(OUT).app/Contents/Resources/"
	cp vertex_shader.glsl "./build/$(OUT).app/Contents/Resources/"
run_macos_x64: bundle_macos_x64
	open ./build/$(OUT).app


clean:
	rm -f $(OUT) $(OBJ)
	rm -rf "./build/$(APP_NAME).app"