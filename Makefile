.PHONY: all clean examples

# Default target runs the examples makefile
all: examples

examples:
	$(MAKE) -C examples

clean:
	$(MAKE) -C examples clean
