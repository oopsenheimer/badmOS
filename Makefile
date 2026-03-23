# $@ = target file
# $< = first dependency
# $^ = all dependencies

# variables
C_SOURCES = $(wildcard kernel/*c drivers/*c)
HEADERS = $(wildcard kernel/*h drivers/*h)
OBJ = ${C_SOURCES:.c=.o}

CC=gcc
GDB=gdb

C_FLAGS = -g -m32 -fno-pie -ffreestanding
LD_FLAGS = -m elf_i386

os-image.bin: boot/bootsect.bin kernel.bin
	cat $^ > os-image.bin

kernel.bin: boot/kernel_entry.o ${OBJ}
	ld ${LD_FLAGS} -o $@ -Ttext 0x1000 $^ --oformat binary

%.bin: %.asm
	nasm $< -f bin -o $@

%.o: %.asm
	nasm $< -f elf -o $@

%.o: %.c ${HEADERS}
	${CC} ${C_FLAGS} -c $< -o $@

run: os-image.bin
	qemu-system-x86_64 $< -display gtk

kernel.elf: boot/kernel_entry.o ${OBJ}
	ld ${LD_FLAGS} -o $@ -Ttext 0x1000 $^ 

debug: os-image.bin kernel.elf
	qemu-system-i386 -s -S -fda os-image.bin &
	${GDB} -ex "target remote localhost:1234" -ex "symbol-file kernel.elf"

clean:
	rm -rf *.bin *.dis *.o os-image.bin *.elf
	rm -rf kernel/*.o boot/*.bin drivers/*.o boot/*.o



# #$@ = target file
# # $< = first dependency
# # $^ = all dependencies

# # variables
# ASM = nasm
# CC = gcc
# LD = ld 

# # the final goal
# all: run

# run: os-image.bin
# 	qemu-system-x86_64 $< -display gtk

# os-image.bin: bootsect.bin kernel.bin
# 	cat $^ > $@

# bootsect.bin: bootsect.asm
# 	$(ASM) -f bin $< -o $@

# kernel.bin: kernel_entry.o kernel.o
# 	$(LD) -m elf_i386 -o $@ -Ttext 0x1000 $^ --oformat binary

# kernel_entry.o: kernel_entry.asm
# 	$(ASM) -f elf $< -o $@

# kernel.o: kernel.c
# 	$(CC) -m32 -fno-pie -ffreestanding -c $< -o $@

# clean:
# 	rm -f *.bin *.o