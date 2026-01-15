// Boot loader.
//
// Part of the boot block, along with bootasm.S, which calls bootmain().
// bootasm.S has put the processor into protected 32-bit mode.
// bootmain() loads an ELF kernel image from the disk starting at
// sector 1 and then jumps to the kernel entry routine.

#include "types.h"
#include "elf.h"
#include "x86.h"
#include "memlayout.h"

#define SECTSIZE  512
// ==========================================
// 【新增】简易串口打印函数
// ==========================================
void
printstr(char *s)
{
  while(*s)
    outb(0x3F8, *s++);
}
// ==========================================
void readseg(uchar*, uint, uint);

void
bootmain(void)
{
  struct elfhdr *elf;
  struct proghdr *ph, *eph;
  void (*entry)(void);
  uchar* pa;

  printstr("[BOOT] enter bootmain\n");

  elf = (struct elfhdr*)0x10000;  // scratch space 0x10000 是一个临时内存地址。

  // Read 1st page off disk
  readseg((uchar*)elf, 4096, 0);

  // Is this an ELF executable?
  // 检查文件头部的Magic Number，确认这是否是一个合法的 ELF 可执行文件
  if(elf->magic != ELF_MAGIC)
    return;  // let bootasm.S handle error

  printstr("[BOOT] elf header loaded\n");

  // Load each program segment (ignores ph flags).
  // 开始根据 ELF 头中的“程序头表” (Program Header Table) 加载内核段
  ph = (struct proghdr*)((uchar*)elf + elf->phoff);
  eph = ph + elf->phnum;
  // 循环遍历所有程序头，将代码段和数据段从磁盘搬运到内存
  for(; ph < eph; ph++){
    pa = (uchar*)ph->paddr;   // 获取该段在内存中的物理地址
    // 从磁盘读取该段的数据到内存 pa 处
    readseg(pa, ph->filesz, ph->off);
    // 如果内存占用空间 (memsz) 大于文件实际大小 (filesz)，说明存在 BSS 段（未初始化数据），需要用 0 填充剩余部分
    if(ph->memsz > ph->filesz)
      stosb(pa + ph->filesz, 0, ph->memsz - ph->filesz);
  }

  printstr("[BOOT] kernel loaded\n");

  // Call the entry point from the ELF header.
  // Does not return!
  // 获取内核入口点地址 (通常是 entry.S 中的 _start)
  entry = (void(*)(void))(elf->entry);
  // 跳转到内核！控制权正式移交给操作系统内核
  entry();
}

void
waitdisk(void)
{
  // Wait for disk ready.
  // 读取 0x1F7 端口 (状态寄存器)，循环等待直到磁盘空闲
  while((inb(0x1F7) & 0xC0) != 0x40)
    ;
}

// Read a single sector at offset into dst.
void
readsect(void *dst, uint offset)
{
  // Issue command.
  waitdisk();
  outb(0x1F2, 1);   // count = 1  设置读取扇区数量为 1
  outb(0x1F3, offset);
  outb(0x1F4, offset >> 8);
  outb(0x1F5, offset >> 16);
  outb(0x1F6, (offset >> 24) | 0xE0);   // 发送 LBA 地址的高位
  outb(0x1F7, 0x20);  // cmd 0x20 - read sectors  发送读取命令 (0x20)

  // Read data.
  waitdisk();
  // 从数据端口 0x1F0 读取数据到内存 dst
  insl(0x1F0, dst, SECTSIZE/4);
}

// Read 'count' bytes at 'offset' from kernel into physical address 'pa'.
// Might copy more than asked.
// 这是一个封装函数，负责将磁盘 offset 处的 count 字节读取到内存 pa
void
readseg(uchar* pa, uint count, uint offset)
{
  uchar* epa;

  epa = pa + count;

  // Round down to sector boundary.
  // 因为磁盘读取必须按扇区对齐，这里对起始地址做向下取整处理
  pa -= offset % SECTSIZE;

  // Translate from bytes to sectors; kernel starts at sector 1.
  // 将字节偏移量转换为扇区号。注意：内核从第 1 个扇区开始（第 0 扇区是 bootblock）
  offset = (offset / SECTSIZE) + 1;

  // If this is too slow, we could read lots of sectors at a time.
  // We'd write more to memory than asked, but it doesn't matter --
  // we load in increasing order.
  // 循环调用 readsect，一扇区一扇区地读取数据
  for(; pa < epa; pa += SECTSIZE, offset++)
    readsect(pa, offset);
}
