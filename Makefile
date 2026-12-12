# Simple Makefile for building the penguin chess engine.
# The canonical build system is CMake (see CMakeLists.txt); this Makefile is a
# lightweight alternative for compiling the engine without the test submodule.

CXX      ?= c++
CXXFLAGS ?= -std=c++20 -Wall -Wextra -pedantic -Werror
CPPFLAGS ?= -I.
LDFLAGS  ?=
LDLIBS   ?=

TARGET  := penguin
BUILD   := build

SOURCES := \
	Square.cpp \
	Move.cpp \
	Piece.cpp \
	Board.cpp \
	CastlingRights.cpp \
	Fen.cpp \
	PrincipalVariation.cpp \
	Engine.cpp \
	EngineFactory.cpp \
	Uci.cpp \
	Evaluate.cpp \
	MoveGenerator.cpp \
	Main.cpp

OBJECTS := $(SOURCES:%.cpp=$(BUILD)/%.o)
DEPS    := $(OBJECTS:.o=.d)

.PHONY: all clean run

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(LDFLAGS) -o $@ $(OBJECTS) $(LDLIBS)

$(BUILD)/%.o: %.cpp | $(BUILD)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MMD -MP -c $< -o $@

$(BUILD):
	mkdir -p $(BUILD)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -rf $(BUILD) $(TARGET)

-include $(DEPS)
