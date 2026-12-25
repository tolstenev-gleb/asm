NAME = hello

SRC_ASM = $(NAME).asm
OBJ_ASM = $(NAME).o

all: $(NAME)

$(OBJ_ASM): $(SRC_ASM)
	nasm -f elf64 $^ -o $@

$(NAME): $(OBJ_ASM)
	ld $^ -o $@
