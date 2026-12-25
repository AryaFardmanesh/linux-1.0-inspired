AS := nasm
ASFLAGS = -f bin -I..

BOOT_SECTOR_SRC = bootsect.s
BOOT_SECTOR_BIN = bootsect.bin

all: build_sector

build_sector:
	$(AS) $(ASFLAGS) $(BOOT_SECTOR_SRC) -o $(BOOT_SECTOR_BIN)
	dd if=/dev/zero of=test.img bs=512 count=2880
	dd if=$(BOOT_SECTOR_BIN) of=test.img bs=512 count=1 conv=notrunc
	qemu-system-i386 -drive file=test.img,format=raw,if=floppy -boot a -m 16
