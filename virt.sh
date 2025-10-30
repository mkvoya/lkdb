QEMU=$(realpath ~/.local/src/qemu/build/qemu-system-x86_64)
KERN_IMG=$(realpaht ~/code/f2fs-snapshot/f2fs-snapshot-kernel/arch/x86_64/boot/bzImage)
KERN_ARG="console=ttyS0 root=/dev/sda3 BOOT_IMAGE=vmlinuz-virt initrd=initramfs-virt"

sudo ${QEMU} \
  -machine q35,nvdimm=on,cxl=on \
  -cpu host \
  -smp 24 \
  -m 12G,slots=8,maxmem=128G \
  -enable-kvm \
  -device e1000,netdev=net0 \
  -netdev user,id=net0,hostfwd=tcp::5525-:22 \
  -hda ./system.qcow2 \
  -boot d \
  -s \
  -vnc :2 \
  -drive file=./test.qcow2,if=none,id=testnvme \
  -device nvme,drive=testnvme,serial=1234 \
  -nographic \
  -append ${KERN_ARG} \
  -kernel ${KERN_IMG}

# -cdrom ./alpine-virt-3.22.0-x86_64.iso
#  -serial file:serial.out \
#

#-curses \
#-kernel kcode/linux-4.14.121/arch/x86_64/boot/bzImage \
#-drive file=/dev/mapper/fedora-root,format=raw \
#-append "console=ttyS0 root=/dev/sda memmap=2G!2G"

# -machine host,nvdimm=on,cxl=on \
