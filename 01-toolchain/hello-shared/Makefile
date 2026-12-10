CROSS_COMPILE ?= aarch64-linux-
CC := $(CROSS_COMPILE)gcc

CFLAGS := -Wall -Wextra -O0 -g
BUILD_DIR := Release

LIB := $(BUILD_DIR)/libmessage.so
APP := $(BUILD_DIR)/hello

.PHONY: all clean

all: $(APP) $(LIB)

$(APP): $(BUILD_DIR)/main.o $(LIB)
	$(CC) -L$(BUILD_DIR) -o $@ $< -lmessage

$(LIB): $(BUILD_DIR)/message.o
	$(CC) -shared -o $@ $^

$(BUILD_DIR)/message.o: message.c message.h
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -fPIC -c $< -o $@

$(BUILD_DIR)/main.o: main.c message.h
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR)
