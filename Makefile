# Simple Makefile for building the penguin chess engine.
# The canonical build system is CMake (see CMakeLists.txt); this Makefile is a
# lightweight alternative for compiling the engine without the test submodule.

CXX      ?= c++
CXXFLAGS ?= -std=c++20 -Wall -Wextra -pedantic -Werror
CPPFLAGS ?= -Iinclude -Isrc
LDFLAGS  ?=
LDLIBS   ?=

TARGET  := penguin
BUILD   := build

SOURCES := \
	src/Square.cpp \
	src/Move.cpp \
	src/Piece.cpp \
	src/Board.cpp \
	src/CastlingRights.cpp \
	src/Fen.cpp \
	src/PrincipalVariation.cpp \
	src/Engine.cpp \
	src/EngineFactory.cpp \
	src/Uci.cpp \
	src/Evaluate.cpp \
	src/MoveGenerator.cpp \
	src/Main.cpp

OBJECTS := $(SOURCES:%.cpp=$(BUILD)/%.o)
DEPS    := $(OBJECTS:.o=.d)

.PHONY: all clean run

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(LDFLAGS) -o $@ $(OBJECTS) $(LDLIBS)

$(BUILD)/%.o: %.cpp | $(BUILD)
	mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MMD -MP -c $< -o $@

$(BUILD):
	mkdir -p $(BUILD)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf $(BUILD) $(TARGET)

-include $(DEPS)
