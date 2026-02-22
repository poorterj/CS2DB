TARGET_EXEC = Build/bin/app
SRCDIR      = Backend/src
OBJDIR      = Build/obj
BASE_INC    = Backend/include
BASE_LIB    = Backend/lib

TEST_SRCDIR = Assignments
TEST_BINDIR = Build/Assignments

# --- Automatic Path Discovery ---
SOURCES      := $(shell find $(SRCDIR) -name '*.cpp')
OBJECTS      := $(patsubst $(SRCDIR)/%.cpp, $(OBJDIR)/%.o, $(SOURCES))
INC_FLAGS    := $(shell find $(BASE_INC) -type d | sed 's/^/-I/')
LIB_FLAGS    := $(shell find $(BASE_LIB) -type d | sed 's/^/-L/')
TEST_SOURCES := $(shell find $(TEST_SRCDIR) -name '*.cpp')
TEST_TARGETS := $(patsubst $(TEST_SRCDIR)/%.cpp, $(TEST_BINDIR)/%, $(TEST_SOURCES))

# --- Compiler & Linker Settings ---
CXX      = g++
CXXFLAGS = -std=c++17 -Wall $(INC_FLAGS)
LIBS     = # -lpqxx -lpq -lm 

# 1. Rule to build Object Files from Backend
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# 2. Rule to build the Main Application
$(TARGET_EXEC): $(OBJECTS)
	@mkdir -p $(dir $@)
	$(CXX) $^ -o $@ $(LIB_FLAGS) $(LIBS)

# 3. Rule to build Assignments (like Helloworld)
# This links the assignment with your Backend objects
$(TEST_BINDIR)/%: $(TEST_SRCDIR)/%.cpp $(OBJECTS)
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $< $(OBJECTS) -o $@ $(LIB_FLAGS) $(LIBS)

.PHONY: all clean build_tests

all: $(TARGET_EXEC)

build_tests: $(TEST_TARGETS)

clean:
	rm -rf ../Build
