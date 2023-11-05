# Output binary name
OUT = mod2frag
# Compiler to use
CC = clang++
C = clang
# Compiler flags
CPPFLAGS = -std=c++11
# Source files
APP_SRC = main.cpp menuWindow.cpp glslWindow.cpp
GLAD_SRC = ./glad/src/glad.c
IMGUI_SRC = $(wildcard ./imgui-1.89.9/*.cpp)
IMGUI_BACKEND_SRC = $(wildcard ./imgui-1.89.9/backends/imgui_impl_opengl3.cpp ./imgui-1.89.9/backends/imgui_impl_sdl2.cpp)
DIALOG_C = ./nativefiledialog/src/nfd_cocoa.m  # macOS-specific file
DIALOG_COMMON = ./nativefiledialog/src/nfd_common.c
# Object files
OBJ = $(APP_SRC:.cpp=.o) $(IMGUI_SRC:.cpp=.o) $(IMGUI_BACKEND_SRC:.cpp=.o) $(GLAD_SRC:.c=.o) $(DIALOG_C:.m=.o) $(DIALOG_COMMON:.c=.o)
# Include directories
INCLUDE_DIRS =  -I ./SDL2.framework/Headers -I ./glad/include -I ./imgui-1.89.9 -I ./imgui-1.89.9/backends -I ./nativefiledialog/src -I ./nativefiledialog/src/include
# Frameworks and libraries 
FRAMEWORKS = -F ./ -F /Library/Frameworks -framework SDL2 -framework AppKit -framework CoreFoundation
# RPath for runtime loading of libraries
# RPATH = -rpath /Library/Frameworks  # system wide and development
RPATH = -rpath @executable_path/../Frameworks

# Debug flags
DEBUG_FLAGS = -g -O0
# Compile and link flags
CCHAIN = $(INCLUDE_DIRS) $(FRAMEWORKS) $(RPATH)
CPPCHAIN = $(CPPFLAGS) $(CCHAIN)
# For macOS packaging  TODO: DRY paths
APP_NAME = Mod2Frag
COPY_FRAMEWORK_SDL    = ./SDL2.framework
COPY_FRAMEWORK_CORE   = /System/Library/Frameworks/CoreFoundation.framework
COPY_FRAMEWORK_APPKIT = /System/Library/Frameworks/AppKit.framework

# These rules do not correspond to a specific file
.PHONY: debug all run clean
# Build rule
debug: $(OBJ)
	$(CC) $(OBJ) -o $(OUT) $(CCHAIN) $(DEBUG_FLAGS) -g

all: $(OBJ)
	$(CC) $(OBJ) -o $(OUT) $(CCHAIN)

bundle: all
	mkdir -p "./build/$(APP_NAME).app"/Contents/{MacOS,Frameworks,Resources}
	cp -R "$(COPY_FRAMEWORK_SDL)" "./build/$(APP_NAME).app/Contents/Frameworks/"
	cp -R "$(COPY_FRAMEWORK_CORE)" "./build/$(APP_NAME).app/Contents/Frameworks/"
	cp -R "$(COPY_FRAMEWORK_APPKIT)" "./build/$(APP_NAME).app/Contents/Frameworks/"
	cp Info.plist "./build/$(APP_NAME).app/Contents/"
	cp ./$(OUT) "./build/$(APP_NAME).app/Contents/MacOS/$(OUT)"
	cp mod2frag.icns "./build/$(APP_NAME).app/Contents/Resources/"
	cp -r ./shaderfiles "./build/$(APP_NAME).app/Contents/Resources/"
	cp vertex_shader.glsl "./build/$(APP_NAME).app/Contents/Resources/"

# install_name_tool -change @executable_path/../Frameworks/SDL2.framework/Versions/A/SDL2 @executable_path/../Resources/SDL2.framework/Versions/A/SDL2 ./build/$(APP_NAME).app/Contents/MacOS/$(OUT)
# hdiutil create -volname "Mod2Frag" -srcfolder Mod2Frag.app -ov -format UDZO Mod2Frag.dmg

run: bundle
	open ./build/$(APP_NAME).app

# Clean rule
clean:
	rm -f $(OUT) $(OBJ)
	rm -rf "./build/$(APP_NAME).app"

# Compile C++ source files
%.o: %.cpp
	$(CC) $(CPPCHAIN) -c $< -o $@ -g

# Compile C source files
%.o: %.c
	$(C) $(CCHAIN) -c $< -o $@ -g

# Compile Objective-C source files
%.o: %.m
	$(C) $(CCHAIN) -c $< -o $@ -g
