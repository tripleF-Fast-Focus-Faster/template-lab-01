CC = gcc
CFLAGS = -Wall -Wextra -std=c11 -Iinclude
SRC = src/main.c src/alu.c
OBJ = $(SRC:.c=.o)
TARGET = bin/alu_sim

all: $(TARGET)

$(TARGET): $(SRC)
	@mkdir -p bin
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET)

clean:
	rm -rf bin *.o src/*.o

.PHONY: all clean
