CC=gcc
CFLAGS=-Wall -W -pedantic -std=c99 -D_CRT_SECURE_NO_WARNINGS

# 检测操作系统
ifeq ($(OS),Windows_NT)
    TARGET=kilo.exe
    RM=del /Q
else
    TARGET=kilo
    RM=rm -f
endif

all: $(TARGET)

$(TARGET): kilo.c
	$(CC) $(CFLAGS) -o $(TARGET) kilo.c

clean:
	$(RM) $(TARGET)
