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

GLSL
=====

```
todos

- [ ] scalar field visualization of return float functions

glsl useful functions

// =====                                          // initialization
vec2 st = gl_FragCoord.xy/u_resolution;
// =====

float y = pow(st.x,exp);                         // gradients
// st.x             // direction
// exp             // width, intensity
// exp < -1.     // invert
// exp = 1.     // linear gradient
// exp = .0     // no gradient

float y = step(g,st.x);                             // steps
// g             // threshold
// st.x             // direction

float y = smoothstep(a,b,st.x);                // gradients btn 2 stps
// a                // start gradient
// b                // end gradient
// st.x            // direction

float y = smoothstep(0.2,0.5,st.x) - smoothstep(0.5,0.8,st.x);
                                                // draw line

// =====                                         // coloring
vec3 color = vec3(y);
// shorthand for
// vec3 color = vec3(y,y,y); 
// =====

// =====                                        // output
gl_FragColor = vec4(color,1.0);
// =====


// ++++++++ FUNCTIONS +++++++

// "ShaderToy Tutorial - CameraSystem" 
// by Martijn Steinrucken aka BigWings/CountFrolic - 2017
// License Creative Commons Attribution-NonCommercial-ShareAlike 3.0 Unported License.

float DistLine(vec3 ro, vec3 rd, vec3 p) {
    return length(cross(p-ro, rd))/length(rd);
}

float DrawPoint(vec3 ro, vec3 rd, vec3 p) {
    float d = DistLine(ro, rd, p);
        d = smoothstep(.06, .05, d);
        return d;
}
```
