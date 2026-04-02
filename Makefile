all:
	nasm -f bin src/boot.asm -o boot.bin
	nasm -f bin src/kernel.asm -o kernel.bin
	cat boot.bin kernel.bin > os-image.bin
	truncate -s 16384 os-image.bin

run:
	qemu-system-i386 -drive format=raw,file=os-image.bin

clean:
	rm -f *.bin *.o
