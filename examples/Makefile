# Makefile for ZenTUI Examples

ZC = zc
LDFLAGS = -lm
BUILD_DIR = build
SRC_DIR = .

# All .zc files in the examples directory
SRCS = $(wildcard $(SRC_DIR)/*.zc)
# Generate executable names in the build directory
OBJS = $(patsubst $(SRC_DIR)/%.zc,$(BUILD_DIR)/%,$(SRCS))

# Default target
all: $(BUILD_DIR) $(OBJS)

# Create build directory
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Rule to compile .zc files into executables in the build directory
$(BUILD_DIR)/%: $(SRC_DIR)/%.zc
	$(ZC) $< -o $@ $(LDFLAGS)

# Clean up built files
clean:
	rm -rf $(BUILD_DIR)
	rm -f $(patsubst $(SRC_DIR)/%.zc,$(SRC_DIR)/%,$(SRCS)) # Also clean any old executables in current dir

.PHONY: all clean
