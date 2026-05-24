CC=gcc

DEBUG_FLAGS=-g -Wall
RELEASE_FLAGS=-O2

MODE?=DEBUG

ifeq ($(MODE),DEBUG)
CFLAGS=$(DEBUG_FLAGS)
else
CFLAGS=$(RELEASE_FLAGS)
endif

SRC=$(wildcard src/*.c)

OBJ=$(patsubst src/%.c,build/%.o,$(filter-out src/myls.c src/mycat.c src/mycp.c,$(SRC)))

.PHONY: clean install uninstall debug release package

all: bin/myls bin/mycat bin/mycp

build/%.o: src/%.c
	mkdir -p build
	$(CC) $(CFLAGS) -Iinclude -MMD -c $< -o $@

bin/myls: src/myls.c $(OBJ)
	mkdir -p bin
	$(CC) $(CFLAGS) -Iinclude $^ -o $@

bin/mycat: src/mycat.c $(OBJ)
	mkdir -p bin
	$(CC) $(CFLAGS) -Iinclude $^ -o $@

bin/mycp: src/mycp.c $(OBJ)
	mkdir -p bin
	$(CC) $(CFLAGS) -Iinclude $^ -o $@

clean:
	rm -rf build/* bin/*

install:
	mkdir -p bin/installed
	cp bin/* bin/installed/

uninstall:
	rm -rf bin/installed

debug:
	make MODE=DEBUG

release:
	make MODE=RELEASE

package:
	tar -czf linux_tools.tar.gz *

-include build/*.d
