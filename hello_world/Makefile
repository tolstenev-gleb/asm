NAME = hello

SRC_C = $(NAME).c
SRC_ASM = $(NAME).asm
OBJ_ASM = $(NAME).o

EXEC_C = $(NAME)_c
EXEC_ASM = $(NAME)_asm

all: $(EXEC_ASM)

nasm: $(EXEC_ASM)

c: $(EXEC_C)

$(OBJ_ASM): $(SRC_ASM)
	nasm -f elf64 $^ -o $@

$(EXEC_ASM): $(OBJ_ASM) $(SRC_ASM)
	ld $< -o $@

$(EXEC_C): $(SRC_C)
	gcc $^ -o $@

clean:
	rm -f $(NAME) $(OBJ_ASM) $(EXEC_C) $(EXEC_ASM)

.PHONY: all c clean
