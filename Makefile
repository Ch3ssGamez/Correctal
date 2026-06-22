TARGET := bin/engine

CC := gcc

CFLAGS := \
    -std=c11 \
    -O3 \
    -march=native \
    -mtune=native \
    -flto \
    -funroll-loops \
    -Wall \
    -Wextra \
    -Iinclude

LDFLAGS := \
    -flto \
    -lpthread

SRC := $(shell find src -name '*.c')
OBJ := $(patsubst src/%.c,obj/%.o,$(SRC))

all: $(TARGET)

$(TARGET): $(OBJ)
	@mkdir -p bin
	$(CC) $(OBJ) -o $@ $(LDFLAGS)

obj/%.o: src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf obj
	rm -rf bin

rebuild: clean all

.PHONY: all clean rebuild
