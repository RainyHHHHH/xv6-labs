# The xv6 kernel starts executing in this file. This file is linked with
# the kernel C code, so it can refer to kernel symbols such as main().
# The boot block (bootasm.S and bootmain.c) jumps to entry below.
        
# Multiboot header, for multiboot boot loaders like GNU Grub.
# http://www.gnu.org/software/grub/manual/multiboot/multiboot.html
#
# Using GRUB 2, you can boot xv6 from a file stored in a
# Linux file system by copying kernel or kernelmemfs to /boot
# and then adding this menu entry:
#
# menuentry "xv6" {
# 	insmod ext2
# 	set root='(hd0,msdos1)'
# 	set kernel='/boot/kernel'
# 	echo "Loading ${kernel}..."
# 	multiboot ${kernel} ${kernel}
# 	boot
# }

#include "asm.h"
#include "memlayout.h"
#include "mmu.h"
#include "param.h"

# Multiboot header.  Data to direct multiboot loader.
.p2align 2
.text
.globl multiboot_header
multiboot_header:
  #define magic 0x1badb002
  #define flags 0
  .long magic
  .long flags
  .long (-magic-flags)

# By convention, the _start symbol specifies the ELF entry point.
# Since we haven't set up virtual memory yet, our entry point is
# the physical address of 'entry'.
.globl _start
_start = V2P_WO(entry)    # 计算 entry 的物理地址。此时还未开启分页，CPU 必须从物理地址开始执行。

# Entering xv6 on boot processor, with paging off.
.globl entry
entry:
  # ===========================================
  # 【任务3 标记】: 内核执行入口
  # ===========================================
  # Turn on page size extension for 4Mbyte pages
  # 开启页大小扩展 (PSE)。允许使用4MB的大页，而不是标准的4KB页。这样初始页表可以更小（只需要一个页目录项就能映射 4MB）。
  movl    %cr4, %eax
  orl     $(CR4_PSE), %eax
  movl    %eax, %cr4
  # Set page directory
  # 加载页目录表。将entrypgdir的物理地址加载到CR3寄存器。entrypgdir 是在 main.c 中预定义好的一个简易页表
  movl    $(V2P_WO(entrypgdir)), %eax
  movl    %eax, %cr3
  # Turn on paging.
  # 开启分页！设置 CR0 寄存器的 PG (Paging) 位和 WP (Write Protect) 位。执行完这条指令后，CPU 正式进入虚拟内存。
  movl    %cr0, %eax
  orl     $(CR0_PG|CR0_WP), %eax
  movl    %eax, %cr0

  # Set up the stack pointer.
  # 设置内核栈指针。此时虚拟内存已开启，esp 指向高地址的 stack 顶部。
  movl $(stack + KSTACKSIZE), %esp

  # Jump to main(), and switch to executing at
  # high addresses. The indirect call is needed because
  # the assembler produces a PC-relative instruction
  # for a direct jump.
  # 跳转到 main() 函数。注意这里使用间接跳转，强迫 CPU 跳转到 main 的虚拟地址（高地址 KERNBASE 之上）。
  mov $main, %eax
  jmp *%eax

.comm stack, KSTACKSIZE
