# macOS (Unix) Makefile for the opengl-tutorial.org code — VS Code / terminal
# Requires: Homebrew glew, glfw, glm  (brew install glew glfw glm)

CXX      := clang++
CXXFLAGS := -std=c++14 -Wall -O2 -DGL_SILENCE_DEPRECATION -DGLM_ENABLE_EXPERIMENTAL -I/usr/local/include -I.
LDFLAGS  := -L/usr/local/lib

# GLEW + GLFW (Homebrew) and the macOS frameworks they need
LDLIBS   := -lglew -lglfw -framework OpenGL -framework Cocoa -framework IOKit -framework CoreVideo

# Shared code used by tutorials 02+ (controls, shaders, textures, ...)
COMMON_SRC := common/controls.cpp common/shader.cpp common/texture.cpp \
              common/text2D.cpp common/objloader.cpp common/tangentspace.cpp \
              common/vboindexer.cpp common/quaternion_utils.cpp

TUTORIALS := tutorial01 tutorial02 tutorial03 tutorial04 tutorial05 tutorial06 \
             tutorial07 tutorial08 tutorial09 tutorial10 tutorial11 tutorial12 \
             tutorial13 tutorial14 tutorial15 tutorial16 tutorial17 tutorial18

.PHONY: all clean $(TUTORIALS)

all: $(TUTORIALS)

# --- tutorial 01: standalone, no common/ code -------------------------------
tutorial01: tutorial01_first_window/tutorial01

tutorial01_first_window/tutorial01: tutorial01_first_window/tutorial01.cpp
	$(CXX) $(CXXFLAGS) $< -o $@ $(LDFLAGS) $(LDLIBS)

# --- tutorials 02–17: tutorial .cpp + common/*.cpp --------------------------
tutorial02: tutorial02_red_triangle/tutorial02
tutorial02_red_triangle/tutorial02: tutorial02_red_triangle/tutorial02.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial03: tutorial03_matrices/tutorial03
tutorial03_matrices/tutorial03: tutorial03_matrices/tutorial03.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial04: tutorial04_colored_cube/tutorial04
tutorial04_colored_cube/tutorial04: tutorial04_colored_cube/tutorial04.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial05: tutorial05_textured_cube/tutorial05
tutorial05_textured_cube/tutorial05: tutorial05_textured_cube/tutorial05.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial06: tutorial06_keyboard_and_mouse/tutorial06
tutorial06_keyboard_and_mouse/tutorial06: tutorial06_keyboard_and_mouse/tutorial06.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial07: tutorial07_model_loading/tutorial07
tutorial07_model_loading/tutorial07: tutorial07_model_loading/tutorial07.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial08: tutorial08_basic_shading/tutorial08
tutorial08_basic_shading/tutorial08: tutorial08_basic_shading/tutorial08.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial09: tutorial09_vbo_indexing/tutorial09
tutorial09_vbo_indexing/tutorial09: tutorial09_vbo_indexing/tutorial09.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial10: tutorial10_transparency/tutorial10
tutorial10_transparency/tutorial10: tutorial10_transparency/tutorial10.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial11: tutorial11_2d_fonts/tutorial11
tutorial11_2d_fonts/tutorial11: tutorial11_2d_fonts/tutorial11.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial12: tutorial12_extensions/tutorial12
tutorial12_extensions/tutorial12: tutorial12_extensions/tutorial12.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial13: tutorial13_normal_mapping/tutorial13
tutorial13_normal_mapping/tutorial13: tutorial13_normal_mapping/tutorial13.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial14: tutorial14_render_to_texture/tutorial14
tutorial14_render_to_texture/tutorial14: tutorial14_render_to_texture/tutorial14.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial15: tutorial15_lightmaps/tutorial15
tutorial15_lightmaps/tutorial15: tutorial15_lightmaps/tutorial15.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial16: tutorial16_shadowmaps/tutorial16
tutorial16_shadowmaps/tutorial16: tutorial16_shadowmaps/tutorial16.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial17: tutorial17_rotations/tutorial17
tutorial17_rotations/tutorial17: tutorial17_rotations/tutorial17.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

# --- tutorial 18: two programs (billboards, particles) ----------------------
tutorial18: tutorial18_billboards_and_particles/tutorial18_billboards \
            tutorial18_billboards_and_particles/tutorial18_particles

tutorial18_billboards_and_particles/tutorial18_billboards: tutorial18_billboards_and_particles/tutorial18_billboards.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

tutorial18_billboards_and_particles/tutorial18_particles: tutorial18_billboards_and_particles/tutorial18_particles.cpp $(COMMON_SRC)
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LDLIBS)

# --- run helpers (run from the tutorial dir so shader/texture paths work) ---
run-tutorial01:
	cd tutorial01_first_window && ./tutorial01

run-tutorial02:
	cd tutorial02_red_triangle && ./tutorial02

run-tutorial03:
	cd tutorial03_matrices && ./tutorial03

run-tutorial04:
	cd tutorial04_colored_cube && ./tutorial04

run-tutorial05:
	cd tutorial05_textured_cube && ./tutorial05

run-tutorial06:
	cd tutorial06_keyboard_and_mouse && ./tutorial06

run-tutorial07:
	cd tutorial07_model_loading && ./tutorial07

run-tutorial08:
	cd tutorial08_basic_shading && ./tutorial08

run-tutorial09:
	cd tutorial09_vbo_indexing && ./tutorial09

run-tutorial10:
	cd tutorial10_transparency && ./tutorial10

run-tutorial11:
	cd tutorial11_2d_fonts && ./tutorial11

run-tutorial12:
	cd tutorial12_extensions && ./tutorial12

run-tutorial13:
	cd tutorial13_normal_mapping && ./tutorial13

run-tutorial14:
	cd tutorial14_render_to_texture && ./tutorial14

run-tutorial15:
	cd tutorial15_lightmaps && ./tutorial15

run-tutorial16:
	cd tutorial16_shadowmaps && ./tutorial16

run-tutorial17:
	cd tutorial17_rotations && ./tutorial17

clean:
	rm -f tutorial01_first_window/tutorial01 \
	      tutorial02_red_triangle/tutorial02 \
	      tutorial03_matrices/tutorial03 \
	      tutorial04_colored_cube/tutorial04 \
	      tutorial05_textured_cube/tutorial05 \
	      tutorial06_keyboard_and_mouse/tutorial06 \
	      tutorial07_model_loading/tutorial07 \
	      tutorial08_basic_shading/tutorial08 \
	      tutorial09_vbo_indexing/tutorial09 \
	      tutorial10_transparency/tutorial10 \
	      tutorial11_2d_fonts/tutorial11 \
	      tutorial12_extensions/tutorial12 \
	      tutorial13_normal_mapping/tutorial13 \
	      tutorial14_render_to_texture/tutorial14 \
	      tutorial15_lightmaps/tutorial15 \
	      tutorial16_shadowmaps/tutorial16 \
	      tutorial17_rotations/tutorial17 \
	      tutorial18_billboards_and_particles/tutorial18_billboards \
	      tutorial18_billboards_and_particles/tutorial18_particles
