NAME = hello

SRC_C = $(NAME).c
SRC_ASM = $(NAME).asm
OBJ_ASM = $(NAME).o

all: $(NAME)

$(OBJ_ASM): $(SRC_ASM)
	nasm -f elf64 $^ -o $@

$(NAME): $(OBJ_ASM)
	ld $^ -o $@

c: $(SRC_C)
	gcc $^ -o hello

clean:
	rm -f $(NAME) $(OBJ_ASM)
