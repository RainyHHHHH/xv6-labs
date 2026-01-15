
kernel:     file format elf32-i386


Disassembly of section .text:

80100000 <multiboot_header>:
80100000:	02 b0 ad 1b 00 00    	add    0x1bad(%eax),%dh
80100006:	00 00                	add    %al,(%eax)
80100008:	fe 4f 52             	decb   0x52(%edi)
8010000b:	e4                   	.byte 0xe4

8010000c <entry>:

# Entering xv6 on boot processor, with paging off.
.globl entry
entry:
  # Turn on page size extension for 4Mbyte pages
  movl    %cr4, %eax
8010000c:	0f 20 e0             	mov    %cr4,%eax
  orl     $(CR4_PSE), %eax
8010000f:	83 c8 10             	or     $0x10,%eax
  movl    %eax, %cr4
80100012:	0f 22 e0             	mov    %eax,%cr4
  # Set page directory
  movl    $(V2P_WO(entrypgdir)), %eax
80100015:	b8 00 90 10 00       	mov    $0x109000,%eax
  movl    %eax, %cr3
8010001a:	0f 22 d8             	mov    %eax,%cr3
  # Turn on paging.
  movl    %cr0, %eax
8010001d:	0f 20 c0             	mov    %cr0,%eax
  orl     $(CR0_PG|CR0_WP), %eax
80100020:	0d 00 00 01 80       	or     $0x80010000,%eax
  movl    %eax, %cr0
80100025:	0f 22 c0             	mov    %eax,%cr0

  # Set up the stack pointer.
  movl $(stack + KSTACKSIZE), %esp
80100028:	bc d0 b5 10 80       	mov    $0x8010b5d0,%esp

  # Jump to main(), and switch to executing at
  # high addresses. The indirect call is needed because
  # the assembler produces a PC-relative instruction
  # for a direct jump.
  mov $main, %eax
8010002d:	b8 30 30 10 80       	mov    $0x80103030,%eax
  jmp *%eax
80100032:	ff e0                	jmp    *%eax
80100034:	66 90                	xchg   %ax,%ax
80100036:	66 90                	xchg   %ax,%ax
80100038:	66 90                	xchg   %ax,%ax
8010003a:	66 90                	xchg   %ax,%ax
8010003c:	66 90                	xchg   %ax,%ax
8010003e:	66 90                	xchg   %ax,%ax

80100040 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
80100040:	55                   	push   %ebp
80100041:	89 e5                	mov    %esp,%ebp
80100043:	83 ec 10             	sub    $0x10,%esp
  struct buf *b;

  initlock(&bcache.lock, "bcache");
80100046:	68 a0 6f 10 80       	push   $0x80106fa0
8010004b:	68 e0 b5 10 80       	push   $0x8010b5e0
80100050:	e8 eb 41 00 00       	call   80104240 <initlock>

//PAGEBREAK!
  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
  bcache.head.next = &bcache.head;
80100055:	83 c4 10             	add    $0x10,%esp
80100058:	ba e4 f4 10 80       	mov    $0x8010f4e4,%edx
  bcache.head.prev = &bcache.head;
8010005d:	c7 05 f0 f4 10 80 e4 	movl   $0x8010f4e4,0x8010f4f0
80100064:	f4 10 80 
  bcache.head.next = &bcache.head;
80100067:	c7 05 f4 f4 10 80 e4 	movl   $0x8010f4e4,0x8010f4f4
8010006e:	f4 10 80 
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
80100071:	b8 14 b6 10 80       	mov    $0x8010b614,%eax
80100076:	eb 0a                	jmp    80100082 <binit+0x42>
80100078:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010007f:	00 
80100080:	89 c8                	mov    %ecx,%eax
    b->next = bcache.head.next;
80100082:	89 50 10             	mov    %edx,0x10(%eax)
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
80100085:	8d 88 18 02 00 00    	lea    0x218(%eax),%ecx
    b->prev = &bcache.head;
8010008b:	c7 40 0c e4 f4 10 80 	movl   $0x8010f4e4,0xc(%eax)
    b->dev = -1;
80100092:	c7 40 04 ff ff ff ff 	movl   $0xffffffff,0x4(%eax)
    bcache.head.next->prev = b;
80100099:	8b 15 f4 f4 10 80    	mov    0x8010f4f4,%edx
8010009f:	89 42 0c             	mov    %eax,0xc(%edx)
    bcache.head.next = b;
801000a2:	89 c2                	mov    %eax,%edx
801000a4:	a3 f4 f4 10 80       	mov    %eax,0x8010f4f4
  for(b = bcache.buf; b < bcache.buf+NBUF; b++){
801000a9:	3d cc f2 10 80       	cmp    $0x8010f2cc,%eax
801000ae:	75 d0                	jne    80100080 <binit+0x40>
  }
}
801000b0:	c9                   	leave
801000b1:	c3                   	ret
801000b2:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801000b9:	00 
801000ba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801000c0 <bread>:
}

// Return a B_BUSY buf with the contents of the indicated block.
struct buf*
bread(uint dev, uint blockno)
{
801000c0:	55                   	push   %ebp
801000c1:	89 e5                	mov    %esp,%ebp
801000c3:	57                   	push   %edi
801000c4:	56                   	push   %esi
801000c5:	53                   	push   %ebx
801000c6:	83 ec 18             	sub    $0x18,%esp
801000c9:	8b 75 08             	mov    0x8(%ebp),%esi
801000cc:	8b 7d 0c             	mov    0xc(%ebp),%edi
  acquire(&bcache.lock);
801000cf:	68 e0 b5 10 80       	push   $0x8010b5e0
801000d4:	e8 87 41 00 00       	call   80104260 <acquire>
801000d9:	83 c4 10             	add    $0x10,%esp
  for(b = bcache.head.next; b != &bcache.head; b = b->next){
801000dc:	8b 1d f4 f4 10 80    	mov    0x8010f4f4,%ebx
801000e2:	81 fb e4 f4 10 80    	cmp    $0x8010f4e4,%ebx
801000e8:	75 11                	jne    801000fb <bread+0x3b>
801000ea:	eb 34                	jmp    80100120 <bread+0x60>
801000ec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
801000f0:	8b 5b 10             	mov    0x10(%ebx),%ebx
801000f3:	81 fb e4 f4 10 80    	cmp    $0x8010f4e4,%ebx
801000f9:	74 25                	je     80100120 <bread+0x60>
    if(b->dev == dev && b->blockno == blockno){
801000fb:	3b 73 04             	cmp    0x4(%ebx),%esi
801000fe:	75 f0                	jne    801000f0 <bread+0x30>
80100100:	3b 7b 08             	cmp    0x8(%ebx),%edi
80100103:	75 eb                	jne    801000f0 <bread+0x30>
      if(!(b->flags & B_BUSY)){
80100105:	8b 03                	mov    (%ebx),%eax
80100107:	a8 01                	test   $0x1,%al
80100109:	74 7b                	je     80100186 <bread+0xc6>
      sleep(b, &bcache.lock);
8010010b:	83 ec 08             	sub    $0x8,%esp
8010010e:	68 e0 b5 10 80       	push   $0x8010b5e0
80100113:	53                   	push   %ebx
80100114:	e8 c7 3e 00 00       	call   80103fe0 <sleep>
      goto loop;
80100119:	83 c4 10             	add    $0x10,%esp
8010011c:	eb be                	jmp    801000dc <bread+0x1c>
8010011e:	66 90                	xchg   %ax,%ax
  for(b = bcache.head.prev; b != &bcache.head; b = b->prev){
80100120:	8b 1d f0 f4 10 80    	mov    0x8010f4f0,%ebx
80100126:	81 fb e4 f4 10 80    	cmp    $0x8010f4e4,%ebx
8010012c:	75 0d                	jne    8010013b <bread+0x7b>
8010012e:	eb 6d                	jmp    8010019d <bread+0xdd>
80100130:	8b 5b 0c             	mov    0xc(%ebx),%ebx
80100133:	81 fb e4 f4 10 80    	cmp    $0x8010f4e4,%ebx
80100139:	74 62                	je     8010019d <bread+0xdd>
    if((b->flags & B_BUSY) == 0 && (b->flags & B_DIRTY) == 0){
8010013b:	f6 03 05             	testb  $0x5,(%ebx)
8010013e:	75 f0                	jne    80100130 <bread+0x70>
      release(&bcache.lock);
80100140:	83 ec 0c             	sub    $0xc,%esp
      b->dev = dev;
80100143:	89 73 04             	mov    %esi,0x4(%ebx)
      b->blockno = blockno;
80100146:	89 7b 08             	mov    %edi,0x8(%ebx)
      b->flags = B_BUSY;
80100149:	c7 03 01 00 00 00    	movl   $0x1,(%ebx)
      release(&bcache.lock);
8010014f:	68 e0 b5 10 80       	push   $0x8010b5e0
80100154:	e8 37 43 00 00       	call   80104490 <release>
      return b;
80100159:	83 c4 10             	add    $0x10,%esp
  struct buf *b;

  b = bget(dev, blockno);
  if(!(b->flags & B_VALID)) {
8010015c:	f6 03 02             	testb  $0x2,(%ebx)
8010015f:	74 0f                	je     80100170 <bread+0xb0>
    iderw(b);
  }
  return b;
}
80100161:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100164:	89 d8                	mov    %ebx,%eax
80100166:	5b                   	pop    %ebx
80100167:	5e                   	pop    %esi
80100168:	5f                   	pop    %edi
80100169:	5d                   	pop    %ebp
8010016a:	c3                   	ret
8010016b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    iderw(b);
80100170:	83 ec 0c             	sub    $0xc,%esp
80100173:	53                   	push   %ebx
80100174:	e8 b7 20 00 00       	call   80102230 <iderw>
80100179:	83 c4 10             	add    $0x10,%esp
}
8010017c:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010017f:	89 d8                	mov    %ebx,%eax
80100181:	5b                   	pop    %ebx
80100182:	5e                   	pop    %esi
80100183:	5f                   	pop    %edi
80100184:	5d                   	pop    %ebp
80100185:	c3                   	ret
        release(&bcache.lock);
80100186:	83 ec 0c             	sub    $0xc,%esp
        b->flags |= B_BUSY;
80100189:	83 c8 01             	or     $0x1,%eax
8010018c:	89 03                	mov    %eax,(%ebx)
        release(&bcache.lock);
8010018e:	68 e0 b5 10 80       	push   $0x8010b5e0
80100193:	e8 f8 42 00 00       	call   80104490 <release>
        return b;
80100198:	83 c4 10             	add    $0x10,%esp
8010019b:	eb bf                	jmp    8010015c <bread+0x9c>
  panic("bget: no buffers");
8010019d:	83 ec 0c             	sub    $0xc,%esp
801001a0:	68 a7 6f 10 80       	push   $0x80106fa7
801001a5:	e8 b6 01 00 00       	call   80100360 <panic>
801001aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801001b0 <bwrite>:

// Write b's contents to disk.  Must be B_BUSY.
void
bwrite(struct buf *b)
{
801001b0:	55                   	push   %ebp
801001b1:	89 e5                	mov    %esp,%ebp
801001b3:	83 ec 08             	sub    $0x8,%esp
801001b6:	8b 55 08             	mov    0x8(%ebp),%edx
  if((b->flags & B_BUSY) == 0)
801001b9:	8b 02                	mov    (%edx),%eax
801001bb:	a8 01                	test   $0x1,%al
801001bd:	74 0b                	je     801001ca <bwrite+0x1a>
    panic("bwrite");
  b->flags |= B_DIRTY;
801001bf:	83 c8 04             	or     $0x4,%eax
801001c2:	89 02                	mov    %eax,(%edx)
  iderw(b);
}
801001c4:	c9                   	leave
  iderw(b);
801001c5:	e9 66 20 00 00       	jmp    80102230 <iderw>
    panic("bwrite");
801001ca:	83 ec 0c             	sub    $0xc,%esp
801001cd:	68 b8 6f 10 80       	push   $0x80106fb8
801001d2:	e8 89 01 00 00       	call   80100360 <panic>
801001d7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801001de:	00 
801001df:	90                   	nop

801001e0 <brelse>:

// Release a B_BUSY buffer.
// Move to the head of the MRU list.
void
brelse(struct buf *b)
{
801001e0:	55                   	push   %ebp
801001e1:	89 e5                	mov    %esp,%ebp
801001e3:	53                   	push   %ebx
801001e4:	83 ec 04             	sub    $0x4,%esp
801001e7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if((b->flags & B_BUSY) == 0)
801001ea:	f6 03 01             	testb  $0x1,(%ebx)
801001ed:	74 57                	je     80100246 <brelse+0x66>
    panic("brelse");

  acquire(&bcache.lock);
801001ef:	83 ec 0c             	sub    $0xc,%esp
801001f2:	68 e0 b5 10 80       	push   $0x8010b5e0
801001f7:	e8 64 40 00 00       	call   80104260 <acquire>

  b->next->prev = b->prev;
801001fc:	8b 53 10             	mov    0x10(%ebx),%edx
801001ff:	8b 43 0c             	mov    0xc(%ebx),%eax
80100202:	89 42 0c             	mov    %eax,0xc(%edx)
  b->prev->next = b->next;
80100205:	8b 53 10             	mov    0x10(%ebx),%edx
80100208:	89 50 10             	mov    %edx,0x10(%eax)
  b->next = bcache.head.next;
8010020b:	a1 f4 f4 10 80       	mov    0x8010f4f4,%eax
  b->prev = &bcache.head;
80100210:	c7 43 0c e4 f4 10 80 	movl   $0x8010f4e4,0xc(%ebx)
  b->next = bcache.head.next;
80100217:	89 43 10             	mov    %eax,0x10(%ebx)
  bcache.head.next->prev = b;
8010021a:	a1 f4 f4 10 80       	mov    0x8010f4f4,%eax
8010021f:	89 58 0c             	mov    %ebx,0xc(%eax)
  bcache.head.next = b;
80100222:	89 1d f4 f4 10 80    	mov    %ebx,0x8010f4f4

  b->flags &= ~B_BUSY;
80100228:	83 23 fe             	andl   $0xfffffffe,(%ebx)
  wakeup(b);
8010022b:	89 1c 24             	mov    %ebx,(%esp)
8010022e:	e8 6d 3e 00 00       	call   801040a0 <wakeup>

  release(&bcache.lock);
80100233:	83 c4 10             	add    $0x10,%esp
}
80100236:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  release(&bcache.lock);
80100239:	c7 45 08 e0 b5 10 80 	movl   $0x8010b5e0,0x8(%ebp)
}
80100240:	c9                   	leave
  release(&bcache.lock);
80100241:	e9 4a 42 00 00       	jmp    80104490 <release>
    panic("brelse");
80100246:	83 ec 0c             	sub    $0xc,%esp
80100249:	68 bf 6f 10 80       	push   $0x80106fbf
8010024e:	e8 0d 01 00 00       	call   80100360 <panic>
80100253:	66 90                	xchg   %ax,%ax
80100255:	66 90                	xchg   %ax,%ax
80100257:	66 90                	xchg   %ax,%ax
80100259:	66 90                	xchg   %ax,%ax
8010025b:	66 90                	xchg   %ax,%ax
8010025d:	66 90                	xchg   %ax,%ax
8010025f:	90                   	nop

80100260 <consoleread>:
  }
}

int
consoleread(struct inode *ip, char *dst, int n)
{
80100260:	55                   	push   %ebp
80100261:	89 e5                	mov    %esp,%ebp
80100263:	57                   	push   %edi
80100264:	56                   	push   %esi
80100265:	53                   	push   %ebx
80100266:	83 ec 18             	sub    $0x18,%esp
80100269:	8b 5d 10             	mov    0x10(%ebp),%ebx
8010026c:	8b 75 0c             	mov    0xc(%ebp),%esi
  uint target;
  int c;

  iunlock(ip);
8010026f:	ff 75 08             	push   0x8(%ebp)
  target = n;
80100272:	89 df                	mov    %ebx,%edi
  iunlock(ip);
80100274:	e8 e7 15 00 00       	call   80101860 <iunlock>
  acquire(&cons.lock);
80100279:	c7 04 24 20 a5 10 80 	movl   $0x8010a520,(%esp)
80100280:	e8 db 3f 00 00       	call   80104260 <acquire>
  while(n > 0){
80100285:	83 c4 10             	add    $0x10,%esp
80100288:	85 db                	test   %ebx,%ebx
8010028a:	0f 8e 94 00 00 00    	jle    80100324 <consoleread+0xc4>
    while(input.r == input.w){
80100290:	a1 80 f7 10 80       	mov    0x8010f780,%eax
80100295:	39 05 84 f7 10 80    	cmp    %eax,0x8010f784
8010029b:	74 25                	je     801002c2 <consoleread+0x62>
8010029d:	eb 59                	jmp    801002f8 <consoleread+0x98>
8010029f:	90                   	nop
      if(proc->killed){
        release(&cons.lock);
        ilock(ip);
        return -1;
      }
      sleep(&input.r, &cons.lock);
801002a0:	83 ec 08             	sub    $0x8,%esp
801002a3:	68 20 a5 10 80       	push   $0x8010a520
801002a8:	68 80 f7 10 80       	push   $0x8010f780
801002ad:	e8 2e 3d 00 00       	call   80103fe0 <sleep>
    while(input.r == input.w){
801002b2:	a1 80 f7 10 80       	mov    0x8010f780,%eax
801002b7:	83 c4 10             	add    $0x10,%esp
801002ba:	3b 05 84 f7 10 80    	cmp    0x8010f784,%eax
801002c0:	75 36                	jne    801002f8 <consoleread+0x98>
      if(proc->killed){
801002c2:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801002c8:	8b 48 24             	mov    0x24(%eax),%ecx
801002cb:	85 c9                	test   %ecx,%ecx
801002cd:	74 d1                	je     801002a0 <consoleread+0x40>
        release(&cons.lock);
801002cf:	83 ec 0c             	sub    $0xc,%esp
801002d2:	68 20 a5 10 80       	push   $0x8010a520
801002d7:	e8 b4 41 00 00       	call   80104490 <release>
        ilock(ip);
801002dc:	5a                   	pop    %edx
801002dd:	ff 75 08             	push   0x8(%ebp)
801002e0:	e8 6b 14 00 00       	call   80101750 <ilock>
        return -1;
801002e5:	83 c4 10             	add    $0x10,%esp
  }
  release(&cons.lock);
  ilock(ip);

  return target - n;
}
801002e8:	8d 65 f4             	lea    -0xc(%ebp),%esp
        return -1;
801002eb:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801002f0:	5b                   	pop    %ebx
801002f1:	5e                   	pop    %esi
801002f2:	5f                   	pop    %edi
801002f3:	5d                   	pop    %ebp
801002f4:	c3                   	ret
801002f5:	8d 76 00             	lea    0x0(%esi),%esi
    c = input.buf[input.r++ % INPUT_BUF];
801002f8:	8d 50 01             	lea    0x1(%eax),%edx
801002fb:	89 15 80 f7 10 80    	mov    %edx,0x8010f780
80100301:	89 c2                	mov    %eax,%edx
80100303:	83 e2 7f             	and    $0x7f,%edx
80100306:	0f be 8a 00 f7 10 80 	movsbl -0x7fef0900(%edx),%ecx
    if(c == C('D')){  // EOF
8010030d:	80 f9 04             	cmp    $0x4,%cl
80100310:	74 37                	je     80100349 <consoleread+0xe9>
    *dst++ = c;
80100312:	83 c6 01             	add    $0x1,%esi
    --n;
80100315:	83 eb 01             	sub    $0x1,%ebx
    *dst++ = c;
80100318:	88 4e ff             	mov    %cl,-0x1(%esi)
    if(c == '\n')
8010031b:	83 f9 0a             	cmp    $0xa,%ecx
8010031e:	0f 85 64 ff ff ff    	jne    80100288 <consoleread+0x28>
  release(&cons.lock);
80100324:	83 ec 0c             	sub    $0xc,%esp
80100327:	68 20 a5 10 80       	push   $0x8010a520
8010032c:	e8 5f 41 00 00       	call   80104490 <release>
  ilock(ip);
80100331:	58                   	pop    %eax
80100332:	ff 75 08             	push   0x8(%ebp)
80100335:	e8 16 14 00 00       	call   80101750 <ilock>
  return target - n;
8010033a:	89 f8                	mov    %edi,%eax
8010033c:	83 c4 10             	add    $0x10,%esp
}
8010033f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return target - n;
80100342:	29 d8                	sub    %ebx,%eax
}
80100344:	5b                   	pop    %ebx
80100345:	5e                   	pop    %esi
80100346:	5f                   	pop    %edi
80100347:	5d                   	pop    %ebp
80100348:	c3                   	ret
      if(n < target){
80100349:	39 fb                	cmp    %edi,%ebx
8010034b:	73 d7                	jae    80100324 <consoleread+0xc4>
        input.r--;
8010034d:	a3 80 f7 10 80       	mov    %eax,0x8010f780
80100352:	eb d0                	jmp    80100324 <consoleread+0xc4>
80100354:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010035b:	00 
8010035c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80100360 <panic>:
{
80100360:	55                   	push   %ebp
80100361:	89 e5                	mov    %esp,%ebp
80100363:	56                   	push   %esi
80100364:	53                   	push   %ebx
80100365:	83 ec 38             	sub    $0x38,%esp
}

static inline void
cli(void)
{
  asm volatile("cli");
80100368:	fa                   	cli
  cprintf("cpu with apicid %d: panic: ", cpu->apicid);
80100369:	65 a1 00 00 00 00    	mov    %gs:0x0,%eax
  getcallerpcs(&s, pcs);
8010036f:	8d 5d d0             	lea    -0x30(%ebp),%ebx
80100372:	8d 75 f8             	lea    -0x8(%ebp),%esi
  cons.locking = 0;
80100375:	c7 05 54 a5 10 80 00 	movl   $0x0,0x8010a554
8010037c:	00 00 00 
  cprintf("cpu with apicid %d: panic: ", cpu->apicid);
8010037f:	0f b6 00             	movzbl (%eax),%eax
80100382:	50                   	push   %eax
80100383:	68 c6 6f 10 80       	push   $0x80106fc6
80100388:	e8 03 03 00 00       	call   80100690 <cprintf>
  cprintf(s);
8010038d:	58                   	pop    %eax
8010038e:	ff 75 08             	push   0x8(%ebp)
80100391:	e8 fa 02 00 00       	call   80100690 <cprintf>
  cprintf("\n");
80100396:	c7 04 24 d9 71 10 80 	movl   $0x801071d9,(%esp)
8010039d:	e8 ee 02 00 00       	call   80100690 <cprintf>
  getcallerpcs(&s, pcs);
801003a2:	8d 45 08             	lea    0x8(%ebp),%eax
801003a5:	5a                   	pop    %edx
801003a6:	59                   	pop    %ecx
801003a7:	53                   	push   %ebx
801003a8:	50                   	push   %eax
801003a9:	e8 b2 3f 00 00       	call   80104360 <getcallerpcs>
  for(i=0; i<10; i++)
801003ae:	83 c4 10             	add    $0x10,%esp
801003b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    cprintf(" %p", pcs[i]);
801003b8:	83 ec 08             	sub    $0x8,%esp
801003bb:	ff 33                	push   (%ebx)
  for(i=0; i<10; i++)
801003bd:	83 c3 04             	add    $0x4,%ebx
    cprintf(" %p", pcs[i]);
801003c0:	68 e2 6f 10 80       	push   $0x80106fe2
801003c5:	e8 c6 02 00 00       	call   80100690 <cprintf>
  for(i=0; i<10; i++)
801003ca:	83 c4 10             	add    $0x10,%esp
801003cd:	39 f3                	cmp    %esi,%ebx
801003cf:	75 e7                	jne    801003b8 <panic+0x58>
  panicked = 1; // freeze other CPU
801003d1:	c7 05 58 a5 10 80 01 	movl   $0x1,0x8010a558
801003d8:	00 00 00 
  for(;;)
801003db:	eb fe                	jmp    801003db <panic+0x7b>
801003dd:	8d 76 00             	lea    0x0(%esi),%esi

801003e0 <consputc.part.0>:
consputc(int c)
801003e0:	55                   	push   %ebp
801003e1:	89 e5                	mov    %esp,%ebp
801003e3:	57                   	push   %edi
801003e4:	56                   	push   %esi
801003e5:	53                   	push   %ebx
801003e6:	83 ec 1c             	sub    $0x1c,%esp
  if(c == BACKSPACE){
801003e9:	3d 00 01 00 00       	cmp    $0x100,%eax
801003ee:	0f 84 cc 00 00 00    	je     801004c0 <consputc.part.0+0xe0>
    uartputc(c);
801003f4:	83 ec 0c             	sub    $0xc,%esp
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801003f7:	bf d4 03 00 00       	mov    $0x3d4,%edi
801003fc:	89 c3                	mov    %eax,%ebx
801003fe:	50                   	push   %eax
801003ff:	e8 2c 57 00 00       	call   80105b30 <uartputc>
80100404:	b8 0e 00 00 00       	mov    $0xe,%eax
80100409:	89 fa                	mov    %edi,%edx
8010040b:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
8010040c:	be d5 03 00 00       	mov    $0x3d5,%esi
80100411:	89 f2                	mov    %esi,%edx
80100413:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
80100414:	0f b6 c8             	movzbl %al,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80100417:	89 fa                	mov    %edi,%edx
80100419:	b8 0f 00 00 00       	mov    $0xf,%eax
8010041e:	c1 e1 08             	shl    $0x8,%ecx
80100421:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100422:	89 f2                	mov    %esi,%edx
80100424:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
80100425:	0f b6 c0             	movzbl %al,%eax
  if(c == '\n')
80100428:	83 c4 10             	add    $0x10,%esp
  pos |= inb(CRTPORT+1);
8010042b:	09 c8                	or     %ecx,%eax
  if(c == '\n')
8010042d:	83 fb 0a             	cmp    $0xa,%ebx
80100430:	75 76                	jne    801004a8 <consputc.part.0+0xc8>
    pos += 80 - pos%80;
80100432:	ba cd cc cc cc       	mov    $0xcccccccd,%edx
80100437:	f7 e2                	mul    %edx
80100439:	c1 ea 06             	shr    $0x6,%edx
8010043c:	8d 04 92             	lea    (%edx,%edx,4),%eax
8010043f:	c1 e0 04             	shl    $0x4,%eax
80100442:	8d 70 50             	lea    0x50(%eax),%esi
  if(pos < 0 || pos > 25*80)
80100445:	81 fe d0 07 00 00    	cmp    $0x7d0,%esi
8010044b:	0f 8f 2f 01 00 00    	jg     80100580 <consputc.part.0+0x1a0>
  if((pos/80) >= 24){  // Scroll up.
80100451:	81 fe 7f 07 00 00    	cmp    $0x77f,%esi
80100457:	0f 8f c3 00 00 00    	jg     80100520 <consputc.part.0+0x140>
  outb(CRTPORT+1, pos>>8);
8010045d:	89 f0                	mov    %esi,%eax
  crt[pos] = ' ' | 0x0700;
8010045f:	8d b4 36 00 80 0b 80 	lea    -0x7ff48000(%esi,%esi,1),%esi
  outb(CRTPORT+1, pos);
80100466:	88 45 e7             	mov    %al,-0x19(%ebp)
  outb(CRTPORT+1, pos>>8);
80100469:	0f b6 fc             	movzbl %ah,%edi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010046c:	bb d4 03 00 00       	mov    $0x3d4,%ebx
80100471:	b8 0e 00 00 00       	mov    $0xe,%eax
80100476:	89 da                	mov    %ebx,%edx
80100478:	ee                   	out    %al,(%dx)
80100479:	b9 d5 03 00 00       	mov    $0x3d5,%ecx
8010047e:	89 f8                	mov    %edi,%eax
80100480:	89 ca                	mov    %ecx,%edx
80100482:	ee                   	out    %al,(%dx)
80100483:	b8 0f 00 00 00       	mov    $0xf,%eax
80100488:	89 da                	mov    %ebx,%edx
8010048a:	ee                   	out    %al,(%dx)
8010048b:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
8010048f:	89 ca                	mov    %ecx,%edx
80100491:	ee                   	out    %al,(%dx)
  crt[pos] = ' ' | 0x0700;
80100492:	b8 20 07 00 00       	mov    $0x720,%eax
80100497:	66 89 06             	mov    %ax,(%esi)
}
8010049a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010049d:	5b                   	pop    %ebx
8010049e:	5e                   	pop    %esi
8010049f:	5f                   	pop    %edi
801004a0:	5d                   	pop    %ebp
801004a1:	c3                   	ret
801004a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    crt[pos++] = (c&0xff) | 0x0700;  // black on white
801004a8:	0f b6 db             	movzbl %bl,%ebx
801004ab:	8d 70 01             	lea    0x1(%eax),%esi
801004ae:	80 cf 07             	or     $0x7,%bh
801004b1:	66 89 9c 00 00 80 0b 	mov    %bx,-0x7ff48000(%eax,%eax,1)
801004b8:	80 
801004b9:	eb 8a                	jmp    80100445 <consputc.part.0+0x65>
801004bb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    uartputc('\b'); uartputc(' '); uartputc('\b');
801004c0:	83 ec 0c             	sub    $0xc,%esp
801004c3:	be d4 03 00 00       	mov    $0x3d4,%esi
801004c8:	6a 08                	push   $0x8
801004ca:	e8 61 56 00 00       	call   80105b30 <uartputc>
801004cf:	c7 04 24 20 00 00 00 	movl   $0x20,(%esp)
801004d6:	e8 55 56 00 00       	call   80105b30 <uartputc>
801004db:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
801004e2:	e8 49 56 00 00       	call   80105b30 <uartputc>
801004e7:	b8 0e 00 00 00       	mov    $0xe,%eax
801004ec:	89 f2                	mov    %esi,%edx
801004ee:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801004ef:	bb d5 03 00 00       	mov    $0x3d5,%ebx
801004f4:	89 da                	mov    %ebx,%edx
801004f6:	ec                   	in     (%dx),%al
  pos = inb(CRTPORT+1) << 8;
801004f7:	0f b6 c8             	movzbl %al,%ecx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801004fa:	89 f2                	mov    %esi,%edx
801004fc:	b8 0f 00 00 00       	mov    $0xf,%eax
80100501:	c1 e1 08             	shl    $0x8,%ecx
80100504:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80100505:	89 da                	mov    %ebx,%edx
80100507:	ec                   	in     (%dx),%al
  pos |= inb(CRTPORT+1);
80100508:	0f b6 f0             	movzbl %al,%esi
    if(pos > 0) --pos;
8010050b:	83 c4 10             	add    $0x10,%esp
8010050e:	09 ce                	or     %ecx,%esi
80100510:	74 5e                	je     80100570 <consputc.part.0+0x190>
80100512:	83 ee 01             	sub    $0x1,%esi
80100515:	e9 2b ff ff ff       	jmp    80100445 <consputc.part.0+0x65>
8010051a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    memmove(crt, crt+80, sizeof(crt[0])*23*80);
80100520:	83 ec 04             	sub    $0x4,%esp
    pos -= 80;
80100523:	8d 5e b0             	lea    -0x50(%esi),%ebx
    memset(crt+pos, 0, sizeof(crt[0])*(24*80 - pos));
80100526:	8d b4 36 60 7f 0b 80 	lea    -0x7ff480a0(%esi,%esi,1),%esi
  outb(CRTPORT+1, pos);
8010052d:	bf 07 00 00 00       	mov    $0x7,%edi
    memmove(crt, crt+80, sizeof(crt[0])*23*80);
80100532:	68 60 0e 00 00       	push   $0xe60
80100537:	68 a0 80 0b 80       	push   $0x800b80a0
8010053c:	68 00 80 0b 80       	push   $0x800b8000
80100541:	e8 2a 40 00 00       	call   80104570 <memmove>
    memset(crt+pos, 0, sizeof(crt[0])*(24*80 - pos));
80100546:	b8 80 07 00 00       	mov    $0x780,%eax
8010054b:	83 c4 0c             	add    $0xc,%esp
8010054e:	29 d8                	sub    %ebx,%eax
80100550:	01 c0                	add    %eax,%eax
80100552:	50                   	push   %eax
80100553:	6a 00                	push   $0x0
80100555:	56                   	push   %esi
80100556:	e8 85 3f 00 00       	call   801044e0 <memset>
  outb(CRTPORT+1, pos);
8010055b:	88 5d e7             	mov    %bl,-0x19(%ebp)
8010055e:	83 c4 10             	add    $0x10,%esp
80100561:	e9 06 ff ff ff       	jmp    8010046c <consputc.part.0+0x8c>
80100566:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010056d:	00 
8010056e:	66 90                	xchg   %ax,%ax
80100570:	c6 45 e7 00          	movb   $0x0,-0x19(%ebp)
80100574:	be 00 80 0b 80       	mov    $0x800b8000,%esi
80100579:	31 ff                	xor    %edi,%edi
8010057b:	e9 ec fe ff ff       	jmp    8010046c <consputc.part.0+0x8c>
    panic("pos under/overflow");
80100580:	83 ec 0c             	sub    $0xc,%esp
80100583:	68 e6 6f 10 80       	push   $0x80106fe6
80100588:	e8 d3 fd ff ff       	call   80100360 <panic>
8010058d:	8d 76 00             	lea    0x0(%esi),%esi

80100590 <consolewrite>:

int
consolewrite(struct inode *ip, char *buf, int n)
{
80100590:	55                   	push   %ebp
80100591:	89 e5                	mov    %esp,%ebp
80100593:	57                   	push   %edi
80100594:	56                   	push   %esi
80100595:	53                   	push   %ebx
80100596:	83 ec 18             	sub    $0x18,%esp
80100599:	8b 75 10             	mov    0x10(%ebp),%esi
  int i;

  iunlock(ip);
8010059c:	ff 75 08             	push   0x8(%ebp)
8010059f:	e8 bc 12 00 00       	call   80101860 <iunlock>
  acquire(&cons.lock);
801005a4:	c7 04 24 20 a5 10 80 	movl   $0x8010a520,(%esp)
801005ab:	e8 b0 3c 00 00       	call   80104260 <acquire>
  for(i = 0; i < n; i++)
801005b0:	83 c4 10             	add    $0x10,%esp
801005b3:	85 f6                	test   %esi,%esi
801005b5:	7e 25                	jle    801005dc <consolewrite+0x4c>
801005b7:	8b 5d 0c             	mov    0xc(%ebp),%ebx
801005ba:	8d 3c 33             	lea    (%ebx,%esi,1),%edi
  if(panicked){
801005bd:	8b 15 58 a5 10 80    	mov    0x8010a558,%edx
    consputc(buf[i] & 0xff);
801005c3:	0f b6 03             	movzbl (%ebx),%eax
  if(panicked){
801005c6:	85 d2                	test   %edx,%edx
801005c8:	74 06                	je     801005d0 <consolewrite+0x40>
  asm volatile("cli");
801005ca:	fa                   	cli
    for(;;)
801005cb:	eb fe                	jmp    801005cb <consolewrite+0x3b>
801005cd:	8d 76 00             	lea    0x0(%esi),%esi
801005d0:	e8 0b fe ff ff       	call   801003e0 <consputc.part.0>
  for(i = 0; i < n; i++)
801005d5:	83 c3 01             	add    $0x1,%ebx
801005d8:	39 fb                	cmp    %edi,%ebx
801005da:	75 e1                	jne    801005bd <consolewrite+0x2d>
  release(&cons.lock);
801005dc:	83 ec 0c             	sub    $0xc,%esp
801005df:	68 20 a5 10 80       	push   $0x8010a520
801005e4:	e8 a7 3e 00 00       	call   80104490 <release>
  ilock(ip);
801005e9:	58                   	pop    %eax
801005ea:	ff 75 08             	push   0x8(%ebp)
801005ed:	e8 5e 11 00 00       	call   80101750 <ilock>

  return n;
}
801005f2:	8d 65 f4             	lea    -0xc(%ebp),%esp
801005f5:	89 f0                	mov    %esi,%eax
801005f7:	5b                   	pop    %ebx
801005f8:	5e                   	pop    %esi
801005f9:	5f                   	pop    %edi
801005fa:	5d                   	pop    %ebp
801005fb:	c3                   	ret
801005fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80100600 <printint>:
{
80100600:	55                   	push   %ebp
80100601:	89 e5                	mov    %esp,%ebp
80100603:	57                   	push   %edi
80100604:	56                   	push   %esi
80100605:	53                   	push   %ebx
80100606:	89 d3                	mov    %edx,%ebx
80100608:	83 ec 2c             	sub    $0x2c,%esp
  if(sign && (sign = xx < 0))
8010060b:	85 c0                	test   %eax,%eax
8010060d:	79 05                	jns    80100614 <printint+0x14>
8010060f:	83 e1 01             	and    $0x1,%ecx
80100612:	75 64                	jne    80100678 <printint+0x78>
    x = xx;
80100614:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
8010061b:	89 c1                	mov    %eax,%ecx
  i = 0;
8010061d:	31 f6                	xor    %esi,%esi
8010061f:	90                   	nop
    buf[i++] = digits[x % base];
80100620:	89 c8                	mov    %ecx,%eax
80100622:	31 d2                	xor    %edx,%edx
80100624:	89 f7                	mov    %esi,%edi
80100626:	f7 f3                	div    %ebx
80100628:	8d 76 01             	lea    0x1(%esi),%esi
8010062b:	0f b6 92 50 74 10 80 	movzbl -0x7fef8bb0(%edx),%edx
80100632:	88 54 35 d7          	mov    %dl,-0x29(%ebp,%esi,1)
  }while((x /= base) != 0);
80100636:	89 ca                	mov    %ecx,%edx
80100638:	89 c1                	mov    %eax,%ecx
8010063a:	39 da                	cmp    %ebx,%edx
8010063c:	73 e2                	jae    80100620 <printint+0x20>
  if(sign)
8010063e:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
80100641:	85 c9                	test   %ecx,%ecx
80100643:	74 07                	je     8010064c <printint+0x4c>
    buf[i++] = '-';
80100645:	c6 44 35 d8 2d       	movb   $0x2d,-0x28(%ebp,%esi,1)
  while(--i >= 0)
8010064a:	89 f7                	mov    %esi,%edi
8010064c:	8d 5d d8             	lea    -0x28(%ebp),%ebx
8010064f:	01 df                	add    %ebx,%edi
  if(panicked){
80100651:	8b 15 58 a5 10 80    	mov    0x8010a558,%edx
    consputc(buf[i]);
80100657:	0f be 07             	movsbl (%edi),%eax
  if(panicked){
8010065a:	85 d2                	test   %edx,%edx
8010065c:	74 0a                	je     80100668 <printint+0x68>
8010065e:	fa                   	cli
    for(;;)
8010065f:	eb fe                	jmp    8010065f <printint+0x5f>
80100661:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80100668:	e8 73 fd ff ff       	call   801003e0 <consputc.part.0>
  while(--i >= 0)
8010066d:	8d 47 ff             	lea    -0x1(%edi),%eax
80100670:	39 df                	cmp    %ebx,%edi
80100672:	74 11                	je     80100685 <printint+0x85>
80100674:	89 c7                	mov    %eax,%edi
80100676:	eb d9                	jmp    80100651 <printint+0x51>
    x = -xx;
80100678:	f7 d8                	neg    %eax
  if(sign && (sign = xx < 0))
8010067a:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%ebp)
    x = -xx;
80100681:	89 c1                	mov    %eax,%ecx
80100683:	eb 98                	jmp    8010061d <printint+0x1d>
}
80100685:	83 c4 2c             	add    $0x2c,%esp
80100688:	5b                   	pop    %ebx
80100689:	5e                   	pop    %esi
8010068a:	5f                   	pop    %edi
8010068b:	5d                   	pop    %ebp
8010068c:	c3                   	ret
8010068d:	8d 76 00             	lea    0x0(%esi),%esi

80100690 <cprintf>:
{
80100690:	55                   	push   %ebp
80100691:	89 e5                	mov    %esp,%ebp
80100693:	57                   	push   %edi
80100694:	56                   	push   %esi
80100695:	53                   	push   %ebx
80100696:	83 ec 1c             	sub    $0x1c,%esp
  locking = cons.locking;
80100699:	8b 3d 54 a5 10 80    	mov    0x8010a554,%edi
  if (fmt == 0)
8010069f:	8b 75 08             	mov    0x8(%ebp),%esi
  if(locking)
801006a2:	85 ff                	test   %edi,%edi
801006a4:	0f 85 06 01 00 00    	jne    801007b0 <cprintf+0x120>
  if (fmt == 0)
801006aa:	85 f6                	test   %esi,%esi
801006ac:	0f 84 b7 01 00 00    	je     80100869 <cprintf+0x1d9>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
801006b2:	0f b6 06             	movzbl (%esi),%eax
801006b5:	85 c0                	test   %eax,%eax
801006b7:	74 5f                	je     80100718 <cprintf+0x88>
  argp = (uint*)(void*)(&fmt + 1);
801006b9:	8d 55 0c             	lea    0xc(%ebp),%edx
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
801006bc:	89 7d e4             	mov    %edi,-0x1c(%ebp)
801006bf:	31 db                	xor    %ebx,%ebx
801006c1:	89 d7                	mov    %edx,%edi
    if(c != '%'){
801006c3:	83 f8 25             	cmp    $0x25,%eax
801006c6:	75 58                	jne    80100720 <cprintf+0x90>
    c = fmt[++i] & 0xff;
801006c8:	83 c3 01             	add    $0x1,%ebx
801006cb:	0f b6 0c 1e          	movzbl (%esi,%ebx,1),%ecx
    if(c == 0)
801006cf:	85 c9                	test   %ecx,%ecx
801006d1:	74 3a                	je     8010070d <cprintf+0x7d>
    switch(c){
801006d3:	83 f9 70             	cmp    $0x70,%ecx
801006d6:	0f 84 b4 00 00 00    	je     80100790 <cprintf+0x100>
801006dc:	7f 72                	jg     80100750 <cprintf+0xc0>
801006de:	83 f9 25             	cmp    $0x25,%ecx
801006e1:	74 4d                	je     80100730 <cprintf+0xa0>
801006e3:	83 f9 64             	cmp    $0x64,%ecx
801006e6:	75 76                	jne    8010075e <cprintf+0xce>
      printint(*argp++, 10, 1);
801006e8:	8d 47 04             	lea    0x4(%edi),%eax
801006eb:	b9 01 00 00 00       	mov    $0x1,%ecx
801006f0:	ba 0a 00 00 00       	mov    $0xa,%edx
801006f5:	89 45 e0             	mov    %eax,-0x20(%ebp)
801006f8:	8b 07                	mov    (%edi),%eax
801006fa:	e8 01 ff ff ff       	call   80100600 <printint>
801006ff:	8b 7d e0             	mov    -0x20(%ebp),%edi
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
80100702:	83 c3 01             	add    $0x1,%ebx
80100705:	0f b6 04 1e          	movzbl (%esi,%ebx,1),%eax
80100709:	85 c0                	test   %eax,%eax
8010070b:	75 b6                	jne    801006c3 <cprintf+0x33>
8010070d:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  if(locking)
80100710:	85 ff                	test   %edi,%edi
80100712:	0f 85 bb 00 00 00    	jne    801007d3 <cprintf+0x143>
}
80100718:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010071b:	5b                   	pop    %ebx
8010071c:	5e                   	pop    %esi
8010071d:	5f                   	pop    %edi
8010071e:	5d                   	pop    %ebp
8010071f:	c3                   	ret
  if(panicked){
80100720:	8b 0d 58 a5 10 80    	mov    0x8010a558,%ecx
80100726:	85 c9                	test   %ecx,%ecx
80100728:	74 19                	je     80100743 <cprintf+0xb3>
8010072a:	fa                   	cli
    for(;;)
8010072b:	eb fe                	jmp    8010072b <cprintf+0x9b>
8010072d:	8d 76 00             	lea    0x0(%esi),%esi
  if(panicked){
80100730:	8b 0d 58 a5 10 80    	mov    0x8010a558,%ecx
80100736:	85 c9                	test   %ecx,%ecx
80100738:	0f 85 f2 00 00 00    	jne    80100830 <cprintf+0x1a0>
8010073e:	b8 25 00 00 00       	mov    $0x25,%eax
80100743:	e8 98 fc ff ff       	call   801003e0 <consputc.part.0>
      break;
80100748:	eb b8                	jmp    80100702 <cprintf+0x72>
8010074a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    switch(c){
80100750:	83 f9 73             	cmp    $0x73,%ecx
80100753:	0f 84 8f 00 00 00    	je     801007e8 <cprintf+0x158>
80100759:	83 f9 78             	cmp    $0x78,%ecx
8010075c:	74 32                	je     80100790 <cprintf+0x100>
  if(panicked){
8010075e:	8b 15 58 a5 10 80    	mov    0x8010a558,%edx
80100764:	85 d2                	test   %edx,%edx
80100766:	0f 85 b8 00 00 00    	jne    80100824 <cprintf+0x194>
8010076c:	b8 25 00 00 00       	mov    $0x25,%eax
80100771:	89 4d e0             	mov    %ecx,-0x20(%ebp)
80100774:	e8 67 fc ff ff       	call   801003e0 <consputc.part.0>
80100779:	a1 58 a5 10 80       	mov    0x8010a558,%eax
8010077e:	8b 4d e0             	mov    -0x20(%ebp),%ecx
80100781:	85 c0                	test   %eax,%eax
80100783:	0f 84 cd 00 00 00    	je     80100856 <cprintf+0x1c6>
80100789:	fa                   	cli
    for(;;)
8010078a:	eb fe                	jmp    8010078a <cprintf+0xfa>
8010078c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      printint(*argp++, 16, 0);
80100790:	8d 47 04             	lea    0x4(%edi),%eax
80100793:	31 c9                	xor    %ecx,%ecx
80100795:	ba 10 00 00 00       	mov    $0x10,%edx
8010079a:	89 45 e0             	mov    %eax,-0x20(%ebp)
8010079d:	8b 07                	mov    (%edi),%eax
8010079f:	e8 5c fe ff ff       	call   80100600 <printint>
801007a4:	8b 7d e0             	mov    -0x20(%ebp),%edi
      break;
801007a7:	e9 56 ff ff ff       	jmp    80100702 <cprintf+0x72>
801007ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    acquire(&cons.lock);
801007b0:	83 ec 0c             	sub    $0xc,%esp
801007b3:	68 20 a5 10 80       	push   $0x8010a520
801007b8:	e8 a3 3a 00 00       	call   80104260 <acquire>
  if (fmt == 0)
801007bd:	83 c4 10             	add    $0x10,%esp
801007c0:	85 f6                	test   %esi,%esi
801007c2:	0f 84 a1 00 00 00    	je     80100869 <cprintf+0x1d9>
  for(i = 0; (c = fmt[i] & 0xff) != 0; i++){
801007c8:	0f b6 06             	movzbl (%esi),%eax
801007cb:	85 c0                	test   %eax,%eax
801007cd:	0f 85 e6 fe ff ff    	jne    801006b9 <cprintf+0x29>
    release(&cons.lock);
801007d3:	83 ec 0c             	sub    $0xc,%esp
801007d6:	68 20 a5 10 80       	push   $0x8010a520
801007db:	e8 b0 3c 00 00       	call   80104490 <release>
801007e0:	83 c4 10             	add    $0x10,%esp
801007e3:	e9 30 ff ff ff       	jmp    80100718 <cprintf+0x88>
      if((s = (char*)*argp++) == 0)
801007e8:	8b 17                	mov    (%edi),%edx
801007ea:	8d 47 04             	lea    0x4(%edi),%eax
801007ed:	85 d2                	test   %edx,%edx
801007ef:	74 27                	je     80100818 <cprintf+0x188>
      for(; *s; s++)
801007f1:	0f b6 0a             	movzbl (%edx),%ecx
      if((s = (char*)*argp++) == 0)
801007f4:	89 d7                	mov    %edx,%edi
      for(; *s; s++)
801007f6:	84 c9                	test   %cl,%cl
801007f8:	74 68                	je     80100862 <cprintf+0x1d2>
801007fa:	89 5d e0             	mov    %ebx,-0x20(%ebp)
801007fd:	89 fb                	mov    %edi,%ebx
801007ff:	89 f7                	mov    %esi,%edi
80100801:	89 c6                	mov    %eax,%esi
80100803:	0f be c1             	movsbl %cl,%eax
  if(panicked){
80100806:	8b 15 58 a5 10 80    	mov    0x8010a558,%edx
8010080c:	85 d2                	test   %edx,%edx
8010080e:	74 28                	je     80100838 <cprintf+0x1a8>
80100810:	fa                   	cli
    for(;;)
80100811:	eb fe                	jmp    80100811 <cprintf+0x181>
80100813:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80100818:	b9 28 00 00 00       	mov    $0x28,%ecx
        s = "(null)";
8010081d:	bf f9 6f 10 80       	mov    $0x80106ff9,%edi
80100822:	eb d6                	jmp    801007fa <cprintf+0x16a>
80100824:	fa                   	cli
    for(;;)
80100825:	eb fe                	jmp    80100825 <cprintf+0x195>
80100827:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010082e:	00 
8010082f:	90                   	nop
80100830:	fa                   	cli
80100831:	eb fe                	jmp    80100831 <cprintf+0x1a1>
80100833:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80100838:	e8 a3 fb ff ff       	call   801003e0 <consputc.part.0>
      for(; *s; s++)
8010083d:	0f be 43 01          	movsbl 0x1(%ebx),%eax
80100841:	83 c3 01             	add    $0x1,%ebx
80100844:	84 c0                	test   %al,%al
80100846:	75 be                	jne    80100806 <cprintf+0x176>
      if((s = (char*)*argp++) == 0)
80100848:	89 f0                	mov    %esi,%eax
8010084a:	8b 5d e0             	mov    -0x20(%ebp),%ebx
8010084d:	89 fe                	mov    %edi,%esi
8010084f:	89 c7                	mov    %eax,%edi
80100851:	e9 ac fe ff ff       	jmp    80100702 <cprintf+0x72>
80100856:	89 c8                	mov    %ecx,%eax
80100858:	e8 83 fb ff ff       	call   801003e0 <consputc.part.0>
      break;
8010085d:	e9 a0 fe ff ff       	jmp    80100702 <cprintf+0x72>
      if((s = (char*)*argp++) == 0)
80100862:	89 c7                	mov    %eax,%edi
80100864:	e9 99 fe ff ff       	jmp    80100702 <cprintf+0x72>
    panic("null fmt");
80100869:	83 ec 0c             	sub    $0xc,%esp
8010086c:	68 00 70 10 80       	push   $0x80107000
80100871:	e8 ea fa ff ff       	call   80100360 <panic>
80100876:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010087d:	00 
8010087e:	66 90                	xchg   %ax,%ax

80100880 <consoleintr>:
{
80100880:	55                   	push   %ebp
80100881:	89 e5                	mov    %esp,%ebp
80100883:	57                   	push   %edi
  int c, doprocdump = 0;
80100884:	31 ff                	xor    %edi,%edi
{
80100886:	56                   	push   %esi
80100887:	53                   	push   %ebx
80100888:	83 ec 18             	sub    $0x18,%esp
8010088b:	8b 75 08             	mov    0x8(%ebp),%esi
  acquire(&cons.lock);
8010088e:	68 20 a5 10 80       	push   $0x8010a520
80100893:	e8 c8 39 00 00       	call   80104260 <acquire>
  while((c = getc()) >= 0){
80100898:	83 c4 10             	add    $0x10,%esp
8010089b:	ff d6                	call   *%esi
8010089d:	89 c3                	mov    %eax,%ebx
8010089f:	85 c0                	test   %eax,%eax
801008a1:	78 22                	js     801008c5 <consoleintr+0x45>
    switch(c){
801008a3:	83 fb 15             	cmp    $0x15,%ebx
801008a6:	74 47                	je     801008ef <consoleintr+0x6f>
801008a8:	7f 76                	jg     80100920 <consoleintr+0xa0>
801008aa:	83 fb 08             	cmp    $0x8,%ebx
801008ad:	74 76                	je     80100925 <consoleintr+0xa5>
801008af:	83 fb 10             	cmp    $0x10,%ebx
801008b2:	0f 85 f8 00 00 00    	jne    801009b0 <consoleintr+0x130>
  while((c = getc()) >= 0){
801008b8:	ff d6                	call   *%esi
    switch(c){
801008ba:	bf 01 00 00 00       	mov    $0x1,%edi
  while((c = getc()) >= 0){
801008bf:	89 c3                	mov    %eax,%ebx
801008c1:	85 c0                	test   %eax,%eax
801008c3:	79 de                	jns    801008a3 <consoleintr+0x23>
  release(&cons.lock);
801008c5:	83 ec 0c             	sub    $0xc,%esp
801008c8:	68 20 a5 10 80       	push   $0x8010a520
801008cd:	e8 be 3b 00 00       	call   80104490 <release>
  if(doprocdump) {
801008d2:	83 c4 10             	add    $0x10,%esp
801008d5:	85 ff                	test   %edi,%edi
801008d7:	0f 85 4b 01 00 00    	jne    80100a28 <consoleintr+0x1a8>
}
801008dd:	8d 65 f4             	lea    -0xc(%ebp),%esp
801008e0:	5b                   	pop    %ebx
801008e1:	5e                   	pop    %esi
801008e2:	5f                   	pop    %edi
801008e3:	5d                   	pop    %ebp
801008e4:	c3                   	ret
801008e5:	b8 00 01 00 00       	mov    $0x100,%eax
801008ea:	e8 f1 fa ff ff       	call   801003e0 <consputc.part.0>
      while(input.e != input.w &&
801008ef:	a1 88 f7 10 80       	mov    0x8010f788,%eax
801008f4:	3b 05 84 f7 10 80    	cmp    0x8010f784,%eax
801008fa:	74 9f                	je     8010089b <consoleintr+0x1b>
            input.buf[(input.e-1) % INPUT_BUF] != '\n'){
801008fc:	83 e8 01             	sub    $0x1,%eax
801008ff:	89 c2                	mov    %eax,%edx
80100901:	83 e2 7f             	and    $0x7f,%edx
      while(input.e != input.w &&
80100904:	80 ba 00 f7 10 80 0a 	cmpb   $0xa,-0x7fef0900(%edx)
8010090b:	74 8e                	je     8010089b <consoleintr+0x1b>
  if(panicked){
8010090d:	8b 15 58 a5 10 80    	mov    0x8010a558,%edx
        input.e--;
80100913:	a3 88 f7 10 80       	mov    %eax,0x8010f788
  if(panicked){
80100918:	85 d2                	test   %edx,%edx
8010091a:	74 c9                	je     801008e5 <consoleintr+0x65>
8010091c:	fa                   	cli
    for(;;)
8010091d:	eb fe                	jmp    8010091d <consoleintr+0x9d>
8010091f:	90                   	nop
    switch(c){
80100920:	83 fb 7f             	cmp    $0x7f,%ebx
80100923:	75 2b                	jne    80100950 <consoleintr+0xd0>
      if(input.e != input.w){
80100925:	a1 88 f7 10 80       	mov    0x8010f788,%eax
8010092a:	3b 05 84 f7 10 80    	cmp    0x8010f784,%eax
80100930:	0f 84 65 ff ff ff    	je     8010089b <consoleintr+0x1b>
        input.e--;
80100936:	83 e8 01             	sub    $0x1,%eax
80100939:	a3 88 f7 10 80       	mov    %eax,0x8010f788
  if(panicked){
8010093e:	a1 58 a5 10 80       	mov    0x8010a558,%eax
80100943:	85 c0                	test   %eax,%eax
80100945:	0f 84 ce 00 00 00    	je     80100a19 <consoleintr+0x199>
8010094b:	fa                   	cli
    for(;;)
8010094c:	eb fe                	jmp    8010094c <consoleintr+0xcc>
8010094e:	66 90                	xchg   %ax,%ax
      if(c != 0 && input.e-input.r < INPUT_BUF){
80100950:	a1 88 f7 10 80       	mov    0x8010f788,%eax
80100955:	89 c2                	mov    %eax,%edx
80100957:	2b 15 80 f7 10 80    	sub    0x8010f780,%edx
8010095d:	83 fa 7f             	cmp    $0x7f,%edx
80100960:	0f 87 35 ff ff ff    	ja     8010089b <consoleintr+0x1b>
  if(panicked){
80100966:	8b 0d 58 a5 10 80    	mov    0x8010a558,%ecx
        input.buf[input.e++ % INPUT_BUF] = c;
8010096c:	8d 50 01             	lea    0x1(%eax),%edx
8010096f:	83 e0 7f             	and    $0x7f,%eax
80100972:	89 15 88 f7 10 80    	mov    %edx,0x8010f788
80100978:	88 98 00 f7 10 80    	mov    %bl,-0x7fef0900(%eax)
  if(panicked){
8010097e:	85 c9                	test   %ecx,%ecx
80100980:	0f 85 ae 00 00 00    	jne    80100a34 <consoleintr+0x1b4>
80100986:	89 d8                	mov    %ebx,%eax
80100988:	e8 53 fa ff ff       	call   801003e0 <consputc.part.0>
        if(c == '\n' || c == C('D') || input.e == input.r+INPUT_BUF){
8010098d:	83 fb 0a             	cmp    $0xa,%ebx
80100990:	74 68                	je     801009fa <consoleintr+0x17a>
80100992:	83 fb 04             	cmp    $0x4,%ebx
80100995:	74 63                	je     801009fa <consoleintr+0x17a>
80100997:	a1 80 f7 10 80       	mov    0x8010f780,%eax
8010099c:	83 e8 80             	sub    $0xffffff80,%eax
8010099f:	39 05 88 f7 10 80    	cmp    %eax,0x8010f788
801009a5:	0f 85 f0 fe ff ff    	jne    8010089b <consoleintr+0x1b>
801009ab:	eb 52                	jmp    801009ff <consoleintr+0x17f>
801009ad:	8d 76 00             	lea    0x0(%esi),%esi
      if(c != 0 && input.e-input.r < INPUT_BUF){
801009b0:	85 db                	test   %ebx,%ebx
801009b2:	0f 84 e3 fe ff ff    	je     8010089b <consoleintr+0x1b>
801009b8:	a1 88 f7 10 80       	mov    0x8010f788,%eax
801009bd:	89 c2                	mov    %eax,%edx
801009bf:	2b 15 80 f7 10 80    	sub    0x8010f780,%edx
801009c5:	83 fa 7f             	cmp    $0x7f,%edx
801009c8:	0f 87 cd fe ff ff    	ja     8010089b <consoleintr+0x1b>
        input.buf[input.e++ % INPUT_BUF] = c;
801009ce:	8d 50 01             	lea    0x1(%eax),%edx
  if(panicked){
801009d1:	8b 0d 58 a5 10 80    	mov    0x8010a558,%ecx
        input.buf[input.e++ % INPUT_BUF] = c;
801009d7:	83 e0 7f             	and    $0x7f,%eax
        c = (c == '\r') ? '\n' : c;
801009da:	83 fb 0d             	cmp    $0xd,%ebx
801009dd:	75 93                	jne    80100972 <consoleintr+0xf2>
        input.buf[input.e++ % INPUT_BUF] = c;
801009df:	89 15 88 f7 10 80    	mov    %edx,0x8010f788
801009e5:	c6 80 00 f7 10 80 0a 	movb   $0xa,-0x7fef0900(%eax)
  if(panicked){
801009ec:	85 c9                	test   %ecx,%ecx
801009ee:	75 44                	jne    80100a34 <consoleintr+0x1b4>
801009f0:	b8 0a 00 00 00       	mov    $0xa,%eax
801009f5:	e8 e6 f9 ff ff       	call   801003e0 <consputc.part.0>
          input.w = input.e;
801009fa:	a1 88 f7 10 80       	mov    0x8010f788,%eax
          wakeup(&input.r);
801009ff:	83 ec 0c             	sub    $0xc,%esp
          input.w = input.e;
80100a02:	a3 84 f7 10 80       	mov    %eax,0x8010f784
          wakeup(&input.r);
80100a07:	68 80 f7 10 80       	push   $0x8010f780
80100a0c:	e8 8f 36 00 00       	call   801040a0 <wakeup>
80100a11:	83 c4 10             	add    $0x10,%esp
80100a14:	e9 82 fe ff ff       	jmp    8010089b <consoleintr+0x1b>
80100a19:	b8 00 01 00 00       	mov    $0x100,%eax
80100a1e:	e8 bd f9 ff ff       	call   801003e0 <consputc.part.0>
80100a23:	e9 73 fe ff ff       	jmp    8010089b <consoleintr+0x1b>
}
80100a28:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100a2b:	5b                   	pop    %ebx
80100a2c:	5e                   	pop    %esi
80100a2d:	5f                   	pop    %edi
80100a2e:	5d                   	pop    %ebp
    procdump();  // now call procdump() wo. cons.lock held
80100a2f:	e9 4c 37 00 00       	jmp    80104180 <procdump>
80100a34:	fa                   	cli
    for(;;)
80100a35:	eb fe                	jmp    80100a35 <consoleintr+0x1b5>
80100a37:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100a3e:	00 
80100a3f:	90                   	nop

80100a40 <consoleinit>:

void
consoleinit(void)
{
80100a40:	55                   	push   %ebp
80100a41:	89 e5                	mov    %esp,%ebp
80100a43:	83 ec 10             	sub    $0x10,%esp
  initlock(&cons.lock, "console");
80100a46:	68 09 70 10 80       	push   $0x80107009
80100a4b:	68 20 a5 10 80       	push   $0x8010a520
80100a50:	e8 eb 37 00 00       	call   80104240 <initlock>

  devsw[CONSOLE].write = consolewrite;
  devsw[CONSOLE].read = consoleread;
  cons.locking = 1;

  picenable(IRQ_KBD);
80100a55:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
  devsw[CONSOLE].write = consolewrite;
80100a5c:	c7 05 4c 01 11 80 90 	movl   $0x80100590,0x8011014c
80100a63:	05 10 80 
  devsw[CONSOLE].read = consoleread;
80100a66:	c7 05 48 01 11 80 60 	movl   $0x80100260,0x80110148
80100a6d:	02 10 80 
  cons.locking = 1;
80100a70:	c7 05 54 a5 10 80 01 	movl   $0x1,0x8010a554
80100a77:	00 00 00 
  picenable(IRQ_KBD);
80100a7a:	e8 a1 29 00 00       	call   80103420 <picenable>
  ioapicenable(IRQ_KBD, 0);
80100a7f:	58                   	pop    %eax
80100a80:	5a                   	pop    %edx
80100a81:	6a 00                	push   $0x0
80100a83:	6a 01                	push   $0x1
80100a85:	e8 66 19 00 00       	call   801023f0 <ioapicenable>
}
80100a8a:	83 c4 10             	add    $0x10,%esp
80100a8d:	c9                   	leave
80100a8e:	c3                   	ret
80100a8f:	90                   	nop

80100a90 <exec>:
#include "x86.h"
#include "elf.h"

int
exec(char *path, char **argv)
{
80100a90:	55                   	push   %ebp
80100a91:	89 e5                	mov    %esp,%ebp
80100a93:	57                   	push   %edi
80100a94:	56                   	push   %esi
80100a95:	53                   	push   %ebx
80100a96:	81 ec 0c 01 00 00    	sub    $0x10c,%esp
  struct elfhdr elf;
  struct inode *ip;
  struct proghdr ph;
  pde_t *pgdir, *oldpgdir;

  begin_op();
80100a9c:	e8 9f 22 00 00       	call   80102d40 <begin_op>
  if((ip = namei(path)) == 0){
80100aa1:	83 ec 0c             	sub    $0xc,%esp
80100aa4:	ff 75 08             	push   0x8(%ebp)
80100aa7:	e8 24 15 00 00       	call   80101fd0 <namei>
80100aac:	83 c4 10             	add    $0x10,%esp
80100aaf:	85 c0                	test   %eax,%eax
80100ab1:	0f 84 3b 03 00 00    	je     80100df2 <exec+0x362>
    end_op();
    return -1;
  }
  ilock(ip);
80100ab7:	83 ec 0c             	sub    $0xc,%esp
80100aba:	89 c7                	mov    %eax,%edi
80100abc:	50                   	push   %eax
80100abd:	e8 8e 0c 00 00       	call   80101750 <ilock>
  pgdir = 0;

  // Check ELF header
  if(readi(ip, (char*)&elf, 0, sizeof(elf)) < sizeof(elf))
80100ac2:	8d 85 24 ff ff ff    	lea    -0xdc(%ebp),%eax
80100ac8:	6a 34                	push   $0x34
80100aca:	6a 00                	push   $0x0
80100acc:	50                   	push   %eax
80100acd:	57                   	push   %edi
80100ace:	e8 8d 0f 00 00       	call   80101a60 <readi>
80100ad3:	83 c4 20             	add    $0x20,%esp
80100ad6:	83 f8 33             	cmp    $0x33,%eax
80100ad9:	0f 86 04 01 00 00    	jbe    80100be3 <exec+0x153>
    goto bad;
  if(elf.magic != ELF_MAGIC)
80100adf:	81 bd 24 ff ff ff 7f 	cmpl   $0x464c457f,-0xdc(%ebp)
80100ae6:	45 4c 46 
80100ae9:	0f 85 f4 00 00 00    	jne    80100be3 <exec+0x153>
    goto bad;

  if((pgdir = setupkvm()) == 0)
80100aef:	e8 ac 5d 00 00       	call   801068a0 <setupkvm>
80100af4:	89 85 f4 fe ff ff    	mov    %eax,-0x10c(%ebp)
80100afa:	85 c0                	test   %eax,%eax
80100afc:	0f 84 e1 00 00 00    	je     80100be3 <exec+0x153>
    goto bad;

  // Load program into memory.
  sz = 0;
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80100b02:	66 83 bd 50 ff ff ff 	cmpw   $0x0,-0xb0(%ebp)
80100b09:	00 
80100b0a:	8b b5 40 ff ff ff    	mov    -0xc0(%ebp),%esi
80100b10:	0f 84 ac 02 00 00    	je     80100dc2 <exec+0x332>
  sz = 0;
80100b16:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
80100b1d:	00 00 00 
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80100b20:	31 db                	xor    %ebx,%ebx
80100b22:	e9 8f 00 00 00       	jmp    80100bb6 <exec+0x126>
80100b27:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100b2e:	00 
80100b2f:	90                   	nop
    if(readi(ip, (char*)&ph, off, sizeof(ph)) != sizeof(ph))
      goto bad;
    if(ph.type != ELF_PROG_LOAD)
80100b30:	83 bd 04 ff ff ff 01 	cmpl   $0x1,-0xfc(%ebp)
80100b37:	75 6c                	jne    80100ba5 <exec+0x115>
      continue;
    if(ph.memsz < ph.filesz)
80100b39:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
80100b3f:	3b 85 14 ff ff ff    	cmp    -0xec(%ebp),%eax
80100b45:	0f 82 87 00 00 00    	jb     80100bd2 <exec+0x142>
      goto bad;
    if(ph.vaddr + ph.memsz < ph.vaddr)
80100b4b:	03 85 0c ff ff ff    	add    -0xf4(%ebp),%eax
80100b51:	72 7f                	jb     80100bd2 <exec+0x142>
      goto bad;
    if((sz = allocuvm(pgdir, sz, ph.vaddr + ph.memsz)) == 0)
80100b53:	83 ec 04             	sub    $0x4,%esp
80100b56:	50                   	push   %eax
80100b57:	ff b5 f0 fe ff ff    	push   -0x110(%ebp)
80100b5d:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100b63:	e8 c8 5f 00 00       	call   80106b30 <allocuvm>
80100b68:	83 c4 10             	add    $0x10,%esp
80100b6b:	89 85 f0 fe ff ff    	mov    %eax,-0x110(%ebp)
80100b71:	85 c0                	test   %eax,%eax
80100b73:	74 5d                	je     80100bd2 <exec+0x142>
      goto bad;
    if(ph.vaddr % PGSIZE != 0)
80100b75:	8b 85 0c ff ff ff    	mov    -0xf4(%ebp),%eax
80100b7b:	a9 ff 0f 00 00       	test   $0xfff,%eax
80100b80:	75 50                	jne    80100bd2 <exec+0x142>
      goto bad;
    if(loaduvm(pgdir, (char*)ph.vaddr, ip, ph.off, ph.filesz) < 0)
80100b82:	83 ec 0c             	sub    $0xc,%esp
80100b85:	ff b5 14 ff ff ff    	push   -0xec(%ebp)
80100b8b:	ff b5 08 ff ff ff    	push   -0xf8(%ebp)
80100b91:	57                   	push   %edi
80100b92:	50                   	push   %eax
80100b93:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100b99:	e8 c2 5e 00 00       	call   80106a60 <loaduvm>
80100b9e:	83 c4 20             	add    $0x20,%esp
80100ba1:	85 c0                	test   %eax,%eax
80100ba3:	78 2d                	js     80100bd2 <exec+0x142>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80100ba5:	0f b7 85 50 ff ff ff 	movzwl -0xb0(%ebp),%eax
80100bac:	83 c3 01             	add    $0x1,%ebx
80100baf:	83 c6 20             	add    $0x20,%esi
80100bb2:	39 d8                	cmp    %ebx,%eax
80100bb4:	7e 52                	jle    80100c08 <exec+0x178>
    if(readi(ip, (char*)&ph, off, sizeof(ph)) != sizeof(ph))
80100bb6:	8d 85 04 ff ff ff    	lea    -0xfc(%ebp),%eax
80100bbc:	6a 20                	push   $0x20
80100bbe:	56                   	push   %esi
80100bbf:	50                   	push   %eax
80100bc0:	57                   	push   %edi
80100bc1:	e8 9a 0e 00 00       	call   80101a60 <readi>
80100bc6:	83 c4 10             	add    $0x10,%esp
80100bc9:	83 f8 20             	cmp    $0x20,%eax
80100bcc:	0f 84 5e ff ff ff    	je     80100b30 <exec+0xa0>
  freevm(oldpgdir);
  return 0;

 bad:
  if(pgdir)
    freevm(pgdir);
80100bd2:	83 ec 0c             	sub    $0xc,%esp
80100bd5:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100bdb:	e8 a0 60 00 00       	call   80106c80 <freevm>
  if(ip){
80100be0:	83 c4 10             	add    $0x10,%esp
    iunlockput(ip);
80100be3:	83 ec 0c             	sub    $0xc,%esp
80100be6:	57                   	push   %edi
80100be7:	e8 24 0e 00 00       	call   80101a10 <iunlockput>
    end_op();
80100bec:	e8 bf 21 00 00       	call   80102db0 <end_op>
80100bf1:	83 c4 10             	add    $0x10,%esp
    return -1;
80100bf4:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  }
  return -1;
}
80100bf9:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100bfc:	5b                   	pop    %ebx
80100bfd:	5e                   	pop    %esi
80100bfe:	5f                   	pop    %edi
80100bff:	5d                   	pop    %ebp
80100c00:	c3                   	ret
80100c01:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  sz = PGROUNDUP(sz);
80100c08:	8b b5 f0 fe ff ff    	mov    -0x110(%ebp),%esi
80100c0e:	81 c6 ff 0f 00 00    	add    $0xfff,%esi
80100c14:	81 e6 00 f0 ff ff    	and    $0xfffff000,%esi
  if((sz = allocuvm(pgdir, sz, sz + 2*PGSIZE)) == 0)
80100c1a:	8d 9e 00 20 00 00    	lea    0x2000(%esi),%ebx
  iunlockput(ip);
80100c20:	83 ec 0c             	sub    $0xc,%esp
80100c23:	57                   	push   %edi
80100c24:	e8 e7 0d 00 00       	call   80101a10 <iunlockput>
  end_op();
80100c29:	e8 82 21 00 00       	call   80102db0 <end_op>
  if((sz = allocuvm(pgdir, sz, sz + 2*PGSIZE)) == 0)
80100c2e:	83 c4 0c             	add    $0xc,%esp
80100c31:	53                   	push   %ebx
80100c32:	56                   	push   %esi
80100c33:	8b b5 f4 fe ff ff    	mov    -0x10c(%ebp),%esi
80100c39:	56                   	push   %esi
80100c3a:	e8 f1 5e 00 00       	call   80106b30 <allocuvm>
80100c3f:	83 c4 10             	add    $0x10,%esp
80100c42:	89 c7                	mov    %eax,%edi
80100c44:	85 c0                	test   %eax,%eax
80100c46:	0f 84 86 00 00 00    	je     80100cd2 <exec+0x242>
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
80100c4c:	83 ec 08             	sub    $0x8,%esp
80100c4f:	8d 80 00 e0 ff ff    	lea    -0x2000(%eax),%eax
  sp = sz;
80100c55:	89 fb                	mov    %edi,%ebx
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
80100c57:	50                   	push   %eax
80100c58:	56                   	push   %esi
  for(argc = 0; argv[argc]; argc++) {
80100c59:	31 f6                	xor    %esi,%esi
  clearpteu(pgdir, (char*)(sz - 2*PGSIZE));
80100c5b:	e8 a0 60 00 00       	call   80106d00 <clearpteu>
  for(argc = 0; argv[argc]; argc++) {
80100c60:	8b 45 0c             	mov    0xc(%ebp),%eax
80100c63:	83 c4 10             	add    $0x10,%esp
80100c66:	8b 10                	mov    (%eax),%edx
80100c68:	85 d2                	test   %edx,%edx
80100c6a:	0f 84 5e 01 00 00    	je     80100dce <exec+0x33e>
80100c70:	89 bd f0 fe ff ff    	mov    %edi,-0x110(%ebp)
80100c76:	8b 7d 0c             	mov    0xc(%ebp),%edi
80100c79:	eb 23                	jmp    80100c9e <exec+0x20e>
80100c7b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80100c80:	8d 46 01             	lea    0x1(%esi),%eax
    ustack[3+argc] = sp;
80100c83:	89 9c b5 64 ff ff ff 	mov    %ebx,-0x9c(%ebp,%esi,4)
80100c8a:	8d 8d 58 ff ff ff    	lea    -0xa8(%ebp),%ecx
  for(argc = 0; argv[argc]; argc++) {
80100c90:	8b 14 87             	mov    (%edi,%eax,4),%edx
80100c93:	85 d2                	test   %edx,%edx
80100c95:	74 51                	je     80100ce8 <exec+0x258>
    if(argc >= MAXARG)
80100c97:	83 f8 20             	cmp    $0x20,%eax
80100c9a:	74 36                	je     80100cd2 <exec+0x242>
80100c9c:	89 c6                	mov    %eax,%esi
    sp = (sp - (strlen(argv[argc]) + 1)) & ~3;
80100c9e:	83 ec 0c             	sub    $0xc,%esp
80100ca1:	52                   	push   %edx
80100ca2:	e8 29 3a 00 00       	call   801046d0 <strlen>
80100ca7:	29 c3                	sub    %eax,%ebx
    if(copyout(pgdir, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
80100ca9:	58                   	pop    %eax
80100caa:	ff 34 b7             	push   (%edi,%esi,4)
    sp = (sp - (strlen(argv[argc]) + 1)) & ~3;
80100cad:	83 eb 01             	sub    $0x1,%ebx
80100cb0:	83 e3 fc             	and    $0xfffffffc,%ebx
    if(copyout(pgdir, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
80100cb3:	e8 18 3a 00 00       	call   801046d0 <strlen>
80100cb8:	83 c0 01             	add    $0x1,%eax
80100cbb:	50                   	push   %eax
80100cbc:	ff 34 b7             	push   (%edi,%esi,4)
80100cbf:	53                   	push   %ebx
80100cc0:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100cc6:	e8 f5 61 00 00       	call   80106ec0 <copyout>
80100ccb:	83 c4 20             	add    $0x20,%esp
80100cce:	85 c0                	test   %eax,%eax
80100cd0:	79 ae                	jns    80100c80 <exec+0x1f0>
    freevm(pgdir);
80100cd2:	83 ec 0c             	sub    $0xc,%esp
80100cd5:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100cdb:	e8 a0 5f 00 00       	call   80106c80 <freevm>
80100ce0:	83 c4 10             	add    $0x10,%esp
80100ce3:	e9 0c ff ff ff       	jmp    80100bf4 <exec+0x164>
  ustack[2] = sp - (argc+1)*4;  // argv pointer
80100ce8:	8d 14 b5 08 00 00 00 	lea    0x8(,%esi,4),%edx
  ustack[3+argc] = 0;
80100cef:	8b bd f0 fe ff ff    	mov    -0x110(%ebp),%edi
80100cf5:	89 85 f0 fe ff ff    	mov    %eax,-0x110(%ebp)
80100cfb:	8d 46 04             	lea    0x4(%esi),%eax
  sp -= (3+argc+1) * 4;
80100cfe:	8d 72 0c             	lea    0xc(%edx),%esi
  ustack[3+argc] = 0;
80100d01:	c7 84 85 58 ff ff ff 	movl   $0x0,-0xa8(%ebp,%eax,4)
80100d08:	00 00 00 00 
  ustack[1] = argc;
80100d0c:	8b 85 f0 fe ff ff    	mov    -0x110(%ebp),%eax
  ustack[0] = 0xffffffff;  // fake return PC
80100d12:	c7 85 58 ff ff ff ff 	movl   $0xffffffff,-0xa8(%ebp)
80100d19:	ff ff ff 
  ustack[1] = argc;
80100d1c:	89 85 5c ff ff ff    	mov    %eax,-0xa4(%ebp)
  ustack[2] = sp - (argc+1)*4;  // argv pointer
80100d22:	89 d8                	mov    %ebx,%eax
  sp -= (3+argc+1) * 4;
80100d24:	29 f3                	sub    %esi,%ebx
  ustack[2] = sp - (argc+1)*4;  // argv pointer
80100d26:	29 d0                	sub    %edx,%eax
80100d28:	89 85 60 ff ff ff    	mov    %eax,-0xa0(%ebp)
  if(copyout(pgdir, sp, ustack, (3+argc+1)*4) < 0)
80100d2e:	56                   	push   %esi
80100d2f:	51                   	push   %ecx
80100d30:	53                   	push   %ebx
80100d31:	ff b5 f4 fe ff ff    	push   -0x10c(%ebp)
80100d37:	e8 84 61 00 00       	call   80106ec0 <copyout>
80100d3c:	83 c4 10             	add    $0x10,%esp
80100d3f:	85 c0                	test   %eax,%eax
80100d41:	78 8f                	js     80100cd2 <exec+0x242>
  for(last=s=path; *s; s++)
80100d43:	8b 45 08             	mov    0x8(%ebp),%eax
80100d46:	8b 55 08             	mov    0x8(%ebp),%edx
80100d49:	0f b6 00             	movzbl (%eax),%eax
80100d4c:	84 c0                	test   %al,%al
80100d4e:	74 17                	je     80100d67 <exec+0x2d7>
80100d50:	89 d1                	mov    %edx,%ecx
80100d52:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      last = s+1;
80100d58:	83 c1 01             	add    $0x1,%ecx
80100d5b:	3c 2f                	cmp    $0x2f,%al
  for(last=s=path; *s; s++)
80100d5d:	0f b6 01             	movzbl (%ecx),%eax
      last = s+1;
80100d60:	0f 44 d1             	cmove  %ecx,%edx
  for(last=s=path; *s; s++)
80100d63:	84 c0                	test   %al,%al
80100d65:	75 f1                	jne    80100d58 <exec+0x2c8>
  safestrcpy(proc->name, last, sizeof(proc->name));
80100d67:	83 ec 04             	sub    $0x4,%esp
80100d6a:	6a 10                	push   $0x10
80100d6c:	52                   	push   %edx
80100d6d:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80100d73:	83 c0 6c             	add    $0x6c,%eax
80100d76:	50                   	push   %eax
80100d77:	e8 14 39 00 00       	call   80104690 <safestrcpy>
  oldpgdir = proc->pgdir;
80100d7c:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
  proc->pgdir = pgdir;
80100d82:	8b 8d f4 fe ff ff    	mov    -0x10c(%ebp),%ecx
  oldpgdir = proc->pgdir;
80100d88:	8b 70 04             	mov    0x4(%eax),%esi
  proc->sz = sz;
80100d8b:	89 38                	mov    %edi,(%eax)
  proc->pgdir = pgdir;
80100d8d:	89 48 04             	mov    %ecx,0x4(%eax)
  proc->tf->eip = elf.entry;  // main
80100d90:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80100d96:	8b 8d 3c ff ff ff    	mov    -0xc4(%ebp),%ecx
80100d9c:	8b 50 18             	mov    0x18(%eax),%edx
80100d9f:	89 4a 38             	mov    %ecx,0x38(%edx)
  proc->tf->esp = sp;
80100da2:	8b 50 18             	mov    0x18(%eax),%edx
80100da5:	89 5a 44             	mov    %ebx,0x44(%edx)
  switchuvm(proc);
80100da8:	89 04 24             	mov    %eax,(%esp)
80100dab:	e8 90 5b 00 00       	call   80106940 <switchuvm>
  freevm(oldpgdir);
80100db0:	89 34 24             	mov    %esi,(%esp)
80100db3:	e8 c8 5e 00 00       	call   80106c80 <freevm>
  return 0;
80100db8:	83 c4 10             	add    $0x10,%esp
80100dbb:	31 c0                	xor    %eax,%eax
80100dbd:	e9 37 fe ff ff       	jmp    80100bf9 <exec+0x169>
  for(i=0, off=elf.phoff; i<elf.phnum; i++, off+=sizeof(ph)){
80100dc2:	bb 00 20 00 00       	mov    $0x2000,%ebx
80100dc7:	31 f6                	xor    %esi,%esi
80100dc9:	e9 52 fe ff ff       	jmp    80100c20 <exec+0x190>
  for(argc = 0; argv[argc]; argc++) {
80100dce:	be 10 00 00 00       	mov    $0x10,%esi
80100dd3:	ba 04 00 00 00       	mov    $0x4,%edx
80100dd8:	b8 03 00 00 00       	mov    $0x3,%eax
80100ddd:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
80100de4:	00 00 00 
80100de7:	8d 8d 58 ff ff ff    	lea    -0xa8(%ebp),%ecx
80100ded:	e9 0f ff ff ff       	jmp    80100d01 <exec+0x271>
    end_op();
80100df2:	e8 b9 1f 00 00       	call   80102db0 <end_op>
    return -1;
80100df7:	e9 f8 fd ff ff       	jmp    80100bf4 <exec+0x164>
80100dfc:	66 90                	xchg   %ax,%ax
80100dfe:	66 90                	xchg   %ax,%ax

80100e00 <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
80100e00:	55                   	push   %ebp
80100e01:	89 e5                	mov    %esp,%ebp
80100e03:	83 ec 10             	sub    $0x10,%esp
  initlock(&ftable.lock, "ftable");
80100e06:	68 11 70 10 80       	push   $0x80107011
80100e0b:	68 a0 f7 10 80       	push   $0x8010f7a0
80100e10:	e8 2b 34 00 00       	call   80104240 <initlock>
}
80100e15:	83 c4 10             	add    $0x10,%esp
80100e18:	c9                   	leave
80100e19:	c3                   	ret
80100e1a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80100e20 <filealloc>:

// Allocate a file structure.
struct file*
filealloc(void)
{
80100e20:	55                   	push   %ebp
80100e21:	89 e5                	mov    %esp,%ebp
80100e23:	53                   	push   %ebx
  struct file *f;

  acquire(&ftable.lock);
  for(f = ftable.file; f < ftable.file + NFILE; f++){
80100e24:	bb d4 f7 10 80       	mov    $0x8010f7d4,%ebx
{
80100e29:	83 ec 10             	sub    $0x10,%esp
  acquire(&ftable.lock);
80100e2c:	68 a0 f7 10 80       	push   $0x8010f7a0
80100e31:	e8 2a 34 00 00       	call   80104260 <acquire>
80100e36:	83 c4 10             	add    $0x10,%esp
80100e39:	eb 10                	jmp    80100e4b <filealloc+0x2b>
80100e3b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(f = ftable.file; f < ftable.file + NFILE; f++){
80100e40:	83 c3 18             	add    $0x18,%ebx
80100e43:	81 fb 34 01 11 80    	cmp    $0x80110134,%ebx
80100e49:	74 25                	je     80100e70 <filealloc+0x50>
    if(f->ref == 0){
80100e4b:	8b 43 04             	mov    0x4(%ebx),%eax
80100e4e:	85 c0                	test   %eax,%eax
80100e50:	75 ee                	jne    80100e40 <filealloc+0x20>
      f->ref = 1;
      release(&ftable.lock);
80100e52:	83 ec 0c             	sub    $0xc,%esp
      f->ref = 1;
80100e55:	c7 43 04 01 00 00 00 	movl   $0x1,0x4(%ebx)
      release(&ftable.lock);
80100e5c:	68 a0 f7 10 80       	push   $0x8010f7a0
80100e61:	e8 2a 36 00 00       	call   80104490 <release>
      return f;
    }
  }
  release(&ftable.lock);
  return 0;
}
80100e66:	89 d8                	mov    %ebx,%eax
      return f;
80100e68:	83 c4 10             	add    $0x10,%esp
}
80100e6b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80100e6e:	c9                   	leave
80100e6f:	c3                   	ret
  release(&ftable.lock);
80100e70:	83 ec 0c             	sub    $0xc,%esp
  return 0;
80100e73:	31 db                	xor    %ebx,%ebx
  release(&ftable.lock);
80100e75:	68 a0 f7 10 80       	push   $0x8010f7a0
80100e7a:	e8 11 36 00 00       	call   80104490 <release>
}
80100e7f:	89 d8                	mov    %ebx,%eax
  return 0;
80100e81:	83 c4 10             	add    $0x10,%esp
}
80100e84:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80100e87:	c9                   	leave
80100e88:	c3                   	ret
80100e89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80100e90 <filedup>:

// Increment ref count for file f.
struct file*
filedup(struct file *f)
{
80100e90:	55                   	push   %ebp
80100e91:	89 e5                	mov    %esp,%ebp
80100e93:	53                   	push   %ebx
80100e94:	83 ec 10             	sub    $0x10,%esp
80100e97:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&ftable.lock);
80100e9a:	68 a0 f7 10 80       	push   $0x8010f7a0
80100e9f:	e8 bc 33 00 00       	call   80104260 <acquire>
  if(f->ref < 1)
80100ea4:	8b 43 04             	mov    0x4(%ebx),%eax
80100ea7:	83 c4 10             	add    $0x10,%esp
80100eaa:	85 c0                	test   %eax,%eax
80100eac:	7e 1a                	jle    80100ec8 <filedup+0x38>
    panic("filedup");
  f->ref++;
80100eae:	83 c0 01             	add    $0x1,%eax
  release(&ftable.lock);
80100eb1:	83 ec 0c             	sub    $0xc,%esp
  f->ref++;
80100eb4:	89 43 04             	mov    %eax,0x4(%ebx)
  release(&ftable.lock);
80100eb7:	68 a0 f7 10 80       	push   $0x8010f7a0
80100ebc:	e8 cf 35 00 00       	call   80104490 <release>
  return f;
}
80100ec1:	89 d8                	mov    %ebx,%eax
80100ec3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80100ec6:	c9                   	leave
80100ec7:	c3                   	ret
    panic("filedup");
80100ec8:	83 ec 0c             	sub    $0xc,%esp
80100ecb:	68 18 70 10 80       	push   $0x80107018
80100ed0:	e8 8b f4 ff ff       	call   80100360 <panic>
80100ed5:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100edc:	00 
80100edd:	8d 76 00             	lea    0x0(%esi),%esi

80100ee0 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
80100ee0:	55                   	push   %ebp
80100ee1:	89 e5                	mov    %esp,%ebp
80100ee3:	57                   	push   %edi
80100ee4:	56                   	push   %esi
80100ee5:	53                   	push   %ebx
80100ee6:	83 ec 28             	sub    $0x28,%esp
80100ee9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct file ff;

  acquire(&ftable.lock);
80100eec:	68 a0 f7 10 80       	push   $0x8010f7a0
80100ef1:	e8 6a 33 00 00       	call   80104260 <acquire>
  if(f->ref < 1)
80100ef6:	8b 53 04             	mov    0x4(%ebx),%edx
80100ef9:	83 c4 10             	add    $0x10,%esp
80100efc:	85 d2                	test   %edx,%edx
80100efe:	0f 8e a5 00 00 00    	jle    80100fa9 <fileclose+0xc9>
    panic("fileclose");
  if(--f->ref > 0){
80100f04:	83 ea 01             	sub    $0x1,%edx
80100f07:	89 53 04             	mov    %edx,0x4(%ebx)
80100f0a:	75 44                	jne    80100f50 <fileclose+0x70>
    release(&ftable.lock);
    return;
  }
  ff = *f;
80100f0c:	0f b6 43 09          	movzbl 0x9(%ebx),%eax
  f->ref = 0;
  f->type = FD_NONE;
  release(&ftable.lock);
80100f10:	83 ec 0c             	sub    $0xc,%esp
  ff = *f;
80100f13:	8b 3b                	mov    (%ebx),%edi
  f->type = FD_NONE;
80100f15:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
  ff = *f;
80100f1b:	8b 73 0c             	mov    0xc(%ebx),%esi
80100f1e:	88 45 e7             	mov    %al,-0x19(%ebp)
80100f21:	8b 43 10             	mov    0x10(%ebx),%eax
80100f24:	89 45 e0             	mov    %eax,-0x20(%ebp)
  release(&ftable.lock);
80100f27:	68 a0 f7 10 80       	push   $0x8010f7a0
80100f2c:	e8 5f 35 00 00       	call   80104490 <release>

  if(ff.type == FD_PIPE)
80100f31:	83 c4 10             	add    $0x10,%esp
80100f34:	83 ff 01             	cmp    $0x1,%edi
80100f37:	74 57                	je     80100f90 <fileclose+0xb0>
    pipeclose(ff.pipe, ff.writable);
  else if(ff.type == FD_INODE){
80100f39:	83 ff 02             	cmp    $0x2,%edi
80100f3c:	74 2a                	je     80100f68 <fileclose+0x88>
    begin_op();
    iput(ff.ip);
    end_op();
  }
}
80100f3e:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100f41:	5b                   	pop    %ebx
80100f42:	5e                   	pop    %esi
80100f43:	5f                   	pop    %edi
80100f44:	5d                   	pop    %ebp
80100f45:	c3                   	ret
80100f46:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100f4d:	00 
80100f4e:	66 90                	xchg   %ax,%ax
    release(&ftable.lock);
80100f50:	c7 45 08 a0 f7 10 80 	movl   $0x8010f7a0,0x8(%ebp)
}
80100f57:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100f5a:	5b                   	pop    %ebx
80100f5b:	5e                   	pop    %esi
80100f5c:	5f                   	pop    %edi
80100f5d:	5d                   	pop    %ebp
    release(&ftable.lock);
80100f5e:	e9 2d 35 00 00       	jmp    80104490 <release>
80100f63:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    begin_op();
80100f68:	e8 d3 1d 00 00       	call   80102d40 <begin_op>
    iput(ff.ip);
80100f6d:	83 ec 0c             	sub    $0xc,%esp
80100f70:	ff 75 e0             	push   -0x20(%ebp)
80100f73:	e8 48 09 00 00       	call   801018c0 <iput>
    end_op();
80100f78:	83 c4 10             	add    $0x10,%esp
}
80100f7b:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100f7e:	5b                   	pop    %ebx
80100f7f:	5e                   	pop    %esi
80100f80:	5f                   	pop    %edi
80100f81:	5d                   	pop    %ebp
    end_op();
80100f82:	e9 29 1e 00 00       	jmp    80102db0 <end_op>
80100f87:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100f8e:	00 
80100f8f:	90                   	nop
    pipeclose(ff.pipe, ff.writable);
80100f90:	0f be 5d e7          	movsbl -0x19(%ebp),%ebx
80100f94:	83 ec 08             	sub    $0x8,%esp
80100f97:	53                   	push   %ebx
80100f98:	56                   	push   %esi
80100f99:	e8 42 26 00 00       	call   801035e0 <pipeclose>
80100f9e:	83 c4 10             	add    $0x10,%esp
}
80100fa1:	8d 65 f4             	lea    -0xc(%ebp),%esp
80100fa4:	5b                   	pop    %ebx
80100fa5:	5e                   	pop    %esi
80100fa6:	5f                   	pop    %edi
80100fa7:	5d                   	pop    %ebp
80100fa8:	c3                   	ret
    panic("fileclose");
80100fa9:	83 ec 0c             	sub    $0xc,%esp
80100fac:	68 20 70 10 80       	push   $0x80107020
80100fb1:	e8 aa f3 ff ff       	call   80100360 <panic>
80100fb6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80100fbd:	00 
80100fbe:	66 90                	xchg   %ax,%ax

80100fc0 <filestat>:

// Get metadata about file f.
int
filestat(struct file *f, struct stat *st)
{
80100fc0:	55                   	push   %ebp
80100fc1:	89 e5                	mov    %esp,%ebp
80100fc3:	53                   	push   %ebx
80100fc4:	83 ec 04             	sub    $0x4,%esp
80100fc7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(f->type == FD_INODE){
80100fca:	83 3b 02             	cmpl   $0x2,(%ebx)
80100fcd:	75 31                	jne    80101000 <filestat+0x40>
    ilock(f->ip);
80100fcf:	83 ec 0c             	sub    $0xc,%esp
80100fd2:	ff 73 10             	push   0x10(%ebx)
80100fd5:	e8 76 07 00 00       	call   80101750 <ilock>
    stati(f->ip, st);
80100fda:	58                   	pop    %eax
80100fdb:	5a                   	pop    %edx
80100fdc:	ff 75 0c             	push   0xc(%ebp)
80100fdf:	ff 73 10             	push   0x10(%ebx)
80100fe2:	e8 49 0a 00 00       	call   80101a30 <stati>
    iunlock(f->ip);
80100fe7:	59                   	pop    %ecx
80100fe8:	ff 73 10             	push   0x10(%ebx)
80100feb:	e8 70 08 00 00       	call   80101860 <iunlock>
    return 0;
  }
  return -1;
}
80100ff0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return 0;
80100ff3:	83 c4 10             	add    $0x10,%esp
80100ff6:	31 c0                	xor    %eax,%eax
}
80100ff8:	c9                   	leave
80100ff9:	c3                   	ret
80100ffa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80101000:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  return -1;
80101003:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80101008:	c9                   	leave
80101009:	c3                   	ret
8010100a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80101010 <fileread>:

// Read from file f.
int
fileread(struct file *f, char *addr, int n)
{
80101010:	55                   	push   %ebp
80101011:	89 e5                	mov    %esp,%ebp
80101013:	57                   	push   %edi
80101014:	56                   	push   %esi
80101015:	53                   	push   %ebx
80101016:	83 ec 0c             	sub    $0xc,%esp
80101019:	8b 5d 08             	mov    0x8(%ebp),%ebx
8010101c:	8b 75 0c             	mov    0xc(%ebp),%esi
8010101f:	8b 7d 10             	mov    0x10(%ebp),%edi
  int r;

  if(f->readable == 0)
80101022:	80 7b 08 00          	cmpb   $0x0,0x8(%ebx)
80101026:	74 60                	je     80101088 <fileread+0x78>
    return -1;
  if(f->type == FD_PIPE)
80101028:	8b 03                	mov    (%ebx),%eax
8010102a:	83 f8 01             	cmp    $0x1,%eax
8010102d:	74 41                	je     80101070 <fileread+0x60>
    return piperead(f->pipe, addr, n);
  if(f->type == FD_INODE){
8010102f:	83 f8 02             	cmp    $0x2,%eax
80101032:	75 5b                	jne    8010108f <fileread+0x7f>
    ilock(f->ip);
80101034:	83 ec 0c             	sub    $0xc,%esp
80101037:	ff 73 10             	push   0x10(%ebx)
8010103a:	e8 11 07 00 00       	call   80101750 <ilock>
    if((r = readi(f->ip, addr, f->off, n)) > 0)
8010103f:	57                   	push   %edi
80101040:	ff 73 14             	push   0x14(%ebx)
80101043:	56                   	push   %esi
80101044:	ff 73 10             	push   0x10(%ebx)
80101047:	e8 14 0a 00 00       	call   80101a60 <readi>
8010104c:	83 c4 20             	add    $0x20,%esp
8010104f:	89 c6                	mov    %eax,%esi
80101051:	85 c0                	test   %eax,%eax
80101053:	7e 03                	jle    80101058 <fileread+0x48>
      f->off += r;
80101055:	01 43 14             	add    %eax,0x14(%ebx)
    iunlock(f->ip);
80101058:	83 ec 0c             	sub    $0xc,%esp
8010105b:	ff 73 10             	push   0x10(%ebx)
8010105e:	e8 fd 07 00 00       	call   80101860 <iunlock>
    return r;
80101063:	83 c4 10             	add    $0x10,%esp
  }
  panic("fileread");
}
80101066:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101069:	89 f0                	mov    %esi,%eax
8010106b:	5b                   	pop    %ebx
8010106c:	5e                   	pop    %esi
8010106d:	5f                   	pop    %edi
8010106e:	5d                   	pop    %ebp
8010106f:	c3                   	ret
    return piperead(f->pipe, addr, n);
80101070:	8b 43 0c             	mov    0xc(%ebx),%eax
80101073:	89 45 08             	mov    %eax,0x8(%ebp)
}
80101076:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101079:	5b                   	pop    %ebx
8010107a:	5e                   	pop    %esi
8010107b:	5f                   	pop    %edi
8010107c:	5d                   	pop    %ebp
    return piperead(f->pipe, addr, n);
8010107d:	e9 1e 27 00 00       	jmp    801037a0 <piperead>
80101082:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
80101088:	be ff ff ff ff       	mov    $0xffffffff,%esi
8010108d:	eb d7                	jmp    80101066 <fileread+0x56>
  panic("fileread");
8010108f:	83 ec 0c             	sub    $0xc,%esp
80101092:	68 2a 70 10 80       	push   $0x8010702a
80101097:	e8 c4 f2 ff ff       	call   80100360 <panic>
8010109c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

801010a0 <filewrite>:

//PAGEBREAK!
// Write to file f.
int
filewrite(struct file *f, char *addr, int n)
{
801010a0:	55                   	push   %ebp
801010a1:	89 e5                	mov    %esp,%ebp
801010a3:	57                   	push   %edi
801010a4:	56                   	push   %esi
801010a5:	53                   	push   %ebx
801010a6:	83 ec 1c             	sub    $0x1c,%esp
801010a9:	8b 45 0c             	mov    0xc(%ebp),%eax
801010ac:	8b 5d 08             	mov    0x8(%ebp),%ebx
801010af:	89 45 dc             	mov    %eax,-0x24(%ebp)
801010b2:	8b 45 10             	mov    0x10(%ebp),%eax
  int r;

  if(f->writable == 0)
801010b5:	80 7b 09 00          	cmpb   $0x0,0x9(%ebx)
{
801010b9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  if(f->writable == 0)
801010bc:	0f 84 bb 00 00 00    	je     8010117d <filewrite+0xdd>
    return -1;
  if(f->type == FD_PIPE)
801010c2:	8b 03                	mov    (%ebx),%eax
801010c4:	83 f8 01             	cmp    $0x1,%eax
801010c7:	0f 84 bf 00 00 00    	je     8010118c <filewrite+0xec>
    return pipewrite(f->pipe, addr, n);
  if(f->type == FD_INODE){
801010cd:	83 f8 02             	cmp    $0x2,%eax
801010d0:	0f 85 c8 00 00 00    	jne    8010119e <filewrite+0xfe>
    // and 2 blocks of slop for non-aligned writes.
    // this really belongs lower down, since writei()
    // might be writing a device like the console.
    int max = ((LOGSIZE-1-1-2) / 2) * 512;
    int i = 0;
    while(i < n){
801010d6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
    int i = 0;
801010d9:	31 f6                	xor    %esi,%esi
    while(i < n){
801010db:	85 c0                	test   %eax,%eax
801010dd:	7f 30                	jg     8010110f <filewrite+0x6f>
801010df:	e9 94 00 00 00       	jmp    80101178 <filewrite+0xd8>
801010e4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        n1 = max;

      begin_op();
      ilock(f->ip);
      if ((r = writei(f->ip, addr + i, f->off, n1)) > 0)
        f->off += r;
801010e8:	01 43 14             	add    %eax,0x14(%ebx)
      iunlock(f->ip);
801010eb:	83 ec 0c             	sub    $0xc,%esp
        f->off += r;
801010ee:	89 45 e0             	mov    %eax,-0x20(%ebp)
      iunlock(f->ip);
801010f1:	ff 73 10             	push   0x10(%ebx)
801010f4:	e8 67 07 00 00       	call   80101860 <iunlock>
      end_op();
801010f9:	e8 b2 1c 00 00       	call   80102db0 <end_op>

      if(r < 0)
        break;
      if(r != n1)
801010fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
80101101:	83 c4 10             	add    $0x10,%esp
80101104:	39 c7                	cmp    %eax,%edi
80101106:	75 5c                	jne    80101164 <filewrite+0xc4>
        panic("short filewrite");
      i += r;
80101108:	01 fe                	add    %edi,%esi
    while(i < n){
8010110a:	39 75 e4             	cmp    %esi,-0x1c(%ebp)
8010110d:	7e 69                	jle    80101178 <filewrite+0xd8>
      int n1 = n - i;
8010110f:	8b 7d e4             	mov    -0x1c(%ebp),%edi
      if(n1 > max)
80101112:	b8 00 1a 00 00       	mov    $0x1a00,%eax
      int n1 = n - i;
80101117:	29 f7                	sub    %esi,%edi
      if(n1 > max)
80101119:	39 c7                	cmp    %eax,%edi
8010111b:	0f 4f f8             	cmovg  %eax,%edi
      begin_op();
8010111e:	e8 1d 1c 00 00       	call   80102d40 <begin_op>
      ilock(f->ip);
80101123:	83 ec 0c             	sub    $0xc,%esp
80101126:	ff 73 10             	push   0x10(%ebx)
80101129:	e8 22 06 00 00       	call   80101750 <ilock>
      if ((r = writei(f->ip, addr + i, f->off, n1)) > 0)
8010112e:	57                   	push   %edi
8010112f:	ff 73 14             	push   0x14(%ebx)
80101132:	8b 45 dc             	mov    -0x24(%ebp),%eax
80101135:	01 f0                	add    %esi,%eax
80101137:	50                   	push   %eax
80101138:	ff 73 10             	push   0x10(%ebx)
8010113b:	e8 20 0a 00 00       	call   80101b60 <writei>
80101140:	83 c4 20             	add    $0x20,%esp
80101143:	85 c0                	test   %eax,%eax
80101145:	7f a1                	jg     801010e8 <filewrite+0x48>
80101147:	89 45 e0             	mov    %eax,-0x20(%ebp)
      iunlock(f->ip);
8010114a:	83 ec 0c             	sub    $0xc,%esp
8010114d:	ff 73 10             	push   0x10(%ebx)
80101150:	e8 0b 07 00 00       	call   80101860 <iunlock>
      end_op();
80101155:	e8 56 1c 00 00       	call   80102db0 <end_op>
      if(r < 0)
8010115a:	8b 45 e0             	mov    -0x20(%ebp),%eax
8010115d:	83 c4 10             	add    $0x10,%esp
80101160:	85 c0                	test   %eax,%eax
80101162:	75 14                	jne    80101178 <filewrite+0xd8>
        panic("short filewrite");
80101164:	83 ec 0c             	sub    $0xc,%esp
80101167:	68 33 70 10 80       	push   $0x80107033
8010116c:	e8 ef f1 ff ff       	call   80100360 <panic>
80101171:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    }
    return i == n ? n : -1;
80101178:	39 75 e4             	cmp    %esi,-0x1c(%ebp)
8010117b:	74 05                	je     80101182 <filewrite+0xe2>
8010117d:	be ff ff ff ff       	mov    $0xffffffff,%esi
  }
  panic("filewrite");
}
80101182:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101185:	89 f0                	mov    %esi,%eax
80101187:	5b                   	pop    %ebx
80101188:	5e                   	pop    %esi
80101189:	5f                   	pop    %edi
8010118a:	5d                   	pop    %ebp
8010118b:	c3                   	ret
    return pipewrite(f->pipe, addr, n);
8010118c:	8b 43 0c             	mov    0xc(%ebx),%eax
8010118f:	89 45 08             	mov    %eax,0x8(%ebp)
}
80101192:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101195:	5b                   	pop    %ebx
80101196:	5e                   	pop    %esi
80101197:	5f                   	pop    %edi
80101198:	5d                   	pop    %ebp
    return pipewrite(f->pipe, addr, n);
80101199:	e9 e2 24 00 00       	jmp    80103680 <pipewrite>
  panic("filewrite");
8010119e:	83 ec 0c             	sub    $0xc,%esp
801011a1:	68 39 70 10 80       	push   $0x80107039
801011a6:	e8 b5 f1 ff ff       	call   80100360 <panic>
801011ab:	66 90                	xchg   %ax,%ax
801011ad:	66 90                	xchg   %ax,%ax
801011af:	90                   	nop

801011b0 <balloc>:
// Blocks.

// Allocate a zeroed disk block.
static uint
balloc(uint dev)
{
801011b0:	55                   	push   %ebp
801011b1:	89 e5                	mov    %esp,%ebp
801011b3:	57                   	push   %edi
801011b4:	56                   	push   %esi
801011b5:	53                   	push   %ebx
801011b6:	83 ec 1c             	sub    $0x1c,%esp
  int b, bi, m;
  struct buf *bp;

  bp = 0;
  for(b = 0; b < sb.size; b += BPB){
801011b9:	8b 0d a0 01 11 80    	mov    0x801101a0,%ecx
{
801011bf:	89 45 dc             	mov    %eax,-0x24(%ebp)
  for(b = 0; b < sb.size; b += BPB){
801011c2:	85 c9                	test   %ecx,%ecx
801011c4:	0f 84 8c 00 00 00    	je     80101256 <balloc+0xa6>
801011ca:	31 ff                	xor    %edi,%edi
    bp = bread(dev, BBLOCK(b, sb));
801011cc:	89 f8                	mov    %edi,%eax
801011ce:	83 ec 08             	sub    $0x8,%esp
801011d1:	89 fe                	mov    %edi,%esi
801011d3:	c1 f8 0c             	sar    $0xc,%eax
801011d6:	03 05 b8 01 11 80    	add    0x801101b8,%eax
801011dc:	50                   	push   %eax
801011dd:	ff 75 dc             	push   -0x24(%ebp)
801011e0:	e8 db ee ff ff       	call   801000c0 <bread>
801011e5:	83 c4 10             	add    $0x10,%esp
801011e8:	89 7d d8             	mov    %edi,-0x28(%ebp)
801011eb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
    for(bi = 0; bi < BPB && b + bi < sb.size; bi++){
801011ee:	a1 a0 01 11 80       	mov    0x801101a0,%eax
801011f3:	89 45 e0             	mov    %eax,-0x20(%ebp)
801011f6:	31 c0                	xor    %eax,%eax
801011f8:	eb 32                	jmp    8010122c <balloc+0x7c>
801011fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      m = 1 << (bi % 8);
80101200:	89 c1                	mov    %eax,%ecx
80101202:	bb 01 00 00 00       	mov    $0x1,%ebx
      if((bp->data[bi/8] & m) == 0){  // Is block free?
80101207:	8b 7d e4             	mov    -0x1c(%ebp),%edi
      m = 1 << (bi % 8);
8010120a:	83 e1 07             	and    $0x7,%ecx
8010120d:	d3 e3                	shl    %cl,%ebx
      if((bp->data[bi/8] & m) == 0){  // Is block free?
8010120f:	89 c1                	mov    %eax,%ecx
80101211:	c1 f9 03             	sar    $0x3,%ecx
80101214:	0f b6 7c 0f 18       	movzbl 0x18(%edi,%ecx,1),%edi
80101219:	89 fa                	mov    %edi,%edx
8010121b:	85 df                	test   %ebx,%edi
8010121d:	74 49                	je     80101268 <balloc+0xb8>
    for(bi = 0; bi < BPB && b + bi < sb.size; bi++){
8010121f:	83 c0 01             	add    $0x1,%eax
80101222:	83 c6 01             	add    $0x1,%esi
80101225:	3d 00 10 00 00       	cmp    $0x1000,%eax
8010122a:	74 07                	je     80101233 <balloc+0x83>
8010122c:	8b 55 e0             	mov    -0x20(%ebp),%edx
8010122f:	39 d6                	cmp    %edx,%esi
80101231:	72 cd                	jb     80101200 <balloc+0x50>
        brelse(bp);
        bzero(dev, b + bi);
        return b + bi;
      }
    }
    brelse(bp);
80101233:	8b 7d d8             	mov    -0x28(%ebp),%edi
80101236:	83 ec 0c             	sub    $0xc,%esp
80101239:	ff 75 e4             	push   -0x1c(%ebp)
  for(b = 0; b < sb.size; b += BPB){
8010123c:	81 c7 00 10 00 00    	add    $0x1000,%edi
    brelse(bp);
80101242:	e8 99 ef ff ff       	call   801001e0 <brelse>
  for(b = 0; b < sb.size; b += BPB){
80101247:	83 c4 10             	add    $0x10,%esp
8010124a:	3b 3d a0 01 11 80    	cmp    0x801101a0,%edi
80101250:	0f 82 76 ff ff ff    	jb     801011cc <balloc+0x1c>
  }
  panic("balloc: out of blocks");
80101256:	83 ec 0c             	sub    $0xc,%esp
80101259:	68 43 70 10 80       	push   $0x80107043
8010125e:	e8 fd f0 ff ff       	call   80100360 <panic>
80101263:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        bp->data[bi/8] |= m;  // Mark block in use.
80101268:	8b 7d e4             	mov    -0x1c(%ebp),%edi
        log_write(bp);
8010126b:	83 ec 0c             	sub    $0xc,%esp
        bp->data[bi/8] |= m;  // Mark block in use.
8010126e:	09 da                	or     %ebx,%edx
80101270:	88 54 0f 18          	mov    %dl,0x18(%edi,%ecx,1)
        log_write(bp);
80101274:	57                   	push   %edi
80101275:	e8 a6 1c 00 00       	call   80102f20 <log_write>
        brelse(bp);
8010127a:	89 3c 24             	mov    %edi,(%esp)
8010127d:	e8 5e ef ff ff       	call   801001e0 <brelse>
  bp = bread(dev, bno);
80101282:	58                   	pop    %eax
80101283:	5a                   	pop    %edx
80101284:	56                   	push   %esi
80101285:	ff 75 dc             	push   -0x24(%ebp)
80101288:	e8 33 ee ff ff       	call   801000c0 <bread>
  memset(bp->data, 0, BSIZE);
8010128d:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, bno);
80101290:	89 c3                	mov    %eax,%ebx
  memset(bp->data, 0, BSIZE);
80101292:	8d 40 18             	lea    0x18(%eax),%eax
80101295:	68 00 02 00 00       	push   $0x200
8010129a:	6a 00                	push   $0x0
8010129c:	50                   	push   %eax
8010129d:	e8 3e 32 00 00       	call   801044e0 <memset>
  log_write(bp);
801012a2:	89 1c 24             	mov    %ebx,(%esp)
801012a5:	e8 76 1c 00 00       	call   80102f20 <log_write>
  brelse(bp);
801012aa:	89 1c 24             	mov    %ebx,(%esp)
801012ad:	e8 2e ef ff ff       	call   801001e0 <brelse>
}
801012b2:	8d 65 f4             	lea    -0xc(%ebp),%esp
801012b5:	89 f0                	mov    %esi,%eax
801012b7:	5b                   	pop    %ebx
801012b8:	5e                   	pop    %esi
801012b9:	5f                   	pop    %edi
801012ba:	5d                   	pop    %ebp
801012bb:	c3                   	ret
801012bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

801012c0 <iget>:
// Find the inode with number inum on device dev
// and return the in-memory copy. Does not lock
// the inode and does not read it from disk.
static struct inode*
iget(uint dev, uint inum)
{
801012c0:	55                   	push   %ebp
801012c1:	89 e5                	mov    %esp,%ebp
801012c3:	57                   	push   %edi
  struct inode *ip, *empty;

  acquire(&icache.lock);

  // Is the inode already cached?
  empty = 0;
801012c4:	31 ff                	xor    %edi,%edi
{
801012c6:	56                   	push   %esi
801012c7:	89 c6                	mov    %eax,%esi
801012c9:	53                   	push   %ebx
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801012ca:	bb f4 01 11 80       	mov    $0x801101f4,%ebx
{
801012cf:	83 ec 28             	sub    $0x28,%esp
801012d2:	89 55 e4             	mov    %edx,-0x1c(%ebp)
  acquire(&icache.lock);
801012d5:	68 c0 01 11 80       	push   $0x801101c0
801012da:	e8 81 2f 00 00       	call   80104260 <acquire>
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801012df:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  acquire(&icache.lock);
801012e2:	83 c4 10             	add    $0x10,%esp
801012e5:	eb 18                	jmp    801012ff <iget+0x3f>
801012e7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801012ee:	00 
801012ef:	90                   	nop
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
801012f0:	39 33                	cmp    %esi,(%ebx)
801012f2:	74 64                	je     80101358 <iget+0x98>
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
801012f4:	83 c3 50             	add    $0x50,%ebx
801012f7:	81 fb 94 11 11 80    	cmp    $0x80111194,%ebx
801012fd:	74 21                	je     80101320 <iget+0x60>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
801012ff:	8b 43 08             	mov    0x8(%ebx),%eax
80101302:	85 c0                	test   %eax,%eax
80101304:	7f ea                	jg     801012f0 <iget+0x30>
      ip->ref++;
      release(&icache.lock);
      return ip;
    }
    if(empty == 0 && ip->ref == 0)    // Remember empty slot.
80101306:	85 ff                	test   %edi,%edi
80101308:	75 ea                	jne    801012f4 <iget+0x34>
8010130a:	85 c0                	test   %eax,%eax
8010130c:	75 71                	jne    8010137f <iget+0xbf>
      empty = ip;
8010130e:	89 df                	mov    %ebx,%edi
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
80101310:	83 c3 50             	add    $0x50,%ebx
80101313:	81 fb 94 11 11 80    	cmp    $0x80111194,%ebx
80101319:	75 e4                	jne    801012ff <iget+0x3f>
8010131b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  }

  // Recycle an inode cache entry.
  if(empty == 0)
80101320:	85 ff                	test   %edi,%edi
80101322:	74 76                	je     8010139a <iget+0xda>
  ip = empty;
  ip->dev = dev;
  ip->inum = inum;
  ip->ref = 1;
  ip->flags = 0;
  release(&icache.lock);
80101324:	83 ec 0c             	sub    $0xc,%esp
  ip->dev = dev;
80101327:	89 37                	mov    %esi,(%edi)
  ip->inum = inum;
80101329:	89 57 04             	mov    %edx,0x4(%edi)
  ip->ref = 1;
8010132c:	c7 47 08 01 00 00 00 	movl   $0x1,0x8(%edi)
  ip->flags = 0;
80101333:	c7 47 0c 00 00 00 00 	movl   $0x0,0xc(%edi)
  release(&icache.lock);
8010133a:	68 c0 01 11 80       	push   $0x801101c0
8010133f:	e8 4c 31 00 00       	call   80104490 <release>

  return ip;
80101344:	83 c4 10             	add    $0x10,%esp
}
80101347:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010134a:	89 f8                	mov    %edi,%eax
8010134c:	5b                   	pop    %ebx
8010134d:	5e                   	pop    %esi
8010134e:	5f                   	pop    %edi
8010134f:	5d                   	pop    %ebp
80101350:	c3                   	ret
80101351:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
80101358:	39 53 04             	cmp    %edx,0x4(%ebx)
8010135b:	75 97                	jne    801012f4 <iget+0x34>
      ip->ref++;
8010135d:	83 c0 01             	add    $0x1,%eax
      release(&icache.lock);
80101360:	83 ec 0c             	sub    $0xc,%esp
      return ip;
80101363:	89 df                	mov    %ebx,%edi
      ip->ref++;
80101365:	89 43 08             	mov    %eax,0x8(%ebx)
      release(&icache.lock);
80101368:	68 c0 01 11 80       	push   $0x801101c0
8010136d:	e8 1e 31 00 00       	call   80104490 <release>
      return ip;
80101372:	83 c4 10             	add    $0x10,%esp
}
80101375:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101378:	89 f8                	mov    %edi,%eax
8010137a:	5b                   	pop    %ebx
8010137b:	5e                   	pop    %esi
8010137c:	5f                   	pop    %edi
8010137d:	5d                   	pop    %ebp
8010137e:	c3                   	ret
  for(ip = &icache.inode[0]; ip < &icache.inode[NINODE]; ip++){
8010137f:	83 c3 50             	add    $0x50,%ebx
80101382:	81 fb 94 11 11 80    	cmp    $0x80111194,%ebx
80101388:	74 10                	je     8010139a <iget+0xda>
    if(ip->ref > 0 && ip->dev == dev && ip->inum == inum){
8010138a:	8b 43 08             	mov    0x8(%ebx),%eax
8010138d:	85 c0                	test   %eax,%eax
8010138f:	0f 8f 5b ff ff ff    	jg     801012f0 <iget+0x30>
80101395:	e9 70 ff ff ff       	jmp    8010130a <iget+0x4a>
    panic("iget: no inodes");
8010139a:	83 ec 0c             	sub    $0xc,%esp
8010139d:	68 59 70 10 80       	push   $0x80107059
801013a2:	e8 b9 ef ff ff       	call   80100360 <panic>
801013a7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801013ae:	00 
801013af:	90                   	nop

801013b0 <bmap>:

// Return the disk block address of the nth block in inode ip.
// If there is no such block, bmap allocates one.
static uint
bmap(struct inode *ip, uint bn)
{
801013b0:	55                   	push   %ebp
801013b1:	89 e5                	mov    %esp,%ebp
801013b3:	57                   	push   %edi
801013b4:	56                   	push   %esi
801013b5:	89 c6                	mov    %eax,%esi
801013b7:	53                   	push   %ebx
801013b8:	83 ec 1c             	sub    $0x1c,%esp
  uint addr, *a;
  struct buf *bp;

  if(bn < NDIRECT){
801013bb:	83 fa 0b             	cmp    $0xb,%edx
801013be:	0f 86 84 00 00 00    	jbe    80101448 <bmap+0x98>
    if((addr = ip->addrs[bn]) == 0)
      ip->addrs[bn] = addr = balloc(ip->dev);
    return addr;
  }
  bn -= NDIRECT;
801013c4:	8d 5a f4             	lea    -0xc(%edx),%ebx

  if(bn < NINDIRECT){
801013c7:	83 fb 7f             	cmp    $0x7f,%ebx
801013ca:	0f 87 9a 00 00 00    	ja     8010146a <bmap+0xba>
    // Load indirect block, allocating if necessary.
    if((addr = ip->addrs[NDIRECT]) == 0)
801013d0:	8b 40 4c             	mov    0x4c(%eax),%eax
801013d3:	85 c0                	test   %eax,%eax
801013d5:	74 61                	je     80101438 <bmap+0x88>
      ip->addrs[NDIRECT] = addr = balloc(ip->dev);
    bp = bread(ip->dev, addr);
801013d7:	83 ec 08             	sub    $0x8,%esp
801013da:	50                   	push   %eax
801013db:	ff 36                	push   (%esi)
801013dd:	e8 de ec ff ff       	call   801000c0 <bread>
    a = (uint*)bp->data;
    if((addr = a[bn]) == 0){
801013e2:	83 c4 10             	add    $0x10,%esp
801013e5:	8d 5c 98 18          	lea    0x18(%eax,%ebx,4),%ebx
    bp = bread(ip->dev, addr);
801013e9:	89 c2                	mov    %eax,%edx
    if((addr = a[bn]) == 0){
801013eb:	8b 3b                	mov    (%ebx),%edi
801013ed:	85 ff                	test   %edi,%edi
801013ef:	74 1f                	je     80101410 <bmap+0x60>
      a[bn] = addr = balloc(ip->dev);
      log_write(bp);
    }
    brelse(bp);
801013f1:	83 ec 0c             	sub    $0xc,%esp
801013f4:	52                   	push   %edx
801013f5:	e8 e6 ed ff ff       	call   801001e0 <brelse>
801013fa:	83 c4 10             	add    $0x10,%esp
    return addr;
  }

  panic("bmap: out of range");
}
801013fd:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101400:	89 f8                	mov    %edi,%eax
80101402:	5b                   	pop    %ebx
80101403:	5e                   	pop    %esi
80101404:	5f                   	pop    %edi
80101405:	5d                   	pop    %ebp
80101406:	c3                   	ret
80101407:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010140e:	00 
8010140f:	90                   	nop
80101410:	89 45 e4             	mov    %eax,-0x1c(%ebp)
      a[bn] = addr = balloc(ip->dev);
80101413:	8b 06                	mov    (%esi),%eax
80101415:	e8 96 fd ff ff       	call   801011b0 <balloc>
      log_write(bp);
8010141a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
8010141d:	83 ec 0c             	sub    $0xc,%esp
      a[bn] = addr = balloc(ip->dev);
80101420:	89 03                	mov    %eax,(%ebx)
80101422:	89 c7                	mov    %eax,%edi
      log_write(bp);
80101424:	52                   	push   %edx
80101425:	e8 f6 1a 00 00       	call   80102f20 <log_write>
8010142a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
8010142d:	83 c4 10             	add    $0x10,%esp
80101430:	eb bf                	jmp    801013f1 <bmap+0x41>
80101432:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      ip->addrs[NDIRECT] = addr = balloc(ip->dev);
80101438:	8b 06                	mov    (%esi),%eax
8010143a:	e8 71 fd ff ff       	call   801011b0 <balloc>
8010143f:	89 46 4c             	mov    %eax,0x4c(%esi)
80101442:	eb 93                	jmp    801013d7 <bmap+0x27>
80101444:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if((addr = ip->addrs[bn]) == 0)
80101448:	8d 5a 04             	lea    0x4(%edx),%ebx
8010144b:	8b 7c 98 0c          	mov    0xc(%eax,%ebx,4),%edi
8010144f:	85 ff                	test   %edi,%edi
80101451:	75 aa                	jne    801013fd <bmap+0x4d>
      ip->addrs[bn] = addr = balloc(ip->dev);
80101453:	8b 00                	mov    (%eax),%eax
80101455:	e8 56 fd ff ff       	call   801011b0 <balloc>
8010145a:	89 44 9e 0c          	mov    %eax,0xc(%esi,%ebx,4)
8010145e:	89 c7                	mov    %eax,%edi
}
80101460:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101463:	5b                   	pop    %ebx
80101464:	89 f8                	mov    %edi,%eax
80101466:	5e                   	pop    %esi
80101467:	5f                   	pop    %edi
80101468:	5d                   	pop    %ebp
80101469:	c3                   	ret
  panic("bmap: out of range");
8010146a:	83 ec 0c             	sub    $0xc,%esp
8010146d:	68 69 70 10 80       	push   $0x80107069
80101472:	e8 e9 ee ff ff       	call   80100360 <panic>
80101477:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010147e:	00 
8010147f:	90                   	nop

80101480 <bfree>:
{
80101480:	55                   	push   %ebp
80101481:	89 e5                	mov    %esp,%ebp
80101483:	57                   	push   %edi
80101484:	56                   	push   %esi
80101485:	89 c6                	mov    %eax,%esi
80101487:	53                   	push   %ebx
80101488:	89 d3                	mov    %edx,%ebx
8010148a:	83 ec 14             	sub    $0x14,%esp
  bp = bread(dev, 1);
8010148d:	6a 01                	push   $0x1
8010148f:	50                   	push   %eax
80101490:	e8 2b ec ff ff       	call   801000c0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
80101495:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
80101498:	89 c7                	mov    %eax,%edi
  memmove(sb, bp->data, sizeof(*sb));
8010149a:	83 c0 18             	add    $0x18,%eax
8010149d:	6a 1c                	push   $0x1c
8010149f:	50                   	push   %eax
801014a0:	68 a0 01 11 80       	push   $0x801101a0
801014a5:	e8 c6 30 00 00       	call   80104570 <memmove>
  brelse(bp);
801014aa:	89 3c 24             	mov    %edi,(%esp)
801014ad:	e8 2e ed ff ff       	call   801001e0 <brelse>
  bp = bread(dev, BBLOCK(b, sb));
801014b2:	58                   	pop    %eax
801014b3:	89 d8                	mov    %ebx,%eax
801014b5:	5a                   	pop    %edx
801014b6:	c1 e8 0c             	shr    $0xc,%eax
801014b9:	03 05 b8 01 11 80    	add    0x801101b8,%eax
801014bf:	50                   	push   %eax
801014c0:	56                   	push   %esi
801014c1:	e8 fa eb ff ff       	call   801000c0 <bread>
  m = 1 << (bi % 8);
801014c6:	89 d9                	mov    %ebx,%ecx
  if((bp->data[bi/8] & m) == 0)
801014c8:	c1 fb 03             	sar    $0x3,%ebx
801014cb:	83 c4 10             	add    $0x10,%esp
  bp = bread(dev, BBLOCK(b, sb));
801014ce:	89 c6                	mov    %eax,%esi
  m = 1 << (bi % 8);
801014d0:	83 e1 07             	and    $0x7,%ecx
801014d3:	b8 01 00 00 00       	mov    $0x1,%eax
  if((bp->data[bi/8] & m) == 0)
801014d8:	81 e3 ff 01 00 00    	and    $0x1ff,%ebx
  m = 1 << (bi % 8);
801014de:	d3 e0                	shl    %cl,%eax
  if((bp->data[bi/8] & m) == 0)
801014e0:	0f b6 4c 1e 18       	movzbl 0x18(%esi,%ebx,1),%ecx
801014e5:	85 c1                	test   %eax,%ecx
801014e7:	74 24                	je     8010150d <bfree+0x8d>
  bp->data[bi/8] &= ~m;
801014e9:	f7 d0                	not    %eax
  log_write(bp);
801014eb:	83 ec 0c             	sub    $0xc,%esp
  bp->data[bi/8] &= ~m;
801014ee:	21 c8                	and    %ecx,%eax
801014f0:	88 44 1e 18          	mov    %al,0x18(%esi,%ebx,1)
  log_write(bp);
801014f4:	56                   	push   %esi
801014f5:	e8 26 1a 00 00       	call   80102f20 <log_write>
  brelse(bp);
801014fa:	89 34 24             	mov    %esi,(%esp)
801014fd:	e8 de ec ff ff       	call   801001e0 <brelse>
}
80101502:	83 c4 10             	add    $0x10,%esp
80101505:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101508:	5b                   	pop    %ebx
80101509:	5e                   	pop    %esi
8010150a:	5f                   	pop    %edi
8010150b:	5d                   	pop    %ebp
8010150c:	c3                   	ret
    panic("freeing free block");
8010150d:	83 ec 0c             	sub    $0xc,%esp
80101510:	68 7c 70 10 80       	push   $0x8010707c
80101515:	e8 46 ee ff ff       	call   80100360 <panic>
8010151a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80101520 <readsb>:
{
80101520:	55                   	push   %ebp
80101521:	89 e5                	mov    %esp,%ebp
80101523:	56                   	push   %esi
80101524:	53                   	push   %ebx
80101525:	8b 75 0c             	mov    0xc(%ebp),%esi
  bp = bread(dev, 1);
80101528:	83 ec 08             	sub    $0x8,%esp
8010152b:	6a 01                	push   $0x1
8010152d:	ff 75 08             	push   0x8(%ebp)
80101530:	e8 8b eb ff ff       	call   801000c0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
80101535:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
80101538:	89 c3                	mov    %eax,%ebx
  memmove(sb, bp->data, sizeof(*sb));
8010153a:	8d 40 18             	lea    0x18(%eax),%eax
8010153d:	6a 1c                	push   $0x1c
8010153f:	50                   	push   %eax
80101540:	56                   	push   %esi
80101541:	e8 2a 30 00 00       	call   80104570 <memmove>
  brelse(bp);
80101546:	83 c4 10             	add    $0x10,%esp
80101549:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
8010154c:	8d 65 f8             	lea    -0x8(%ebp),%esp
8010154f:	5b                   	pop    %ebx
80101550:	5e                   	pop    %esi
80101551:	5d                   	pop    %ebp
  brelse(bp);
80101552:	e9 89 ec ff ff       	jmp    801001e0 <brelse>
80101557:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010155e:	00 
8010155f:	90                   	nop

80101560 <iinit>:
{
80101560:	55                   	push   %ebp
80101561:	89 e5                	mov    %esp,%ebp
80101563:	53                   	push   %ebx
80101564:	83 ec 0c             	sub    $0xc,%esp
  initlock(&icache.lock, "icache");
80101567:	68 8f 70 10 80       	push   $0x8010708f
8010156c:	68 c0 01 11 80       	push   $0x801101c0
80101571:	e8 ca 2c 00 00       	call   80104240 <initlock>
  bp = bread(dev, 1);
80101576:	58                   	pop    %eax
80101577:	5a                   	pop    %edx
80101578:	6a 01                	push   $0x1
8010157a:	ff 75 08             	push   0x8(%ebp)
8010157d:	e8 3e eb ff ff       	call   801000c0 <bread>
  memmove(sb, bp->data, sizeof(*sb));
80101582:	83 c4 0c             	add    $0xc,%esp
  bp = bread(dev, 1);
80101585:	89 c3                	mov    %eax,%ebx
  memmove(sb, bp->data, sizeof(*sb));
80101587:	8d 40 18             	lea    0x18(%eax),%eax
8010158a:	6a 1c                	push   $0x1c
8010158c:	50                   	push   %eax
8010158d:	68 a0 01 11 80       	push   $0x801101a0
80101592:	e8 d9 2f 00 00       	call   80104570 <memmove>
  brelse(bp);
80101597:	89 1c 24             	mov    %ebx,(%esp)
8010159a:	e8 41 ec ff ff       	call   801001e0 <brelse>
  cprintf("sb: size %d nblocks %d ninodes %d nlog %d logstart %d\
8010159f:	ff 35 b8 01 11 80    	push   0x801101b8
801015a5:	ff 35 b4 01 11 80    	push   0x801101b4
801015ab:	ff 35 b0 01 11 80    	push   0x801101b0
801015b1:	ff 35 ac 01 11 80    	push   0x801101ac
801015b7:	ff 35 a8 01 11 80    	push   0x801101a8
801015bd:	ff 35 a4 01 11 80    	push   0x801101a4
801015c3:	ff 35 a0 01 11 80    	push   0x801101a0
801015c9:	68 64 74 10 80       	push   $0x80107464
801015ce:	e8 bd f0 ff ff       	call   80100690 <cprintf>
}
801015d3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801015d6:	83 c4 30             	add    $0x30,%esp
801015d9:	c9                   	leave
801015da:	c3                   	ret
801015db:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801015e0 <ialloc>:
{
801015e0:	55                   	push   %ebp
801015e1:	89 e5                	mov    %esp,%ebp
801015e3:	57                   	push   %edi
801015e4:	56                   	push   %esi
801015e5:	53                   	push   %ebx
801015e6:	83 ec 1c             	sub    $0x1c,%esp
801015e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  for(inum = 1; inum < sb.ninodes; inum++){
801015ec:	83 3d a8 01 11 80 01 	cmpl   $0x1,0x801101a8
{
801015f3:	8b 75 08             	mov    0x8(%ebp),%esi
801015f6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  for(inum = 1; inum < sb.ninodes; inum++){
801015f9:	0f 86 91 00 00 00    	jbe    80101690 <ialloc+0xb0>
801015ff:	bf 01 00 00 00       	mov    $0x1,%edi
80101604:	eb 21                	jmp    80101627 <ialloc+0x47>
80101606:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010160d:	00 
8010160e:	66 90                	xchg   %ax,%ax
    brelse(bp);
80101610:	83 ec 0c             	sub    $0xc,%esp
  for(inum = 1; inum < sb.ninodes; inum++){
80101613:	83 c7 01             	add    $0x1,%edi
    brelse(bp);
80101616:	53                   	push   %ebx
80101617:	e8 c4 eb ff ff       	call   801001e0 <brelse>
  for(inum = 1; inum < sb.ninodes; inum++){
8010161c:	83 c4 10             	add    $0x10,%esp
8010161f:	3b 3d a8 01 11 80    	cmp    0x801101a8,%edi
80101625:	73 69                	jae    80101690 <ialloc+0xb0>
    bp = bread(dev, IBLOCK(inum, sb));
80101627:	89 f8                	mov    %edi,%eax
80101629:	83 ec 08             	sub    $0x8,%esp
8010162c:	c1 e8 03             	shr    $0x3,%eax
8010162f:	03 05 b4 01 11 80    	add    0x801101b4,%eax
80101635:	50                   	push   %eax
80101636:	56                   	push   %esi
80101637:	e8 84 ea ff ff       	call   801000c0 <bread>
    if(dip->type == 0){  // a free inode
8010163c:	83 c4 10             	add    $0x10,%esp
    bp = bread(dev, IBLOCK(inum, sb));
8010163f:	89 c3                	mov    %eax,%ebx
    dip = (struct dinode*)bp->data + inum%IPB;
80101641:	89 f8                	mov    %edi,%eax
80101643:	83 e0 07             	and    $0x7,%eax
80101646:	c1 e0 06             	shl    $0x6,%eax
80101649:	8d 4c 03 18          	lea    0x18(%ebx,%eax,1),%ecx
    if(dip->type == 0){  // a free inode
8010164d:	66 83 39 00          	cmpw   $0x0,(%ecx)
80101651:	75 bd                	jne    80101610 <ialloc+0x30>
      memset(dip, 0, sizeof(*dip));
80101653:	83 ec 04             	sub    $0x4,%esp
80101656:	6a 40                	push   $0x40
80101658:	6a 00                	push   $0x0
8010165a:	51                   	push   %ecx
8010165b:	89 4d e0             	mov    %ecx,-0x20(%ebp)
8010165e:	e8 7d 2e 00 00       	call   801044e0 <memset>
      dip->type = type;
80101663:	0f b7 45 e4          	movzwl -0x1c(%ebp),%eax
80101667:	8b 4d e0             	mov    -0x20(%ebp),%ecx
8010166a:	66 89 01             	mov    %ax,(%ecx)
      log_write(bp);   // mark it allocated on the disk
8010166d:	89 1c 24             	mov    %ebx,(%esp)
80101670:	e8 ab 18 00 00       	call   80102f20 <log_write>
      brelse(bp);
80101675:	89 1c 24             	mov    %ebx,(%esp)
80101678:	e8 63 eb ff ff       	call   801001e0 <brelse>
      return iget(dev, inum);
8010167d:	83 c4 10             	add    $0x10,%esp
}
80101680:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return iget(dev, inum);
80101683:	89 fa                	mov    %edi,%edx
}
80101685:	5b                   	pop    %ebx
      return iget(dev, inum);
80101686:	89 f0                	mov    %esi,%eax
}
80101688:	5e                   	pop    %esi
80101689:	5f                   	pop    %edi
8010168a:	5d                   	pop    %ebp
      return iget(dev, inum);
8010168b:	e9 30 fc ff ff       	jmp    801012c0 <iget>
  panic("ialloc: no inodes");
80101690:	83 ec 0c             	sub    $0xc,%esp
80101693:	68 96 70 10 80       	push   $0x80107096
80101698:	e8 c3 ec ff ff       	call   80100360 <panic>
8010169d:	8d 76 00             	lea    0x0(%esi),%esi

801016a0 <iupdate>:
{
801016a0:	55                   	push   %ebp
801016a1:	89 e5                	mov    %esp,%ebp
801016a3:	56                   	push   %esi
801016a4:	53                   	push   %ebx
801016a5:	8b 5d 08             	mov    0x8(%ebp),%ebx
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
801016a8:	8b 43 04             	mov    0x4(%ebx),%eax
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
801016ab:	83 c3 1c             	add    $0x1c,%ebx
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
801016ae:	83 ec 08             	sub    $0x8,%esp
801016b1:	c1 e8 03             	shr    $0x3,%eax
801016b4:	03 05 b4 01 11 80    	add    0x801101b4,%eax
801016ba:	50                   	push   %eax
801016bb:	ff 73 e4             	push   -0x1c(%ebx)
801016be:	e8 fd e9 ff ff       	call   801000c0 <bread>
  dip->type = ip->type;
801016c3:	0f b7 53 f4          	movzwl -0xc(%ebx),%edx
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
801016c7:	83 c4 0c             	add    $0xc,%esp
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
801016ca:	89 c6                	mov    %eax,%esi
  dip = (struct dinode*)bp->data + ip->inum%IPB;
801016cc:	8b 43 e8             	mov    -0x18(%ebx),%eax
801016cf:	83 e0 07             	and    $0x7,%eax
801016d2:	c1 e0 06             	shl    $0x6,%eax
801016d5:	8d 44 06 18          	lea    0x18(%esi,%eax,1),%eax
  dip->type = ip->type;
801016d9:	66 89 10             	mov    %dx,(%eax)
  dip->major = ip->major;
801016dc:	0f b7 53 f6          	movzwl -0xa(%ebx),%edx
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
801016e0:	83 c0 0c             	add    $0xc,%eax
  dip->major = ip->major;
801016e3:	66 89 50 f6          	mov    %dx,-0xa(%eax)
  dip->minor = ip->minor;
801016e7:	0f b7 53 f8          	movzwl -0x8(%ebx),%edx
801016eb:	66 89 50 f8          	mov    %dx,-0x8(%eax)
  dip->nlink = ip->nlink;
801016ef:	0f b7 53 fa          	movzwl -0x6(%ebx),%edx
801016f3:	66 89 50 fa          	mov    %dx,-0x6(%eax)
  dip->size = ip->size;
801016f7:	8b 53 fc             	mov    -0x4(%ebx),%edx
801016fa:	89 50 fc             	mov    %edx,-0x4(%eax)
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
801016fd:	6a 34                	push   $0x34
801016ff:	53                   	push   %ebx
80101700:	50                   	push   %eax
80101701:	e8 6a 2e 00 00       	call   80104570 <memmove>
  log_write(bp);
80101706:	89 34 24             	mov    %esi,(%esp)
80101709:	e8 12 18 00 00       	call   80102f20 <log_write>
  brelse(bp);
8010170e:	83 c4 10             	add    $0x10,%esp
80101711:	89 75 08             	mov    %esi,0x8(%ebp)
}
80101714:	8d 65 f8             	lea    -0x8(%ebp),%esp
80101717:	5b                   	pop    %ebx
80101718:	5e                   	pop    %esi
80101719:	5d                   	pop    %ebp
  brelse(bp);
8010171a:	e9 c1 ea ff ff       	jmp    801001e0 <brelse>
8010171f:	90                   	nop

80101720 <idup>:
{
80101720:	55                   	push   %ebp
80101721:	89 e5                	mov    %esp,%ebp
80101723:	53                   	push   %ebx
80101724:	83 ec 10             	sub    $0x10,%esp
80101727:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&icache.lock);
8010172a:	68 c0 01 11 80       	push   $0x801101c0
8010172f:	e8 2c 2b 00 00       	call   80104260 <acquire>
  ip->ref++;
80101734:	83 43 08 01          	addl   $0x1,0x8(%ebx)
  release(&icache.lock);
80101738:	c7 04 24 c0 01 11 80 	movl   $0x801101c0,(%esp)
8010173f:	e8 4c 2d 00 00       	call   80104490 <release>
}
80101744:	89 d8                	mov    %ebx,%eax
80101746:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101749:	c9                   	leave
8010174a:	c3                   	ret
8010174b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80101750 <ilock>:
{
80101750:	55                   	push   %ebp
80101751:	89 e5                	mov    %esp,%ebp
80101753:	56                   	push   %esi
80101754:	53                   	push   %ebx
80101755:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(ip == 0 || ip->ref < 1)
80101758:	85 db                	test   %ebx,%ebx
8010175a:	0f 84 e8 00 00 00    	je     80101848 <ilock+0xf8>
80101760:	8b 43 08             	mov    0x8(%ebx),%eax
80101763:	85 c0                	test   %eax,%eax
80101765:	0f 8e dd 00 00 00    	jle    80101848 <ilock+0xf8>
  acquire(&icache.lock);
8010176b:	83 ec 0c             	sub    $0xc,%esp
8010176e:	68 c0 01 11 80       	push   $0x801101c0
80101773:	e8 e8 2a 00 00       	call   80104260 <acquire>
  while(ip->flags & I_BUSY)
80101778:	8b 43 0c             	mov    0xc(%ebx),%eax
8010177b:	83 c4 10             	add    $0x10,%esp
8010177e:	a8 01                	test   $0x1,%al
80101780:	74 1e                	je     801017a0 <ilock+0x50>
80101782:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    sleep(ip, &icache.lock);
80101788:	83 ec 08             	sub    $0x8,%esp
8010178b:	68 c0 01 11 80       	push   $0x801101c0
80101790:	53                   	push   %ebx
80101791:	e8 4a 28 00 00       	call   80103fe0 <sleep>
  while(ip->flags & I_BUSY)
80101796:	8b 43 0c             	mov    0xc(%ebx),%eax
80101799:	83 c4 10             	add    $0x10,%esp
8010179c:	a8 01                	test   $0x1,%al
8010179e:	75 e8                	jne    80101788 <ilock+0x38>
  release(&icache.lock);
801017a0:	83 ec 0c             	sub    $0xc,%esp
  ip->flags |= I_BUSY;
801017a3:	83 c8 01             	or     $0x1,%eax
801017a6:	89 43 0c             	mov    %eax,0xc(%ebx)
  release(&icache.lock);
801017a9:	68 c0 01 11 80       	push   $0x801101c0
801017ae:	e8 dd 2c 00 00       	call   80104490 <release>
  if(!(ip->flags & I_VALID)){
801017b3:	83 c4 10             	add    $0x10,%esp
801017b6:	f6 43 0c 02          	testb  $0x2,0xc(%ebx)
801017ba:	74 0c                	je     801017c8 <ilock+0x78>
}
801017bc:	8d 65 f8             	lea    -0x8(%ebp),%esp
801017bf:	5b                   	pop    %ebx
801017c0:	5e                   	pop    %esi
801017c1:	5d                   	pop    %ebp
801017c2:	c3                   	ret
801017c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
801017c8:	8b 43 04             	mov    0x4(%ebx),%eax
801017cb:	83 ec 08             	sub    $0x8,%esp
801017ce:	c1 e8 03             	shr    $0x3,%eax
801017d1:	03 05 b4 01 11 80    	add    0x801101b4,%eax
801017d7:	50                   	push   %eax
801017d8:	ff 33                	push   (%ebx)
801017da:	e8 e1 e8 ff ff       	call   801000c0 <bread>
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
801017df:	83 c4 0c             	add    $0xc,%esp
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
801017e2:	89 c6                	mov    %eax,%esi
    dip = (struct dinode*)bp->data + ip->inum%IPB;
801017e4:	8b 43 04             	mov    0x4(%ebx),%eax
801017e7:	83 e0 07             	and    $0x7,%eax
801017ea:	c1 e0 06             	shl    $0x6,%eax
801017ed:	8d 44 06 18          	lea    0x18(%esi,%eax,1),%eax
    ip->type = dip->type;
801017f1:	0f b7 10             	movzwl (%eax),%edx
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
801017f4:	83 c0 0c             	add    $0xc,%eax
    ip->type = dip->type;
801017f7:	66 89 53 10          	mov    %dx,0x10(%ebx)
    ip->major = dip->major;
801017fb:	0f b7 50 f6          	movzwl -0xa(%eax),%edx
801017ff:	66 89 53 12          	mov    %dx,0x12(%ebx)
    ip->minor = dip->minor;
80101803:	0f b7 50 f8          	movzwl -0x8(%eax),%edx
80101807:	66 89 53 14          	mov    %dx,0x14(%ebx)
    ip->nlink = dip->nlink;
8010180b:	0f b7 50 fa          	movzwl -0x6(%eax),%edx
8010180f:	66 89 53 16          	mov    %dx,0x16(%ebx)
    ip->size = dip->size;
80101813:	8b 50 fc             	mov    -0x4(%eax),%edx
80101816:	89 53 18             	mov    %edx,0x18(%ebx)
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
80101819:	6a 34                	push   $0x34
8010181b:	50                   	push   %eax
8010181c:	8d 43 1c             	lea    0x1c(%ebx),%eax
8010181f:	50                   	push   %eax
80101820:	e8 4b 2d 00 00       	call   80104570 <memmove>
    brelse(bp);
80101825:	89 34 24             	mov    %esi,(%esp)
80101828:	e8 b3 e9 ff ff       	call   801001e0 <brelse>
    ip->flags |= I_VALID;
8010182d:	83 4b 0c 02          	orl    $0x2,0xc(%ebx)
    if(ip->type == 0)
80101831:	83 c4 10             	add    $0x10,%esp
80101834:	66 83 7b 10 00       	cmpw   $0x0,0x10(%ebx)
80101839:	75 81                	jne    801017bc <ilock+0x6c>
      panic("ilock: no type");
8010183b:	83 ec 0c             	sub    $0xc,%esp
8010183e:	68 ae 70 10 80       	push   $0x801070ae
80101843:	e8 18 eb ff ff       	call   80100360 <panic>
    panic("ilock");
80101848:	83 ec 0c             	sub    $0xc,%esp
8010184b:	68 a8 70 10 80       	push   $0x801070a8
80101850:	e8 0b eb ff ff       	call   80100360 <panic>
80101855:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010185c:	00 
8010185d:	8d 76 00             	lea    0x0(%esi),%esi

80101860 <iunlock>:
{
80101860:	55                   	push   %ebp
80101861:	89 e5                	mov    %esp,%ebp
80101863:	53                   	push   %ebx
80101864:	83 ec 04             	sub    $0x4,%esp
80101867:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(ip == 0 || !(ip->flags & I_BUSY) || ip->ref < 1)
8010186a:	85 db                	test   %ebx,%ebx
8010186c:	74 39                	je     801018a7 <iunlock+0x47>
8010186e:	f6 43 0c 01          	testb  $0x1,0xc(%ebx)
80101872:	74 33                	je     801018a7 <iunlock+0x47>
80101874:	8b 43 08             	mov    0x8(%ebx),%eax
80101877:	85 c0                	test   %eax,%eax
80101879:	7e 2c                	jle    801018a7 <iunlock+0x47>
  acquire(&icache.lock);
8010187b:	83 ec 0c             	sub    $0xc,%esp
8010187e:	68 c0 01 11 80       	push   $0x801101c0
80101883:	e8 d8 29 00 00       	call   80104260 <acquire>
  ip->flags &= ~I_BUSY;
80101888:	83 63 0c fe          	andl   $0xfffffffe,0xc(%ebx)
  wakeup(ip);
8010188c:	89 1c 24             	mov    %ebx,(%esp)
8010188f:	e8 0c 28 00 00       	call   801040a0 <wakeup>
  release(&icache.lock);
80101894:	83 c4 10             	add    $0x10,%esp
}
80101897:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  release(&icache.lock);
8010189a:	c7 45 08 c0 01 11 80 	movl   $0x801101c0,0x8(%ebp)
}
801018a1:	c9                   	leave
  release(&icache.lock);
801018a2:	e9 e9 2b 00 00       	jmp    80104490 <release>
    panic("iunlock");
801018a7:	83 ec 0c             	sub    $0xc,%esp
801018aa:	68 bd 70 10 80       	push   $0x801070bd
801018af:	e8 ac ea ff ff       	call   80100360 <panic>
801018b4:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801018bb:	00 
801018bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

801018c0 <iput>:
{
801018c0:	55                   	push   %ebp
801018c1:	89 e5                	mov    %esp,%ebp
801018c3:	57                   	push   %edi
801018c4:	56                   	push   %esi
801018c5:	53                   	push   %ebx
801018c6:	83 ec 28             	sub    $0x28,%esp
801018c9:	8b 75 08             	mov    0x8(%ebp),%esi
  acquire(&icache.lock);
801018cc:	68 c0 01 11 80       	push   $0x801101c0
801018d1:	e8 8a 29 00 00       	call   80104260 <acquire>
  if(ip->ref == 1 && (ip->flags & I_VALID) && ip->nlink == 0){
801018d6:	8b 46 08             	mov    0x8(%esi),%eax
801018d9:	83 c4 10             	add    $0x10,%esp
801018dc:	83 f8 01             	cmp    $0x1,%eax
801018df:	0f 85 ab 00 00 00    	jne    80101990 <iput+0xd0>
801018e5:	8b 56 0c             	mov    0xc(%esi),%edx
801018e8:	f6 c2 02             	test   $0x2,%dl
801018eb:	0f 84 9f 00 00 00    	je     80101990 <iput+0xd0>
801018f1:	66 83 7e 16 00       	cmpw   $0x0,0x16(%esi)
801018f6:	0f 85 94 00 00 00    	jne    80101990 <iput+0xd0>
    if(ip->flags & I_BUSY)
801018fc:	f6 c2 01             	test   $0x1,%dl
801018ff:	0f 85 fd 00 00 00    	jne    80101a02 <iput+0x142>
    release(&icache.lock);
80101905:	83 ec 0c             	sub    $0xc,%esp
80101908:	8d 5e 1c             	lea    0x1c(%esi),%ebx
8010190b:	8d 7e 4c             	lea    0x4c(%esi),%edi
    ip->flags |= I_BUSY;
8010190e:	83 ca 01             	or     $0x1,%edx
80101911:	89 56 0c             	mov    %edx,0xc(%esi)
    release(&icache.lock);
80101914:	68 c0 01 11 80       	push   $0x801101c0
80101919:	e8 72 2b 00 00       	call   80104490 <release>
{
  int i, j;
  struct buf *bp;
  uint *a;

  for(i = 0; i < NDIRECT; i++){
8010191e:	83 c4 10             	add    $0x10,%esp
80101921:	eb 0c                	jmp    8010192f <iput+0x6f>
80101923:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80101928:	83 c3 04             	add    $0x4,%ebx
8010192b:	39 fb                	cmp    %edi,%ebx
8010192d:	74 1b                	je     8010194a <iput+0x8a>
    if(ip->addrs[i]){
8010192f:	8b 13                	mov    (%ebx),%edx
80101931:	85 d2                	test   %edx,%edx
80101933:	74 f3                	je     80101928 <iput+0x68>
      bfree(ip->dev, ip->addrs[i]);
80101935:	8b 06                	mov    (%esi),%eax
  for(i = 0; i < NDIRECT; i++){
80101937:	83 c3 04             	add    $0x4,%ebx
      bfree(ip->dev, ip->addrs[i]);
8010193a:	e8 41 fb ff ff       	call   80101480 <bfree>
      ip->addrs[i] = 0;
8010193f:	c7 43 fc 00 00 00 00 	movl   $0x0,-0x4(%ebx)
  for(i = 0; i < NDIRECT; i++){
80101946:	39 fb                	cmp    %edi,%ebx
80101948:	75 e5                	jne    8010192f <iput+0x6f>
    }
  }

  if(ip->addrs[NDIRECT]){
8010194a:	8b 46 4c             	mov    0x4c(%esi),%eax
8010194d:	85 c0                	test   %eax,%eax
8010194f:	75 58                	jne    801019a9 <iput+0xe9>
    bfree(ip->dev, ip->addrs[NDIRECT]);
    ip->addrs[NDIRECT] = 0;
  }

  ip->size = 0;
  iupdate(ip);
80101951:	83 ec 0c             	sub    $0xc,%esp
  ip->size = 0;
80101954:	c7 46 18 00 00 00 00 	movl   $0x0,0x18(%esi)
  iupdate(ip);
8010195b:	56                   	push   %esi
8010195c:	e8 3f fd ff ff       	call   801016a0 <iupdate>
    ip->type = 0;
80101961:	31 c0                	xor    %eax,%eax
80101963:	66 89 46 10          	mov    %ax,0x10(%esi)
    iupdate(ip);
80101967:	89 34 24             	mov    %esi,(%esp)
8010196a:	e8 31 fd ff ff       	call   801016a0 <iupdate>
    acquire(&icache.lock);
8010196f:	c7 04 24 c0 01 11 80 	movl   $0x801101c0,(%esp)
80101976:	e8 e5 28 00 00       	call   80104260 <acquire>
    ip->flags = 0;
8010197b:	c7 46 0c 00 00 00 00 	movl   $0x0,0xc(%esi)
    wakeup(ip);
80101982:	89 34 24             	mov    %esi,(%esp)
80101985:	e8 16 27 00 00       	call   801040a0 <wakeup>
  ip->ref--;
8010198a:	8b 46 08             	mov    0x8(%esi),%eax
8010198d:	83 c4 10             	add    $0x10,%esp
80101990:	83 e8 01             	sub    $0x1,%eax
80101993:	89 46 08             	mov    %eax,0x8(%esi)
  release(&icache.lock);
80101996:	c7 45 08 c0 01 11 80 	movl   $0x801101c0,0x8(%ebp)
}
8010199d:	8d 65 f4             	lea    -0xc(%ebp),%esp
801019a0:	5b                   	pop    %ebx
801019a1:	5e                   	pop    %esi
801019a2:	5f                   	pop    %edi
801019a3:	5d                   	pop    %ebp
  release(&icache.lock);
801019a4:	e9 e7 2a 00 00       	jmp    80104490 <release>
    bp = bread(ip->dev, ip->addrs[NDIRECT]);
801019a9:	83 ec 08             	sub    $0x8,%esp
801019ac:	50                   	push   %eax
801019ad:	ff 36                	push   (%esi)
801019af:	e8 0c e7 ff ff       	call   801000c0 <bread>
801019b4:	83 c4 10             	add    $0x10,%esp
801019b7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
    for(j = 0; j < NINDIRECT; j++){
801019ba:	8d 58 18             	lea    0x18(%eax),%ebx
801019bd:	8d b8 18 02 00 00    	lea    0x218(%eax),%edi
801019c3:	eb 0a                	jmp    801019cf <iput+0x10f>
801019c5:	8d 76 00             	lea    0x0(%esi),%esi
801019c8:	83 c3 04             	add    $0x4,%ebx
801019cb:	39 fb                	cmp    %edi,%ebx
801019cd:	74 0f                	je     801019de <iput+0x11e>
      if(a[j])
801019cf:	8b 13                	mov    (%ebx),%edx
801019d1:	85 d2                	test   %edx,%edx
801019d3:	74 f3                	je     801019c8 <iput+0x108>
        bfree(ip->dev, a[j]);
801019d5:	8b 06                	mov    (%esi),%eax
801019d7:	e8 a4 fa ff ff       	call   80101480 <bfree>
801019dc:	eb ea                	jmp    801019c8 <iput+0x108>
    brelse(bp);
801019de:	83 ec 0c             	sub    $0xc,%esp
801019e1:	ff 75 e4             	push   -0x1c(%ebp)
801019e4:	e8 f7 e7 ff ff       	call   801001e0 <brelse>
    bfree(ip->dev, ip->addrs[NDIRECT]);
801019e9:	8b 56 4c             	mov    0x4c(%esi),%edx
801019ec:	8b 06                	mov    (%esi),%eax
801019ee:	e8 8d fa ff ff       	call   80101480 <bfree>
    ip->addrs[NDIRECT] = 0;
801019f3:	c7 46 4c 00 00 00 00 	movl   $0x0,0x4c(%esi)
801019fa:	83 c4 10             	add    $0x10,%esp
801019fd:	e9 4f ff ff ff       	jmp    80101951 <iput+0x91>
      panic("iput busy");
80101a02:	83 ec 0c             	sub    $0xc,%esp
80101a05:	68 c5 70 10 80       	push   $0x801070c5
80101a0a:	e8 51 e9 ff ff       	call   80100360 <panic>
80101a0f:	90                   	nop

80101a10 <iunlockput>:
{
80101a10:	55                   	push   %ebp
80101a11:	89 e5                	mov    %esp,%ebp
80101a13:	53                   	push   %ebx
80101a14:	83 ec 10             	sub    $0x10,%esp
80101a17:	8b 5d 08             	mov    0x8(%ebp),%ebx
  iunlock(ip);
80101a1a:	53                   	push   %ebx
80101a1b:	e8 40 fe ff ff       	call   80101860 <iunlock>
  iput(ip);
80101a20:	83 c4 10             	add    $0x10,%esp
80101a23:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
80101a26:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80101a29:	c9                   	leave
  iput(ip);
80101a2a:	e9 91 fe ff ff       	jmp    801018c0 <iput>
80101a2f:	90                   	nop

80101a30 <stati>:
}

// Copy stat information from inode.
void
stati(struct inode *ip, struct stat *st)
{
80101a30:	55                   	push   %ebp
80101a31:	89 e5                	mov    %esp,%ebp
80101a33:	8b 55 08             	mov    0x8(%ebp),%edx
80101a36:	8b 45 0c             	mov    0xc(%ebp),%eax
  st->dev = ip->dev;
80101a39:	8b 0a                	mov    (%edx),%ecx
80101a3b:	89 48 04             	mov    %ecx,0x4(%eax)
  st->ino = ip->inum;
80101a3e:	8b 4a 04             	mov    0x4(%edx),%ecx
80101a41:	89 48 08             	mov    %ecx,0x8(%eax)
  st->type = ip->type;
80101a44:	0f b7 4a 10          	movzwl 0x10(%edx),%ecx
80101a48:	66 89 08             	mov    %cx,(%eax)
  st->nlink = ip->nlink;
80101a4b:	0f b7 4a 16          	movzwl 0x16(%edx),%ecx
80101a4f:	66 89 48 0c          	mov    %cx,0xc(%eax)
  st->size = ip->size;
80101a53:	8b 52 18             	mov    0x18(%edx),%edx
80101a56:	89 50 10             	mov    %edx,0x10(%eax)
}
80101a59:	5d                   	pop    %ebp
80101a5a:	c3                   	ret
80101a5b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80101a60 <readi>:

//PAGEBREAK!
// Read data from inode.
int
readi(struct inode *ip, char *dst, uint off, uint n)
{
80101a60:	55                   	push   %ebp
80101a61:	89 e5                	mov    %esp,%ebp
80101a63:	57                   	push   %edi
80101a64:	56                   	push   %esi
80101a65:	53                   	push   %ebx
80101a66:	83 ec 1c             	sub    $0x1c,%esp
80101a69:	8b 75 08             	mov    0x8(%ebp),%esi
80101a6c:	8b 45 0c             	mov    0xc(%ebp),%eax
80101a6f:	8b 7d 10             	mov    0x10(%ebp),%edi
  uint tot, m;
  struct buf *bp;

  if(ip->type == T_DEV){
80101a72:	66 83 7e 10 03       	cmpw   $0x3,0x10(%esi)
{
80101a77:	89 45 e0             	mov    %eax,-0x20(%ebp)
80101a7a:	89 75 d8             	mov    %esi,-0x28(%ebp)
80101a7d:	8b 45 14             	mov    0x14(%ebp),%eax
  if(ip->type == T_DEV){
80101a80:	0f 84 aa 00 00 00    	je     80101b30 <readi+0xd0>
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
      return -1;
    return devsw[ip->major].read(ip, dst, n);
  }

  if(off > ip->size || off + n < off)
80101a86:	8b 75 d8             	mov    -0x28(%ebp),%esi
80101a89:	8b 56 18             	mov    0x18(%esi),%edx
80101a8c:	39 fa                	cmp    %edi,%edx
80101a8e:	0f 82 bd 00 00 00    	jb     80101b51 <readi+0xf1>
80101a94:	89 f9                	mov    %edi,%ecx
80101a96:	31 db                	xor    %ebx,%ebx
80101a98:	01 c1                	add    %eax,%ecx
80101a9a:	0f 92 c3             	setb   %bl
80101a9d:	89 5d e4             	mov    %ebx,-0x1c(%ebp)
80101aa0:	0f 82 ab 00 00 00    	jb     80101b51 <readi+0xf1>
    return -1;
  if(off + n > ip->size)
    n = ip->size - off;
80101aa6:	89 d3                	mov    %edx,%ebx
80101aa8:	29 fb                	sub    %edi,%ebx
80101aaa:	39 ca                	cmp    %ecx,%edx
80101aac:	0f 42 c3             	cmovb  %ebx,%eax

  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
80101aaf:	85 c0                	test   %eax,%eax
80101ab1:	74 73                	je     80101b26 <readi+0xc6>
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
    m = min(n - tot, BSIZE - off%BSIZE);
80101ab3:	8b 75 e4             	mov    -0x1c(%ebp),%esi
80101ab6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80101ab9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80101ac0:	8b 5d d8             	mov    -0x28(%ebp),%ebx
80101ac3:	89 fa                	mov    %edi,%edx
80101ac5:	c1 ea 09             	shr    $0x9,%edx
80101ac8:	89 d8                	mov    %ebx,%eax
80101aca:	e8 e1 f8 ff ff       	call   801013b0 <bmap>
80101acf:	83 ec 08             	sub    $0x8,%esp
80101ad2:	50                   	push   %eax
80101ad3:	ff 33                	push   (%ebx)
80101ad5:	e8 e6 e5 ff ff       	call   801000c0 <bread>
    m = min(n - tot, BSIZE - off%BSIZE);
80101ada:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
80101add:	b9 00 02 00 00       	mov    $0x200,%ecx
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80101ae2:	89 c2                	mov    %eax,%edx
    m = min(n - tot, BSIZE - off%BSIZE);
80101ae4:	89 f8                	mov    %edi,%eax
80101ae6:	25 ff 01 00 00       	and    $0x1ff,%eax
80101aeb:	29 f3                	sub    %esi,%ebx
80101aed:	29 c1                	sub    %eax,%ecx
    memmove(dst, bp->data + off%BSIZE, m);
80101aef:	8d 44 02 18          	lea    0x18(%edx,%eax,1),%eax
    m = min(n - tot, BSIZE - off%BSIZE);
80101af3:	39 d9                	cmp    %ebx,%ecx
80101af5:	0f 46 d9             	cmovbe %ecx,%ebx
    memmove(dst, bp->data + off%BSIZE, m);
80101af8:	83 c4 0c             	add    $0xc,%esp
80101afb:	53                   	push   %ebx
  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
80101afc:	01 de                	add    %ebx,%esi
80101afe:	01 df                	add    %ebx,%edi
    memmove(dst, bp->data + off%BSIZE, m);
80101b00:	89 55 dc             	mov    %edx,-0x24(%ebp)
80101b03:	50                   	push   %eax
80101b04:	ff 75 e0             	push   -0x20(%ebp)
80101b07:	e8 64 2a 00 00       	call   80104570 <memmove>
    brelse(bp);
80101b0c:	8b 55 dc             	mov    -0x24(%ebp),%edx
80101b0f:	89 14 24             	mov    %edx,(%esp)
80101b12:	e8 c9 e6 ff ff       	call   801001e0 <brelse>
  for(tot=0; tot<n; tot+=m, off+=m, dst+=m){
80101b17:	01 5d e0             	add    %ebx,-0x20(%ebp)
80101b1a:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
80101b1d:	83 c4 10             	add    $0x10,%esp
80101b20:	39 de                	cmp    %ebx,%esi
80101b22:	72 9c                	jb     80101ac0 <readi+0x60>
80101b24:	89 d8                	mov    %ebx,%eax
  }
  return n;
}
80101b26:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101b29:	5b                   	pop    %ebx
80101b2a:	5e                   	pop    %esi
80101b2b:	5f                   	pop    %edi
80101b2c:	5d                   	pop    %ebp
80101b2d:	c3                   	ret
80101b2e:	66 90                	xchg   %ax,%ax
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].read)
80101b30:	0f bf 56 12          	movswl 0x12(%esi),%edx
80101b34:	66 83 fa 09          	cmp    $0x9,%dx
80101b38:	77 17                	ja     80101b51 <readi+0xf1>
80101b3a:	8b 14 d5 40 01 11 80 	mov    -0x7feefec0(,%edx,8),%edx
80101b41:	85 d2                	test   %edx,%edx
80101b43:	74 0c                	je     80101b51 <readi+0xf1>
    return devsw[ip->major].read(ip, dst, n);
80101b45:	89 45 10             	mov    %eax,0x10(%ebp)
}
80101b48:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101b4b:	5b                   	pop    %ebx
80101b4c:	5e                   	pop    %esi
80101b4d:	5f                   	pop    %edi
80101b4e:	5d                   	pop    %ebp
    return devsw[ip->major].read(ip, dst, n);
80101b4f:	ff e2                	jmp    *%edx
      return -1;
80101b51:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80101b56:	eb ce                	jmp    80101b26 <readi+0xc6>
80101b58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101b5f:	00 

80101b60 <writei>:

// PAGEBREAK!
// Write data to inode.
int
writei(struct inode *ip, char *src, uint off, uint n)
{
80101b60:	55                   	push   %ebp
80101b61:	89 e5                	mov    %esp,%ebp
80101b63:	57                   	push   %edi
80101b64:	56                   	push   %esi
80101b65:	53                   	push   %ebx
80101b66:	83 ec 1c             	sub    $0x1c,%esp
80101b69:	8b 45 08             	mov    0x8(%ebp),%eax
80101b6c:	8b 7d 0c             	mov    0xc(%ebp),%edi
80101b6f:	8b 75 14             	mov    0x14(%ebp),%esi
  uint tot, m;
  struct buf *bp;

  if(ip->type == T_DEV){
80101b72:	66 83 78 10 03       	cmpw   $0x3,0x10(%eax)
{
80101b77:	89 7d dc             	mov    %edi,-0x24(%ebp)
80101b7a:	89 75 e0             	mov    %esi,-0x20(%ebp)
80101b7d:	8b 7d 10             	mov    0x10(%ebp),%edi
  if(ip->type == T_DEV){
80101b80:	0f 84 ba 00 00 00    	je     80101c40 <writei+0xe0>
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
      return -1;
    return devsw[ip->major].write(ip, src, n);
  }

  if(off > ip->size || off + n < off)
80101b86:	39 78 18             	cmp    %edi,0x18(%eax)
80101b89:	0f 82 ea 00 00 00    	jb     80101c79 <writei+0x119>
    return -1;
  if(off + n > MAXFILE*BSIZE)
80101b8f:	8b 75 e0             	mov    -0x20(%ebp),%esi
80101b92:	89 f2                	mov    %esi,%edx
80101b94:	01 fa                	add    %edi,%edx
80101b96:	0f 82 dd 00 00 00    	jb     80101c79 <writei+0x119>
80101b9c:	81 fa 00 18 01 00    	cmp    $0x11800,%edx
80101ba2:	0f 87 d1 00 00 00    	ja     80101c79 <writei+0x119>
    return -1;

  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
80101ba8:	85 f6                	test   %esi,%esi
80101baa:	0f 84 85 00 00 00    	je     80101c35 <writei+0xd5>
80101bb0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
    m = min(n - tot, BSIZE - off%BSIZE);
80101bb7:	89 45 d8             	mov    %eax,-0x28(%ebp)
80101bba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80101bc0:	8b 75 d8             	mov    -0x28(%ebp),%esi
80101bc3:	89 fa                	mov    %edi,%edx
80101bc5:	c1 ea 09             	shr    $0x9,%edx
80101bc8:	89 f0                	mov    %esi,%eax
80101bca:	e8 e1 f7 ff ff       	call   801013b0 <bmap>
80101bcf:	83 ec 08             	sub    $0x8,%esp
80101bd2:	50                   	push   %eax
80101bd3:	ff 36                	push   (%esi)
80101bd5:	e8 e6 e4 ff ff       	call   801000c0 <bread>
    m = min(n - tot, BSIZE - off%BSIZE);
80101bda:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80101bdd:	8b 5d e0             	mov    -0x20(%ebp),%ebx
80101be0:	b9 00 02 00 00       	mov    $0x200,%ecx
    bp = bread(ip->dev, bmap(ip, off/BSIZE));
80101be5:	89 c6                	mov    %eax,%esi
    m = min(n - tot, BSIZE - off%BSIZE);
80101be7:	89 f8                	mov    %edi,%eax
80101be9:	25 ff 01 00 00       	and    $0x1ff,%eax
80101bee:	29 d3                	sub    %edx,%ebx
80101bf0:	29 c1                	sub    %eax,%ecx
    memmove(bp->data + off%BSIZE, src, m);
80101bf2:	8d 44 06 18          	lea    0x18(%esi,%eax,1),%eax
    m = min(n - tot, BSIZE - off%BSIZE);
80101bf6:	39 d9                	cmp    %ebx,%ecx
80101bf8:	0f 46 d9             	cmovbe %ecx,%ebx
    memmove(bp->data + off%BSIZE, src, m);
80101bfb:	83 c4 0c             	add    $0xc,%esp
80101bfe:	53                   	push   %ebx
  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
80101bff:	01 df                	add    %ebx,%edi
    memmove(bp->data + off%BSIZE, src, m);
80101c01:	ff 75 dc             	push   -0x24(%ebp)
80101c04:	50                   	push   %eax
80101c05:	e8 66 29 00 00       	call   80104570 <memmove>
    log_write(bp);
80101c0a:	89 34 24             	mov    %esi,(%esp)
80101c0d:	e8 0e 13 00 00       	call   80102f20 <log_write>
    brelse(bp);
80101c12:	89 34 24             	mov    %esi,(%esp)
80101c15:	e8 c6 e5 ff ff       	call   801001e0 <brelse>
  for(tot=0; tot<n; tot+=m, off+=m, src+=m){
80101c1a:	01 5d e4             	add    %ebx,-0x1c(%ebp)
80101c1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80101c20:	83 c4 10             	add    $0x10,%esp
80101c23:	01 5d dc             	add    %ebx,-0x24(%ebp)
80101c26:	8b 5d e0             	mov    -0x20(%ebp),%ebx
80101c29:	39 d8                	cmp    %ebx,%eax
80101c2b:	72 93                	jb     80101bc0 <writei+0x60>
  }

  if(n > 0 && off > ip->size){
80101c2d:	8b 45 d8             	mov    -0x28(%ebp),%eax
80101c30:	39 78 18             	cmp    %edi,0x18(%eax)
80101c33:	72 33                	jb     80101c68 <writei+0x108>
    ip->size = off;
    iupdate(ip);
  }
  return n;
80101c35:	8b 45 e0             	mov    -0x20(%ebp),%eax
}
80101c38:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101c3b:	5b                   	pop    %ebx
80101c3c:	5e                   	pop    %esi
80101c3d:	5f                   	pop    %edi
80101c3e:	5d                   	pop    %ebp
80101c3f:	c3                   	ret
    if(ip->major < 0 || ip->major >= NDEV || !devsw[ip->major].write)
80101c40:	0f bf 40 12          	movswl 0x12(%eax),%eax
80101c44:	66 83 f8 09          	cmp    $0x9,%ax
80101c48:	77 2f                	ja     80101c79 <writei+0x119>
80101c4a:	8b 04 c5 44 01 11 80 	mov    -0x7feefebc(,%eax,8),%eax
80101c51:	85 c0                	test   %eax,%eax
80101c53:	74 24                	je     80101c79 <writei+0x119>
    return devsw[ip->major].write(ip, src, n);
80101c55:	89 75 10             	mov    %esi,0x10(%ebp)
}
80101c58:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101c5b:	5b                   	pop    %ebx
80101c5c:	5e                   	pop    %esi
80101c5d:	5f                   	pop    %edi
80101c5e:	5d                   	pop    %ebp
    return devsw[ip->major].write(ip, src, n);
80101c5f:	ff e0                	jmp    *%eax
80101c61:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    iupdate(ip);
80101c68:	83 ec 0c             	sub    $0xc,%esp
    ip->size = off;
80101c6b:	89 78 18             	mov    %edi,0x18(%eax)
    iupdate(ip);
80101c6e:	50                   	push   %eax
80101c6f:	e8 2c fa ff ff       	call   801016a0 <iupdate>
80101c74:	83 c4 10             	add    $0x10,%esp
80101c77:	eb bc                	jmp    80101c35 <writei+0xd5>
      return -1;
80101c79:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80101c7e:	eb b8                	jmp    80101c38 <writei+0xd8>

80101c80 <namecmp>:
//PAGEBREAK!
// Directories

int
namecmp(const char *s, const char *t)
{
80101c80:	55                   	push   %ebp
80101c81:	89 e5                	mov    %esp,%ebp
80101c83:	83 ec 0c             	sub    $0xc,%esp
  return strncmp(s, t, DIRSIZ);
80101c86:	6a 0e                	push   $0xe
80101c88:	ff 75 0c             	push   0xc(%ebp)
80101c8b:	ff 75 08             	push   0x8(%ebp)
80101c8e:	e8 4d 29 00 00       	call   801045e0 <strncmp>
}
80101c93:	c9                   	leave
80101c94:	c3                   	ret
80101c95:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101c9c:	00 
80101c9d:	8d 76 00             	lea    0x0(%esi),%esi

80101ca0 <dirlookup>:

// Look for a directory entry in a directory.
// If found, set *poff to byte offset of entry.
struct inode*
dirlookup(struct inode *dp, char *name, uint *poff)
{
80101ca0:	55                   	push   %ebp
80101ca1:	89 e5                	mov    %esp,%ebp
80101ca3:	57                   	push   %edi
80101ca4:	56                   	push   %esi
80101ca5:	53                   	push   %ebx
80101ca6:	83 ec 1c             	sub    $0x1c,%esp
80101ca9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  uint off, inum;
  struct dirent de;

  if(dp->type != T_DIR)
80101cac:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
80101cb1:	0f 85 85 00 00 00    	jne    80101d3c <dirlookup+0x9c>
    panic("dirlookup not DIR");

  for(off = 0; off < dp->size; off += sizeof(de)){
80101cb7:	8b 53 18             	mov    0x18(%ebx),%edx
80101cba:	31 ff                	xor    %edi,%edi
80101cbc:	8d 75 d8             	lea    -0x28(%ebp),%esi
80101cbf:	85 d2                	test   %edx,%edx
80101cc1:	74 3e                	je     80101d01 <dirlookup+0x61>
80101cc3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80101cc8:	6a 10                	push   $0x10
80101cca:	57                   	push   %edi
80101ccb:	56                   	push   %esi
80101ccc:	53                   	push   %ebx
80101ccd:	e8 8e fd ff ff       	call   80101a60 <readi>
80101cd2:	83 c4 10             	add    $0x10,%esp
80101cd5:	83 f8 10             	cmp    $0x10,%eax
80101cd8:	75 55                	jne    80101d2f <dirlookup+0x8f>
      panic("dirlink read");
    if(de.inum == 0)
80101cda:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
80101cdf:	74 18                	je     80101cf9 <dirlookup+0x59>
  return strncmp(s, t, DIRSIZ);
80101ce1:	83 ec 04             	sub    $0x4,%esp
80101ce4:	8d 45 da             	lea    -0x26(%ebp),%eax
80101ce7:	6a 0e                	push   $0xe
80101ce9:	50                   	push   %eax
80101cea:	ff 75 0c             	push   0xc(%ebp)
80101ced:	e8 ee 28 00 00       	call   801045e0 <strncmp>
      continue;
    if(namecmp(name, de.name) == 0){
80101cf2:	83 c4 10             	add    $0x10,%esp
80101cf5:	85 c0                	test   %eax,%eax
80101cf7:	74 17                	je     80101d10 <dirlookup+0x70>
  for(off = 0; off < dp->size; off += sizeof(de)){
80101cf9:	83 c7 10             	add    $0x10,%edi
80101cfc:	3b 7b 18             	cmp    0x18(%ebx),%edi
80101cff:	72 c7                	jb     80101cc8 <dirlookup+0x28>
      return iget(dp->dev, inum);
    }
  }

  return 0;
}
80101d01:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80101d04:	31 c0                	xor    %eax,%eax
}
80101d06:	5b                   	pop    %ebx
80101d07:	5e                   	pop    %esi
80101d08:	5f                   	pop    %edi
80101d09:	5d                   	pop    %ebp
80101d0a:	c3                   	ret
80101d0b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      if(poff)
80101d10:	8b 45 10             	mov    0x10(%ebp),%eax
80101d13:	85 c0                	test   %eax,%eax
80101d15:	74 05                	je     80101d1c <dirlookup+0x7c>
        *poff = off;
80101d17:	8b 45 10             	mov    0x10(%ebp),%eax
80101d1a:	89 38                	mov    %edi,(%eax)
      inum = de.inum;
80101d1c:	0f b7 55 d8          	movzwl -0x28(%ebp),%edx
      return iget(dp->dev, inum);
80101d20:	8b 03                	mov    (%ebx),%eax
80101d22:	e8 99 f5 ff ff       	call   801012c0 <iget>
}
80101d27:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101d2a:	5b                   	pop    %ebx
80101d2b:	5e                   	pop    %esi
80101d2c:	5f                   	pop    %edi
80101d2d:	5d                   	pop    %ebp
80101d2e:	c3                   	ret
      panic("dirlink read");
80101d2f:	83 ec 0c             	sub    $0xc,%esp
80101d32:	68 e1 70 10 80       	push   $0x801070e1
80101d37:	e8 24 e6 ff ff       	call   80100360 <panic>
    panic("dirlookup not DIR");
80101d3c:	83 ec 0c             	sub    $0xc,%esp
80101d3f:	68 cf 70 10 80       	push   $0x801070cf
80101d44:	e8 17 e6 ff ff       	call   80100360 <panic>
80101d49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80101d50 <namex>:
// If parent != 0, return the inode for the parent and copy the final
// path element into name, which must have room for DIRSIZ bytes.
// Must be called inside a transaction since it calls iput().
static struct inode*
namex(char *path, int nameiparent, char *name)
{
80101d50:	55                   	push   %ebp
80101d51:	89 e5                	mov    %esp,%ebp
80101d53:	57                   	push   %edi
80101d54:	89 cf                	mov    %ecx,%edi
80101d56:	56                   	push   %esi
80101d57:	53                   	push   %ebx
80101d58:	89 c3                	mov    %eax,%ebx
80101d5a:	83 ec 1c             	sub    $0x1c,%esp
  struct inode *ip, *next;

  if(*path == '/')
80101d5d:	80 38 2f             	cmpb   $0x2f,(%eax)
{
80101d60:	89 55 e0             	mov    %edx,-0x20(%ebp)
  if(*path == '/')
80101d63:	0f 84 60 01 00 00    	je     80101ec9 <namex+0x179>
    ip = iget(ROOTDEV, ROOTINO);
  else
    ip = idup(proc->cwd);
80101d69:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
  acquire(&icache.lock);
80101d6f:	83 ec 0c             	sub    $0xc,%esp
    ip = idup(proc->cwd);
80101d72:	8b 70 68             	mov    0x68(%eax),%esi
  acquire(&icache.lock);
80101d75:	68 c0 01 11 80       	push   $0x801101c0
80101d7a:	e8 e1 24 00 00       	call   80104260 <acquire>
  ip->ref++;
80101d7f:	83 46 08 01          	addl   $0x1,0x8(%esi)
  release(&icache.lock);
80101d83:	c7 04 24 c0 01 11 80 	movl   $0x801101c0,(%esp)
80101d8a:	e8 01 27 00 00       	call   80104490 <release>
80101d8f:	83 c4 10             	add    $0x10,%esp
80101d92:	eb 07                	jmp    80101d9b <namex+0x4b>
80101d94:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    path++;
80101d98:	83 c3 01             	add    $0x1,%ebx
  while(*path == '/')
80101d9b:	0f b6 03             	movzbl (%ebx),%eax
80101d9e:	3c 2f                	cmp    $0x2f,%al
80101da0:	74 f6                	je     80101d98 <namex+0x48>
  if(*path == 0)
80101da2:	84 c0                	test   %al,%al
80101da4:	0f 84 e6 00 00 00    	je     80101e90 <namex+0x140>
  while(*path != '/' && *path != 0)
80101daa:	0f b6 03             	movzbl (%ebx),%eax
80101dad:	84 c0                	test   %al,%al
80101daf:	0f 84 ec 00 00 00    	je     80101ea1 <namex+0x151>
80101db5:	89 da                	mov    %ebx,%edx
80101db7:	3c 2f                	cmp    $0x2f,%al
80101db9:	0f 84 e2 00 00 00    	je     80101ea1 <namex+0x151>
80101dbf:	90                   	nop
80101dc0:	0f b6 42 01          	movzbl 0x1(%edx),%eax
    path++;
80101dc4:	83 c2 01             	add    $0x1,%edx
  while(*path != '/' && *path != 0)
80101dc7:	3c 2f                	cmp    $0x2f,%al
80101dc9:	74 04                	je     80101dcf <namex+0x7f>
80101dcb:	84 c0                	test   %al,%al
80101dcd:	75 f1                	jne    80101dc0 <namex+0x70>
  len = path - s;
80101dcf:	89 d0                	mov    %edx,%eax
80101dd1:	29 d8                	sub    %ebx,%eax
  if(len >= DIRSIZ)
80101dd3:	83 f8 0d             	cmp    $0xd,%eax
80101dd6:	0f 8e 8c 00 00 00    	jle    80101e68 <namex+0x118>
    memmove(name, s, DIRSIZ);
80101ddc:	83 ec 04             	sub    $0x4,%esp
80101ddf:	89 55 e4             	mov    %edx,-0x1c(%ebp)
80101de2:	6a 0e                	push   $0xe
80101de4:	53                   	push   %ebx
80101de5:	57                   	push   %edi
80101de6:	e8 85 27 00 00       	call   80104570 <memmove>
80101deb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80101dee:	83 c4 10             	add    $0x10,%esp
80101df1:	89 d3                	mov    %edx,%ebx
  while(*path == '/')
80101df3:	80 3a 2f             	cmpb   $0x2f,(%edx)
80101df6:	75 10                	jne    80101e08 <namex+0xb8>
80101df8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101dff:	00 
    path++;
80101e00:	83 c3 01             	add    $0x1,%ebx
  while(*path == '/')
80101e03:	80 3b 2f             	cmpb   $0x2f,(%ebx)
80101e06:	74 f8                	je     80101e00 <namex+0xb0>

  while((path = skipelem(path, name)) != 0){
    ilock(ip);
80101e08:	83 ec 0c             	sub    $0xc,%esp
80101e0b:	56                   	push   %esi
80101e0c:	e8 3f f9 ff ff       	call   80101750 <ilock>
    if(ip->type != T_DIR){
80101e11:	83 c4 10             	add    $0x10,%esp
80101e14:	66 83 7e 10 01       	cmpw   $0x1,0x10(%esi)
80101e19:	0f 85 8a 00 00 00    	jne    80101ea9 <namex+0x159>
      iunlockput(ip);
      return 0;
    }
    if(nameiparent && *path == '\0'){
80101e1f:	8b 55 e0             	mov    -0x20(%ebp),%edx
80101e22:	85 d2                	test   %edx,%edx
80101e24:	74 09                	je     80101e2f <namex+0xdf>
80101e26:	80 3b 00             	cmpb   $0x0,(%ebx)
80101e29:	0f 84 b0 00 00 00    	je     80101edf <namex+0x18f>
      // Stop one level early.
      iunlock(ip);
      return ip;
    }
    if((next = dirlookup(ip, name, 0)) == 0){
80101e2f:	83 ec 04             	sub    $0x4,%esp
80101e32:	6a 00                	push   $0x0
80101e34:	57                   	push   %edi
80101e35:	56                   	push   %esi
80101e36:	e8 65 fe ff ff       	call   80101ca0 <dirlookup>
80101e3b:	83 c4 10             	add    $0x10,%esp
80101e3e:	85 c0                	test   %eax,%eax
80101e40:	74 67                	je     80101ea9 <namex+0x159>
  iunlock(ip);
80101e42:	83 ec 0c             	sub    $0xc,%esp
80101e45:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80101e48:	56                   	push   %esi
80101e49:	e8 12 fa ff ff       	call   80101860 <iunlock>
  iput(ip);
80101e4e:	89 34 24             	mov    %esi,(%esp)
80101e51:	e8 6a fa ff ff       	call   801018c0 <iput>
      iunlockput(ip);
      return 0;
    }
    iunlockput(ip);
    ip = next;
80101e56:	8b 75 e4             	mov    -0x1c(%ebp),%esi
  iput(ip);
80101e59:	83 c4 10             	add    $0x10,%esp
80101e5c:	e9 3a ff ff ff       	jmp    80101d9b <namex+0x4b>
80101e61:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    name[len] = 0;
80101e68:	8d 0c 07             	lea    (%edi,%eax,1),%ecx
    memmove(name, s, len);
80101e6b:	83 ec 04             	sub    $0x4,%esp
80101e6e:	89 4d dc             	mov    %ecx,-0x24(%ebp)
80101e71:	89 55 e4             	mov    %edx,-0x1c(%ebp)
80101e74:	50                   	push   %eax
80101e75:	53                   	push   %ebx
80101e76:	57                   	push   %edi
80101e77:	e8 f4 26 00 00       	call   80104570 <memmove>
    name[len] = 0;
80101e7c:	8b 4d dc             	mov    -0x24(%ebp),%ecx
80101e7f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80101e82:	83 c4 10             	add    $0x10,%esp
80101e85:	c6 01 00             	movb   $0x0,(%ecx)
80101e88:	89 d3                	mov    %edx,%ebx
80101e8a:	e9 64 ff ff ff       	jmp    80101df3 <namex+0xa3>
80101e8f:	90                   	nop
  }
  if(nameiparent){
80101e90:	8b 45 e0             	mov    -0x20(%ebp),%eax
80101e93:	85 c0                	test   %eax,%eax
80101e95:	75 5e                	jne    80101ef5 <namex+0x1a5>
    iput(ip);
    return 0;
  }
  return ip;
}
80101e97:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101e9a:	89 f0                	mov    %esi,%eax
80101e9c:	5b                   	pop    %ebx
80101e9d:	5e                   	pop    %esi
80101e9e:	5f                   	pop    %edi
80101e9f:	5d                   	pop    %ebp
80101ea0:	c3                   	ret
  while(*path != '/' && *path != 0)
80101ea1:	89 f9                	mov    %edi,%ecx
80101ea3:	89 da                	mov    %ebx,%edx
80101ea5:	31 c0                	xor    %eax,%eax
80101ea7:	eb c2                	jmp    80101e6b <namex+0x11b>
  iunlock(ip);
80101ea9:	83 ec 0c             	sub    $0xc,%esp
80101eac:	56                   	push   %esi
80101ead:	e8 ae f9 ff ff       	call   80101860 <iunlock>
  iput(ip);
80101eb2:	89 34 24             	mov    %esi,(%esp)
      return 0;
80101eb5:	31 f6                	xor    %esi,%esi
  iput(ip);
80101eb7:	e8 04 fa ff ff       	call   801018c0 <iput>
      return 0;
80101ebc:	83 c4 10             	add    $0x10,%esp
}
80101ebf:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101ec2:	89 f0                	mov    %esi,%eax
80101ec4:	5b                   	pop    %ebx
80101ec5:	5e                   	pop    %esi
80101ec6:	5f                   	pop    %edi
80101ec7:	5d                   	pop    %ebp
80101ec8:	c3                   	ret
    ip = iget(ROOTDEV, ROOTINO);
80101ec9:	ba 01 00 00 00       	mov    $0x1,%edx
80101ece:	b8 01 00 00 00       	mov    $0x1,%eax
80101ed3:	e8 e8 f3 ff ff       	call   801012c0 <iget>
80101ed8:	89 c6                	mov    %eax,%esi
80101eda:	e9 bc fe ff ff       	jmp    80101d9b <namex+0x4b>
      iunlock(ip);
80101edf:	83 ec 0c             	sub    $0xc,%esp
80101ee2:	56                   	push   %esi
80101ee3:	e8 78 f9 ff ff       	call   80101860 <iunlock>
      return ip;
80101ee8:	83 c4 10             	add    $0x10,%esp
}
80101eeb:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101eee:	89 f0                	mov    %esi,%eax
80101ef0:	5b                   	pop    %ebx
80101ef1:	5e                   	pop    %esi
80101ef2:	5f                   	pop    %edi
80101ef3:	5d                   	pop    %ebp
80101ef4:	c3                   	ret
    iput(ip);
80101ef5:	83 ec 0c             	sub    $0xc,%esp
80101ef8:	56                   	push   %esi
      return 0;
80101ef9:	31 f6                	xor    %esi,%esi
    iput(ip);
80101efb:	e8 c0 f9 ff ff       	call   801018c0 <iput>
    return 0;
80101f00:	83 c4 10             	add    $0x10,%esp
80101f03:	eb ba                	jmp    80101ebf <namex+0x16f>
80101f05:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101f0c:	00 
80101f0d:	8d 76 00             	lea    0x0(%esi),%esi

80101f10 <dirlink>:
{
80101f10:	55                   	push   %ebp
80101f11:	89 e5                	mov    %esp,%ebp
80101f13:	57                   	push   %edi
80101f14:	56                   	push   %esi
80101f15:	53                   	push   %ebx
80101f16:	83 ec 20             	sub    $0x20,%esp
80101f19:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if((ip = dirlookup(dp, name, 0)) != 0){
80101f1c:	6a 00                	push   $0x0
80101f1e:	ff 75 0c             	push   0xc(%ebp)
80101f21:	53                   	push   %ebx
80101f22:	e8 79 fd ff ff       	call   80101ca0 <dirlookup>
80101f27:	83 c4 10             	add    $0x10,%esp
80101f2a:	85 c0                	test   %eax,%eax
80101f2c:	75 67                	jne    80101f95 <dirlink+0x85>
  for(off = 0; off < dp->size; off += sizeof(de)){
80101f2e:	8b 7b 18             	mov    0x18(%ebx),%edi
80101f31:	8d 75 d8             	lea    -0x28(%ebp),%esi
80101f34:	85 ff                	test   %edi,%edi
80101f36:	74 29                	je     80101f61 <dirlink+0x51>
80101f38:	31 ff                	xor    %edi,%edi
80101f3a:	8d 75 d8             	lea    -0x28(%ebp),%esi
80101f3d:	eb 09                	jmp    80101f48 <dirlink+0x38>
80101f3f:	90                   	nop
80101f40:	83 c7 10             	add    $0x10,%edi
80101f43:	3b 7b 18             	cmp    0x18(%ebx),%edi
80101f46:	73 19                	jae    80101f61 <dirlink+0x51>
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80101f48:	6a 10                	push   $0x10
80101f4a:	57                   	push   %edi
80101f4b:	56                   	push   %esi
80101f4c:	53                   	push   %ebx
80101f4d:	e8 0e fb ff ff       	call   80101a60 <readi>
80101f52:	83 c4 10             	add    $0x10,%esp
80101f55:	83 f8 10             	cmp    $0x10,%eax
80101f58:	75 4e                	jne    80101fa8 <dirlink+0x98>
    if(de.inum == 0)
80101f5a:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
80101f5f:	75 df                	jne    80101f40 <dirlink+0x30>
  strncpy(de.name, name, DIRSIZ);
80101f61:	83 ec 04             	sub    $0x4,%esp
80101f64:	8d 45 da             	lea    -0x26(%ebp),%eax
80101f67:	6a 0e                	push   $0xe
80101f69:	ff 75 0c             	push   0xc(%ebp)
80101f6c:	50                   	push   %eax
80101f6d:	e8 be 26 00 00       	call   80104630 <strncpy>
  de.inum = inum;
80101f72:	8b 45 10             	mov    0x10(%ebp),%eax
80101f75:	66 89 45 d8          	mov    %ax,-0x28(%ebp)
  if(writei(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80101f79:	6a 10                	push   $0x10
80101f7b:	57                   	push   %edi
80101f7c:	56                   	push   %esi
80101f7d:	53                   	push   %ebx
80101f7e:	e8 dd fb ff ff       	call   80101b60 <writei>
80101f83:	83 c4 20             	add    $0x20,%esp
80101f86:	83 f8 10             	cmp    $0x10,%eax
80101f89:	75 2a                	jne    80101fb5 <dirlink+0xa5>
  return 0;
80101f8b:	31 c0                	xor    %eax,%eax
}
80101f8d:	8d 65 f4             	lea    -0xc(%ebp),%esp
80101f90:	5b                   	pop    %ebx
80101f91:	5e                   	pop    %esi
80101f92:	5f                   	pop    %edi
80101f93:	5d                   	pop    %ebp
80101f94:	c3                   	ret
    iput(ip);
80101f95:	83 ec 0c             	sub    $0xc,%esp
80101f98:	50                   	push   %eax
80101f99:	e8 22 f9 ff ff       	call   801018c0 <iput>
    return -1;
80101f9e:	83 c4 10             	add    $0x10,%esp
80101fa1:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80101fa6:	eb e5                	jmp    80101f8d <dirlink+0x7d>
      panic("dirlink read");
80101fa8:	83 ec 0c             	sub    $0xc,%esp
80101fab:	68 e1 70 10 80       	push   $0x801070e1
80101fb0:	e8 ab e3 ff ff       	call   80100360 <panic>
    panic("dirlink");
80101fb5:	83 ec 0c             	sub    $0xc,%esp
80101fb8:	68 2c 73 10 80       	push   $0x8010732c
80101fbd:	e8 9e e3 ff ff       	call   80100360 <panic>
80101fc2:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101fc9:	00 
80101fca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80101fd0 <namei>:

struct inode*
namei(char *path)
{
80101fd0:	55                   	push   %ebp
  char name[DIRSIZ];
  return namex(path, 0, name);
80101fd1:	31 d2                	xor    %edx,%edx
{
80101fd3:	89 e5                	mov    %esp,%ebp
80101fd5:	83 ec 18             	sub    $0x18,%esp
  return namex(path, 0, name);
80101fd8:	8b 45 08             	mov    0x8(%ebp),%eax
80101fdb:	8d 4d ea             	lea    -0x16(%ebp),%ecx
80101fde:	e8 6d fd ff ff       	call   80101d50 <namex>
}
80101fe3:	c9                   	leave
80101fe4:	c3                   	ret
80101fe5:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80101fec:	00 
80101fed:	8d 76 00             	lea    0x0(%esi),%esi

80101ff0 <nameiparent>:

struct inode*
nameiparent(char *path, char *name)
{
80101ff0:	55                   	push   %ebp
  return namex(path, 1, name);
80101ff1:	ba 01 00 00 00       	mov    $0x1,%edx
{
80101ff6:	89 e5                	mov    %esp,%ebp
  return namex(path, 1, name);
80101ff8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80101ffb:	8b 45 08             	mov    0x8(%ebp),%eax
}
80101ffe:	5d                   	pop    %ebp
  return namex(path, 1, name);
80101fff:	e9 4c fd ff ff       	jmp    80101d50 <namex>
80102004:	66 90                	xchg   %ax,%ax
80102006:	66 90                	xchg   %ax,%ax
80102008:	66 90                	xchg   %ax,%ax
8010200a:	66 90                	xchg   %ax,%ax
8010200c:	66 90                	xchg   %ax,%ax
8010200e:	66 90                	xchg   %ax,%ax

80102010 <idestart>:
}

// Start the request for b.  Caller must hold idelock.
static void
idestart(struct buf *b)
{
80102010:	55                   	push   %ebp
80102011:	89 e5                	mov    %esp,%ebp
80102013:	57                   	push   %edi
80102014:	56                   	push   %esi
80102015:	53                   	push   %ebx
80102016:	83 ec 0c             	sub    $0xc,%esp
  if(b == 0)
80102019:	85 c0                	test   %eax,%eax
8010201b:	0f 84 b4 00 00 00    	je     801020d5 <idestart+0xc5>
    panic("idestart");
  if(b->blockno >= FSSIZE)
80102021:	8b 70 08             	mov    0x8(%eax),%esi
80102024:	89 c3                	mov    %eax,%ebx
80102026:	81 fe e7 03 00 00    	cmp    $0x3e7,%esi
8010202c:	0f 87 96 00 00 00    	ja     801020c8 <idestart+0xb8>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102032:	b9 f7 01 00 00       	mov    $0x1f7,%ecx
80102037:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010203e:	00 
8010203f:	90                   	nop
80102040:	89 ca                	mov    %ecx,%edx
80102042:	ec                   	in     (%dx),%al
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
80102043:	83 e0 c0             	and    $0xffffffc0,%eax
80102046:	3c 40                	cmp    $0x40,%al
80102048:	75 f6                	jne    80102040 <idestart+0x30>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010204a:	31 ff                	xor    %edi,%edi
8010204c:	ba f6 03 00 00       	mov    $0x3f6,%edx
80102051:	89 f8                	mov    %edi,%eax
80102053:	ee                   	out    %al,(%dx)
80102054:	b8 01 00 00 00       	mov    $0x1,%eax
80102059:	ba f2 01 00 00       	mov    $0x1f2,%edx
8010205e:	ee                   	out    %al,(%dx)
8010205f:	ba f3 01 00 00       	mov    $0x1f3,%edx
80102064:	89 f0                	mov    %esi,%eax
80102066:	ee                   	out    %al,(%dx)

  idewait(0);
  outb(0x3f6, 0);  // generate interrupt
  outb(0x1f2, sector_per_block);  // number of sectors
  outb(0x1f3, sector & 0xff);
  outb(0x1f4, (sector >> 8) & 0xff);
80102067:	89 f0                	mov    %esi,%eax
80102069:	ba f4 01 00 00       	mov    $0x1f4,%edx
8010206e:	c1 f8 08             	sar    $0x8,%eax
80102071:	ee                   	out    %al,(%dx)
80102072:	ba f5 01 00 00       	mov    $0x1f5,%edx
80102077:	89 f8                	mov    %edi,%eax
80102079:	ee                   	out    %al,(%dx)
  outb(0x1f5, (sector >> 16) & 0xff);
  outb(0x1f6, 0xe0 | ((b->dev&1)<<4) | ((sector>>24)&0x0f));
8010207a:	0f b6 43 04          	movzbl 0x4(%ebx),%eax
8010207e:	ba f6 01 00 00       	mov    $0x1f6,%edx
80102083:	c1 e0 04             	shl    $0x4,%eax
80102086:	83 e0 10             	and    $0x10,%eax
80102089:	83 c8 e0             	or     $0xffffffe0,%eax
8010208c:	ee                   	out    %al,(%dx)
  if(b->flags & B_DIRTY){
8010208d:	f6 03 04             	testb  $0x4,(%ebx)
80102090:	75 16                	jne    801020a8 <idestart+0x98>
80102092:	b8 20 00 00 00       	mov    $0x20,%eax
80102097:	89 ca                	mov    %ecx,%edx
80102099:	ee                   	out    %al,(%dx)
    outb(0x1f7, write_cmd);
    outsl(0x1f0, b->data, BSIZE/4);
  } else {
    outb(0x1f7, read_cmd);
  }
}
8010209a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010209d:	5b                   	pop    %ebx
8010209e:	5e                   	pop    %esi
8010209f:	5f                   	pop    %edi
801020a0:	5d                   	pop    %ebp
801020a1:	c3                   	ret
801020a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801020a8:	b8 30 00 00 00       	mov    $0x30,%eax
801020ad:	89 ca                	mov    %ecx,%edx
801020af:	ee                   	out    %al,(%dx)
  asm volatile("cld; rep outsl" :
801020b0:	b9 80 00 00 00       	mov    $0x80,%ecx
    outsl(0x1f0, b->data, BSIZE/4);
801020b5:	8d 73 18             	lea    0x18(%ebx),%esi
801020b8:	ba f0 01 00 00       	mov    $0x1f0,%edx
801020bd:	fc                   	cld
801020be:	f3 6f                	rep outsl %ds:(%esi),(%dx)
}
801020c0:	8d 65 f4             	lea    -0xc(%ebp),%esp
801020c3:	5b                   	pop    %ebx
801020c4:	5e                   	pop    %esi
801020c5:	5f                   	pop    %edi
801020c6:	5d                   	pop    %ebp
801020c7:	c3                   	ret
    panic("incorrect blockno");
801020c8:	83 ec 0c             	sub    $0xc,%esp
801020cb:	68 f7 70 10 80       	push   $0x801070f7
801020d0:	e8 8b e2 ff ff       	call   80100360 <panic>
    panic("idestart");
801020d5:	83 ec 0c             	sub    $0xc,%esp
801020d8:	68 ee 70 10 80       	push   $0x801070ee
801020dd:	e8 7e e2 ff ff       	call   80100360 <panic>
801020e2:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801020e9:	00 
801020ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801020f0 <ideinit>:
{
801020f0:	55                   	push   %ebp
801020f1:	89 e5                	mov    %esp,%ebp
801020f3:	83 ec 10             	sub    $0x10,%esp
  initlock(&idelock, "ide");
801020f6:	68 09 71 10 80       	push   $0x80107109
801020fb:	68 80 a5 10 80       	push   $0x8010a580
80102100:	e8 3b 21 00 00       	call   80104240 <initlock>
  picenable(IRQ_IDE);
80102105:	c7 04 24 0e 00 00 00 	movl   $0xe,(%esp)
8010210c:	e8 0f 13 00 00       	call   80103420 <picenable>
  ioapicenable(IRQ_IDE, ncpu - 1);
80102111:	58                   	pop    %eax
80102112:	a1 c0 18 11 80       	mov    0x801118c0,%eax
80102117:	5a                   	pop    %edx
80102118:	83 e8 01             	sub    $0x1,%eax
8010211b:	50                   	push   %eax
8010211c:	6a 0e                	push   $0xe
8010211e:	e8 cd 02 00 00       	call   801023f0 <ioapicenable>
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
80102123:	83 c4 10             	add    $0x10,%esp
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102126:	b9 f7 01 00 00       	mov    $0x1f7,%ecx
8010212b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102130:	89 ca                	mov    %ecx,%edx
80102132:	ec                   	in     (%dx),%al
80102133:	83 e0 c0             	and    $0xffffffc0,%eax
80102136:	3c 40                	cmp    $0x40,%al
80102138:	75 f6                	jne    80102130 <ideinit+0x40>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010213a:	b8 f0 ff ff ff       	mov    $0xfffffff0,%eax
8010213f:	ba f6 01 00 00       	mov    $0x1f6,%edx
80102144:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102145:	89 ca                	mov    %ecx,%edx
80102147:	ec                   	in     (%dx),%al
    if(inb(0x1f7) != 0){
80102148:	84 c0                	test   %al,%al
8010214a:	75 1e                	jne    8010216a <ideinit+0x7a>
8010214c:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
80102151:	ba f7 01 00 00       	mov    $0x1f7,%edx
80102156:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010215d:	00 
8010215e:	66 90                	xchg   %ax,%ax
  for(i=0; i<1000; i++){
80102160:	83 e9 01             	sub    $0x1,%ecx
80102163:	74 0f                	je     80102174 <ideinit+0x84>
80102165:	ec                   	in     (%dx),%al
    if(inb(0x1f7) != 0){
80102166:	84 c0                	test   %al,%al
80102168:	74 f6                	je     80102160 <ideinit+0x70>
      havedisk1 = 1;
8010216a:	c7 05 60 a5 10 80 01 	movl   $0x1,0x8010a560
80102171:	00 00 00 
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102174:	b8 e0 ff ff ff       	mov    $0xffffffe0,%eax
80102179:	ba f6 01 00 00       	mov    $0x1f6,%edx
8010217e:	ee                   	out    %al,(%dx)
}
8010217f:	c9                   	leave
80102180:	c3                   	ret
80102181:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102188:	00 
80102189:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80102190 <ideintr>:

// Interrupt handler.
void
ideintr(void)
{
80102190:	55                   	push   %ebp
80102191:	89 e5                	mov    %esp,%ebp
80102193:	57                   	push   %edi
80102194:	56                   	push   %esi
80102195:	53                   	push   %ebx
80102196:	83 ec 18             	sub    $0x18,%esp
  struct buf *b;

  // First queued buffer is the active request.
  acquire(&idelock);
80102199:	68 80 a5 10 80       	push   $0x8010a580
8010219e:	e8 bd 20 00 00       	call   80104260 <acquire>
  if((b = idequeue) == 0){
801021a3:	8b 1d 64 a5 10 80    	mov    0x8010a564,%ebx
801021a9:	83 c4 10             	add    $0x10,%esp
801021ac:	85 db                	test   %ebx,%ebx
801021ae:	74 63                	je     80102213 <ideintr+0x83>
    release(&idelock);
    // cprintf("spurious IDE interrupt\n");
    return;
  }
  idequeue = b->qnext;
801021b0:	8b 43 14             	mov    0x14(%ebx),%eax
801021b3:	a3 64 a5 10 80       	mov    %eax,0x8010a564

  // Read data if needed.
  if(!(b->flags & B_DIRTY) && idewait(1) >= 0)
801021b8:	8b 33                	mov    (%ebx),%esi
801021ba:	f7 c6 04 00 00 00    	test   $0x4,%esi
801021c0:	75 2f                	jne    801021f1 <ideintr+0x61>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801021c2:	ba f7 01 00 00       	mov    $0x1f7,%edx
801021c7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801021ce:	00 
801021cf:	90                   	nop
801021d0:	ec                   	in     (%dx),%al
  while(((r = inb(0x1f7)) & (IDE_BSY|IDE_DRDY)) != IDE_DRDY)
801021d1:	89 c1                	mov    %eax,%ecx
801021d3:	83 e1 c0             	and    $0xffffffc0,%ecx
801021d6:	80 f9 40             	cmp    $0x40,%cl
801021d9:	75 f5                	jne    801021d0 <ideintr+0x40>
  if(checkerr && (r & (IDE_DF|IDE_ERR)) != 0)
801021db:	a8 21                	test   $0x21,%al
801021dd:	75 12                	jne    801021f1 <ideintr+0x61>
    insl(0x1f0, b->data, BSIZE/4);
801021df:	8d 7b 18             	lea    0x18(%ebx),%edi
  asm volatile("cld; rep insl" :
801021e2:	b9 80 00 00 00       	mov    $0x80,%ecx
801021e7:	ba f0 01 00 00       	mov    $0x1f0,%edx
801021ec:	fc                   	cld
801021ed:	f3 6d                	rep insl (%dx),%es:(%edi)

  // Wake process waiting for this buf.
  b->flags |= B_VALID;
801021ef:	8b 33                	mov    (%ebx),%esi
  b->flags &= ~B_DIRTY;
801021f1:	83 e6 fb             	and    $0xfffffffb,%esi
  wakeup(b);
801021f4:	83 ec 0c             	sub    $0xc,%esp
  b->flags &= ~B_DIRTY;
801021f7:	83 ce 02             	or     $0x2,%esi
801021fa:	89 33                	mov    %esi,(%ebx)
  wakeup(b);
801021fc:	53                   	push   %ebx
801021fd:	e8 9e 1e 00 00       	call   801040a0 <wakeup>

  // Start disk on next buf in queue.
  if(idequeue != 0)
80102202:	a1 64 a5 10 80       	mov    0x8010a564,%eax
80102207:	83 c4 10             	add    $0x10,%esp
8010220a:	85 c0                	test   %eax,%eax
8010220c:	74 05                	je     80102213 <ideintr+0x83>
    idestart(idequeue);
8010220e:	e8 fd fd ff ff       	call   80102010 <idestart>
    release(&idelock);
80102213:	83 ec 0c             	sub    $0xc,%esp
80102216:	68 80 a5 10 80       	push   $0x8010a580
8010221b:	e8 70 22 00 00       	call   80104490 <release>

  release(&idelock);
}
80102220:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102223:	5b                   	pop    %ebx
80102224:	5e                   	pop    %esi
80102225:	5f                   	pop    %edi
80102226:	5d                   	pop    %ebp
80102227:	c3                   	ret
80102228:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010222f:	00 

80102230 <iderw>:
// Sync buf with disk.
// If B_DIRTY is set, write buf to disk, clear B_DIRTY, set B_VALID.
// Else if B_VALID is not set, read buf from disk, set B_VALID.
void
iderw(struct buf *b)
{
80102230:	55                   	push   %ebp
80102231:	89 e5                	mov    %esp,%ebp
80102233:	53                   	push   %ebx
80102234:	83 ec 04             	sub    $0x4,%esp
80102237:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct buf **pp;

  if(!(b->flags & B_BUSY))
8010223a:	8b 03                	mov    (%ebx),%eax
8010223c:	a8 01                	test   $0x1,%al
8010223e:	0f 84 cd 00 00 00    	je     80102311 <iderw+0xe1>
    panic("iderw: buf not busy");
  if((b->flags & (B_VALID|B_DIRTY)) == B_VALID)
80102244:	83 e0 06             	and    $0x6,%eax
80102247:	83 f8 02             	cmp    $0x2,%eax
8010224a:	0f 84 b4 00 00 00    	je     80102304 <iderw+0xd4>
    panic("iderw: nothing to do");
  if(b->dev != 0 && !havedisk1)
80102250:	8b 53 04             	mov    0x4(%ebx),%edx
80102253:	85 d2                	test   %edx,%edx
80102255:	74 0d                	je     80102264 <iderw+0x34>
80102257:	a1 60 a5 10 80       	mov    0x8010a560,%eax
8010225c:	85 c0                	test   %eax,%eax
8010225e:	0f 84 93 00 00 00    	je     801022f7 <iderw+0xc7>
    panic("iderw: ide disk 1 not present");

  acquire(&idelock);  //DOC:acquire-lock
80102264:	83 ec 0c             	sub    $0xc,%esp
80102267:	68 80 a5 10 80       	push   $0x8010a580
8010226c:	e8 ef 1f 00 00       	call   80104260 <acquire>

  // Append b to idequeue.
  b->qnext = 0;
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
80102271:	a1 64 a5 10 80       	mov    0x8010a564,%eax
  b->qnext = 0;
80102276:	c7 43 14 00 00 00 00 	movl   $0x0,0x14(%ebx)
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
8010227d:	83 c4 10             	add    $0x10,%esp
80102280:	85 c0                	test   %eax,%eax
80102282:	74 6c                	je     801022f0 <iderw+0xc0>
80102284:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80102288:	89 c2                	mov    %eax,%edx
8010228a:	8b 40 14             	mov    0x14(%eax),%eax
8010228d:	85 c0                	test   %eax,%eax
8010228f:	75 f7                	jne    80102288 <iderw+0x58>
80102291:	83 c2 14             	add    $0x14,%edx
    ;
  *pp = b;
80102294:	89 1a                	mov    %ebx,(%edx)

  // Start disk if necessary.
  if(idequeue == b)
80102296:	39 1d 64 a5 10 80    	cmp    %ebx,0x8010a564
8010229c:	74 42                	je     801022e0 <iderw+0xb0>
    idestart(b);

  // Wait for request to finish.
  while((b->flags & (B_VALID|B_DIRTY)) != B_VALID){
8010229e:	8b 03                	mov    (%ebx),%eax
801022a0:	83 e0 06             	and    $0x6,%eax
801022a3:	83 f8 02             	cmp    $0x2,%eax
801022a6:	74 23                	je     801022cb <iderw+0x9b>
801022a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801022af:	00 
    sleep(b, &idelock);
801022b0:	83 ec 08             	sub    $0x8,%esp
801022b3:	68 80 a5 10 80       	push   $0x8010a580
801022b8:	53                   	push   %ebx
801022b9:	e8 22 1d 00 00       	call   80103fe0 <sleep>
  while((b->flags & (B_VALID|B_DIRTY)) != B_VALID){
801022be:	8b 03                	mov    (%ebx),%eax
801022c0:	83 c4 10             	add    $0x10,%esp
801022c3:	83 e0 06             	and    $0x6,%eax
801022c6:	83 f8 02             	cmp    $0x2,%eax
801022c9:	75 e5                	jne    801022b0 <iderw+0x80>
  }

  release(&idelock);
801022cb:	c7 45 08 80 a5 10 80 	movl   $0x8010a580,0x8(%ebp)
}
801022d2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801022d5:	c9                   	leave
  release(&idelock);
801022d6:	e9 b5 21 00 00       	jmp    80104490 <release>
801022db:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    idestart(b);
801022e0:	89 d8                	mov    %ebx,%eax
801022e2:	e8 29 fd ff ff       	call   80102010 <idestart>
801022e7:	eb b5                	jmp    8010229e <iderw+0x6e>
801022e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  for(pp=&idequeue; *pp; pp=&(*pp)->qnext)  //DOC:insert-queue
801022f0:	ba 64 a5 10 80       	mov    $0x8010a564,%edx
801022f5:	eb 9d                	jmp    80102294 <iderw+0x64>
    panic("iderw: ide disk 1 not present");
801022f7:	83 ec 0c             	sub    $0xc,%esp
801022fa:	68 36 71 10 80       	push   $0x80107136
801022ff:	e8 5c e0 ff ff       	call   80100360 <panic>
    panic("iderw: nothing to do");
80102304:	83 ec 0c             	sub    $0xc,%esp
80102307:	68 21 71 10 80       	push   $0x80107121
8010230c:	e8 4f e0 ff ff       	call   80100360 <panic>
    panic("iderw: buf not busy");
80102311:	83 ec 0c             	sub    $0xc,%esp
80102314:	68 0d 71 10 80       	push   $0x8010710d
80102319:	e8 42 e0 ff ff       	call   80100360 <panic>
8010231e:	66 90                	xchg   %ax,%ax

80102320 <ioapicinit>:
void
ioapicinit(void)
{
  int i, id, maxintr;

  if(!ismp)
80102320:	a1 c4 12 11 80       	mov    0x801112c4,%eax
80102325:	85 c0                	test   %eax,%eax
80102327:	0f 84 b3 00 00 00    	je     801023e0 <ioapicinit+0xc0>
{
8010232d:	55                   	push   %ebp
8010232e:	89 e5                	mov    %esp,%ebp
80102330:	56                   	push   %esi
80102331:	53                   	push   %ebx
    return;

  ioapic = (volatile struct ioapic*)IOAPIC;
80102332:	c7 05 94 11 11 80 00 	movl   $0xfec00000,0x80111194
80102339:	00 c0 fe 
  ioapic->reg = reg;
8010233c:	c7 05 00 00 c0 fe 01 	movl   $0x1,0xfec00000
80102343:	00 00 00 
  return ioapic->data;
80102346:	8b 15 94 11 11 80    	mov    0x80111194,%edx
8010234c:	8b 72 10             	mov    0x10(%edx),%esi
  ioapic->reg = reg;
8010234f:	c7 02 00 00 00 00    	movl   $0x0,(%edx)
  return ioapic->data;
80102355:	8b 1d 94 11 11 80    	mov    0x80111194,%ebx
  maxintr = (ioapicread(REG_VER) >> 16) & 0xFF;
  id = ioapicread(REG_ID) >> 24;
  if(id != ioapicid)
8010235b:	0f b6 15 c0 12 11 80 	movzbl 0x801112c0,%edx
  maxintr = (ioapicread(REG_VER) >> 16) & 0xFF;
80102362:	c1 ee 10             	shr    $0x10,%esi
80102365:	89 f0                	mov    %esi,%eax
80102367:	0f b6 f0             	movzbl %al,%esi
  return ioapic->data;
8010236a:	8b 43 10             	mov    0x10(%ebx),%eax
  id = ioapicread(REG_ID) >> 24;
8010236d:	c1 e8 18             	shr    $0x18,%eax
  if(id != ioapicid)
80102370:	39 c2                	cmp    %eax,%edx
80102372:	75 4c                	jne    801023c0 <ioapicinit+0xa0>
{
80102374:	ba 10 00 00 00       	mov    $0x10,%edx
80102379:	31 c0                	xor    %eax,%eax
8010237b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  ioapic->reg = reg;
80102380:	89 13                	mov    %edx,(%ebx)
80102382:	8d 48 20             	lea    0x20(%eax),%ecx
  ioapic->data = data;
80102385:	8b 1d 94 11 11 80    	mov    0x80111194,%ebx
    cprintf("ioapicinit: id isn't equal to ioapicid; not a MP\n");

  // Mark all interrupts edge-triggered, active high, disabled,
  // and not routed to any CPUs.
  for(i = 0; i <= maxintr; i++){
8010238b:	83 c0 01             	add    $0x1,%eax
8010238e:	81 c9 00 00 01 00    	or     $0x10000,%ecx
  ioapic->data = data;
80102394:	89 4b 10             	mov    %ecx,0x10(%ebx)
  ioapic->reg = reg;
80102397:	8d 4a 01             	lea    0x1(%edx),%ecx
  for(i = 0; i <= maxintr; i++){
8010239a:	83 c2 02             	add    $0x2,%edx
  ioapic->reg = reg;
8010239d:	89 0b                	mov    %ecx,(%ebx)
  ioapic->data = data;
8010239f:	8b 1d 94 11 11 80    	mov    0x80111194,%ebx
801023a5:	c7 43 10 00 00 00 00 	movl   $0x0,0x10(%ebx)
  for(i = 0; i <= maxintr; i++){
801023ac:	39 c6                	cmp    %eax,%esi
801023ae:	7d d0                	jge    80102380 <ioapicinit+0x60>
    ioapicwrite(REG_TABLE+2*i, INT_DISABLED | (T_IRQ0 + i));
    ioapicwrite(REG_TABLE+2*i+1, 0);
  }
}
801023b0:	8d 65 f8             	lea    -0x8(%ebp),%esp
801023b3:	5b                   	pop    %ebx
801023b4:	5e                   	pop    %esi
801023b5:	5d                   	pop    %ebp
801023b6:	c3                   	ret
801023b7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801023be:	00 
801023bf:	90                   	nop
    cprintf("ioapicinit: id isn't equal to ioapicid; not a MP\n");
801023c0:	83 ec 0c             	sub    $0xc,%esp
801023c3:	68 c0 74 10 80       	push   $0x801074c0
801023c8:	e8 c3 e2 ff ff       	call   80100690 <cprintf>
  ioapic->reg = reg;
801023cd:	8b 1d 94 11 11 80    	mov    0x80111194,%ebx
801023d3:	83 c4 10             	add    $0x10,%esp
801023d6:	eb 9c                	jmp    80102374 <ioapicinit+0x54>
801023d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801023df:	00 
801023e0:	c3                   	ret
801023e1:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801023e8:	00 
801023e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

801023f0 <ioapicenable>:

void
ioapicenable(int irq, int cpunum)
{
801023f0:	55                   	push   %ebp
  if(!ismp)
801023f1:	8b 15 c4 12 11 80    	mov    0x801112c4,%edx
{
801023f7:	89 e5                	mov    %esp,%ebp
801023f9:	8b 45 08             	mov    0x8(%ebp),%eax
  if(!ismp)
801023fc:	85 d2                	test   %edx,%edx
801023fe:	74 2b                	je     8010242b <ioapicenable+0x3b>
  ioapic->reg = reg;
80102400:	8b 0d 94 11 11 80    	mov    0x80111194,%ecx
    return;

  // Mark interrupt edge-triggered, active high,
  // enabled, and routed to the given cpunum,
  // which happens to be that cpu's APIC ID.
  ioapicwrite(REG_TABLE+2*irq, T_IRQ0 + irq);
80102406:	8d 50 20             	lea    0x20(%eax),%edx
80102409:	8d 44 00 10          	lea    0x10(%eax,%eax,1),%eax
  ioapic->reg = reg;
8010240d:	89 01                	mov    %eax,(%ecx)
  ioapic->data = data;
8010240f:	8b 0d 94 11 11 80    	mov    0x80111194,%ecx
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
80102415:	83 c0 01             	add    $0x1,%eax
  ioapic->data = data;
80102418:	89 51 10             	mov    %edx,0x10(%ecx)
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
8010241b:	8b 55 0c             	mov    0xc(%ebp),%edx
  ioapic->reg = reg;
8010241e:	89 01                	mov    %eax,(%ecx)
  ioapic->data = data;
80102420:	a1 94 11 11 80       	mov    0x80111194,%eax
  ioapicwrite(REG_TABLE+2*irq+1, cpunum << 24);
80102425:	c1 e2 18             	shl    $0x18,%edx
  ioapic->data = data;
80102428:	89 50 10             	mov    %edx,0x10(%eax)
}
8010242b:	5d                   	pop    %ebp
8010242c:	c3                   	ret
8010242d:	66 90                	xchg   %ax,%ax
8010242f:	90                   	nop

80102430 <kfree>:
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(char *v)
{
80102430:	55                   	push   %ebp
80102431:	89 e5                	mov    %esp,%ebp
80102433:	53                   	push   %ebx
80102434:	83 ec 04             	sub    $0x4,%esp
80102437:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct run *r;

  if((uint)v % PGSIZE || v < end || V2P(v) >= PHYSTOP)
8010243a:	f7 c3 ff 0f 00 00    	test   $0xfff,%ebx
80102440:	75 76                	jne    801024b8 <kfree+0x88>
80102442:	81 fb 68 40 11 80    	cmp    $0x80114068,%ebx
80102448:	72 6e                	jb     801024b8 <kfree+0x88>
8010244a:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
80102450:	3d ff ff ff 0d       	cmp    $0xdffffff,%eax
80102455:	77 61                	ja     801024b8 <kfree+0x88>
    panic("kfree");

  // Fill with junk to catch dangling refs.
  memset(v, 1, PGSIZE);
80102457:	83 ec 04             	sub    $0x4,%esp
8010245a:	68 00 10 00 00       	push   $0x1000
8010245f:	6a 01                	push   $0x1
80102461:	53                   	push   %ebx
80102462:	e8 79 20 00 00       	call   801044e0 <memset>

  if(kmem.use_lock)
80102467:	8b 15 d4 11 11 80    	mov    0x801111d4,%edx
8010246d:	83 c4 10             	add    $0x10,%esp
80102470:	85 d2                	test   %edx,%edx
80102472:	75 1c                	jne    80102490 <kfree+0x60>
    acquire(&kmem.lock);
  r = (struct run*)v;
  r->next = kmem.freelist;
80102474:	a1 d8 11 11 80       	mov    0x801111d8,%eax
80102479:	89 03                	mov    %eax,(%ebx)
  kmem.freelist = r;
  if(kmem.use_lock)
8010247b:	a1 d4 11 11 80       	mov    0x801111d4,%eax
  kmem.freelist = r;
80102480:	89 1d d8 11 11 80    	mov    %ebx,0x801111d8
  if(kmem.use_lock)
80102486:	85 c0                	test   %eax,%eax
80102488:	75 1e                	jne    801024a8 <kfree+0x78>
    release(&kmem.lock);
}
8010248a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
8010248d:	c9                   	leave
8010248e:	c3                   	ret
8010248f:	90                   	nop
    acquire(&kmem.lock);
80102490:	83 ec 0c             	sub    $0xc,%esp
80102493:	68 a0 11 11 80       	push   $0x801111a0
80102498:	e8 c3 1d 00 00       	call   80104260 <acquire>
8010249d:	83 c4 10             	add    $0x10,%esp
801024a0:	eb d2                	jmp    80102474 <kfree+0x44>
801024a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    release(&kmem.lock);
801024a8:	c7 45 08 a0 11 11 80 	movl   $0x801111a0,0x8(%ebp)
}
801024af:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801024b2:	c9                   	leave
    release(&kmem.lock);
801024b3:	e9 d8 1f 00 00       	jmp    80104490 <release>
    panic("kfree");
801024b8:	83 ec 0c             	sub    $0xc,%esp
801024bb:	68 54 71 10 80       	push   $0x80107154
801024c0:	e8 9b de ff ff       	call   80100360 <panic>
801024c5:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801024cc:	00 
801024cd:	8d 76 00             	lea    0x0(%esi),%esi

801024d0 <freerange>:
{
801024d0:	55                   	push   %ebp
801024d1:	89 e5                	mov    %esp,%ebp
801024d3:	56                   	push   %esi
801024d4:	53                   	push   %ebx
  p = (char*)PGROUNDUP((uint)vstart);
801024d5:	8b 45 08             	mov    0x8(%ebp),%eax
{
801024d8:	8b 75 0c             	mov    0xc(%ebp),%esi
  p = (char*)PGROUNDUP((uint)vstart);
801024db:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
801024e1:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
801024e7:	81 c3 00 10 00 00    	add    $0x1000,%ebx
801024ed:	39 de                	cmp    %ebx,%esi
801024ef:	72 23                	jb     80102514 <freerange+0x44>
801024f1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    kfree(p);
801024f8:	83 ec 0c             	sub    $0xc,%esp
801024fb:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102501:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
80102507:	50                   	push   %eax
80102508:	e8 23 ff ff ff       	call   80102430 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
8010250d:	83 c4 10             	add    $0x10,%esp
80102510:	39 de                	cmp    %ebx,%esi
80102512:	73 e4                	jae    801024f8 <freerange+0x28>
}
80102514:	8d 65 f8             	lea    -0x8(%ebp),%esp
80102517:	5b                   	pop    %ebx
80102518:	5e                   	pop    %esi
80102519:	5d                   	pop    %ebp
8010251a:	c3                   	ret
8010251b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80102520 <kinit2>:
{
80102520:	55                   	push   %ebp
80102521:	89 e5                	mov    %esp,%ebp
80102523:	56                   	push   %esi
80102524:	53                   	push   %ebx
  p = (char*)PGROUNDUP((uint)vstart);
80102525:	8b 45 08             	mov    0x8(%ebp),%eax
{
80102528:	8b 75 0c             	mov    0xc(%ebp),%esi
  p = (char*)PGROUNDUP((uint)vstart);
8010252b:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
80102531:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102537:	81 c3 00 10 00 00    	add    $0x1000,%ebx
8010253d:	39 de                	cmp    %ebx,%esi
8010253f:	72 23                	jb     80102564 <kinit2+0x44>
80102541:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    kfree(p);
80102548:	83 ec 0c             	sub    $0xc,%esp
8010254b:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
80102551:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
80102557:	50                   	push   %eax
80102558:	e8 d3 fe ff ff       	call   80102430 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
8010255d:	83 c4 10             	add    $0x10,%esp
80102560:	39 de                	cmp    %ebx,%esi
80102562:	73 e4                	jae    80102548 <kinit2+0x28>
  kmem.use_lock = 1;
80102564:	c7 05 d4 11 11 80 01 	movl   $0x1,0x801111d4
8010256b:	00 00 00 
}
8010256e:	8d 65 f8             	lea    -0x8(%ebp),%esp
80102571:	5b                   	pop    %ebx
80102572:	5e                   	pop    %esi
80102573:	5d                   	pop    %ebp
80102574:	c3                   	ret
80102575:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010257c:	00 
8010257d:	8d 76 00             	lea    0x0(%esi),%esi

80102580 <kinit1>:
{
80102580:	55                   	push   %ebp
80102581:	89 e5                	mov    %esp,%ebp
80102583:	56                   	push   %esi
80102584:	53                   	push   %ebx
80102585:	8b 75 0c             	mov    0xc(%ebp),%esi
  initlock(&kmem.lock, "kmem");
80102588:	83 ec 08             	sub    $0x8,%esp
8010258b:	68 5a 71 10 80       	push   $0x8010715a
80102590:	68 a0 11 11 80       	push   $0x801111a0
80102595:	e8 a6 1c 00 00       	call   80104240 <initlock>
  p = (char*)PGROUNDUP((uint)vstart);
8010259a:	8b 45 08             	mov    0x8(%ebp),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
8010259d:	83 c4 10             	add    $0x10,%esp
  kmem.use_lock = 0;
801025a0:	c7 05 d4 11 11 80 00 	movl   $0x0,0x801111d4
801025a7:	00 00 00 
  p = (char*)PGROUNDUP((uint)vstart);
801025aa:	8d 98 ff 0f 00 00    	lea    0xfff(%eax),%ebx
801025b0:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
801025b6:	81 c3 00 10 00 00    	add    $0x1000,%ebx
801025bc:	39 de                	cmp    %ebx,%esi
801025be:	72 1c                	jb     801025dc <kinit1+0x5c>
    kfree(p);
801025c0:	83 ec 0c             	sub    $0xc,%esp
801025c3:	8d 83 00 f0 ff ff    	lea    -0x1000(%ebx),%eax
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
801025c9:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    kfree(p);
801025cf:	50                   	push   %eax
801025d0:	e8 5b fe ff ff       	call   80102430 <kfree>
  for(; p + PGSIZE <= (char*)vend; p += PGSIZE)
801025d5:	83 c4 10             	add    $0x10,%esp
801025d8:	39 de                	cmp    %ebx,%esi
801025da:	73 e4                	jae    801025c0 <kinit1+0x40>
}
801025dc:	8d 65 f8             	lea    -0x8(%ebp),%esp
801025df:	5b                   	pop    %ebx
801025e0:	5e                   	pop    %esi
801025e1:	5d                   	pop    %ebp
801025e2:	c3                   	ret
801025e3:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801025ea:	00 
801025eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801025f0 <kalloc>:
// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
char*
kalloc(void)
{
801025f0:	55                   	push   %ebp
801025f1:	89 e5                	mov    %esp,%ebp
801025f3:	53                   	push   %ebx
801025f4:	83 ec 04             	sub    $0x4,%esp
  struct run *r;

  if(kmem.use_lock)
801025f7:	a1 d4 11 11 80       	mov    0x801111d4,%eax
801025fc:	85 c0                	test   %eax,%eax
801025fe:	75 20                	jne    80102620 <kalloc+0x30>
    acquire(&kmem.lock);
  r = kmem.freelist;
80102600:	8b 1d d8 11 11 80    	mov    0x801111d8,%ebx
  if(r)
80102606:	85 db                	test   %ebx,%ebx
80102608:	74 07                	je     80102611 <kalloc+0x21>
    kmem.freelist = r->next;
8010260a:	8b 03                	mov    (%ebx),%eax
8010260c:	a3 d8 11 11 80       	mov    %eax,0x801111d8
  if(kmem.use_lock)
    release(&kmem.lock);
  return (char*)r;
}
80102611:	89 d8                	mov    %ebx,%eax
80102613:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102616:	c9                   	leave
80102617:	c3                   	ret
80102618:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010261f:	00 
    acquire(&kmem.lock);
80102620:	83 ec 0c             	sub    $0xc,%esp
80102623:	68 a0 11 11 80       	push   $0x801111a0
80102628:	e8 33 1c 00 00       	call   80104260 <acquire>
  r = kmem.freelist;
8010262d:	8b 1d d8 11 11 80    	mov    0x801111d8,%ebx
  if(kmem.use_lock)
80102633:	a1 d4 11 11 80       	mov    0x801111d4,%eax
  if(r)
80102638:	83 c4 10             	add    $0x10,%esp
8010263b:	85 db                	test   %ebx,%ebx
8010263d:	74 08                	je     80102647 <kalloc+0x57>
    kmem.freelist = r->next;
8010263f:	8b 13                	mov    (%ebx),%edx
80102641:	89 15 d8 11 11 80    	mov    %edx,0x801111d8
  if(kmem.use_lock)
80102647:	85 c0                	test   %eax,%eax
80102649:	74 c6                	je     80102611 <kalloc+0x21>
    release(&kmem.lock);
8010264b:	83 ec 0c             	sub    $0xc,%esp
8010264e:	68 a0 11 11 80       	push   $0x801111a0
80102653:	e8 38 1e 00 00       	call   80104490 <release>
}
80102658:	89 d8                	mov    %ebx,%eax
    release(&kmem.lock);
8010265a:	83 c4 10             	add    $0x10,%esp
}
8010265d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102660:	c9                   	leave
80102661:	c3                   	ret
80102662:	66 90                	xchg   %ax,%ax
80102664:	66 90                	xchg   %ax,%ax
80102666:	66 90                	xchg   %ax,%ax
80102668:	66 90                	xchg   %ax,%ax
8010266a:	66 90                	xchg   %ax,%ax
8010266c:	66 90                	xchg   %ax,%ax
8010266e:	66 90                	xchg   %ax,%ax

80102670 <kbdgetc>:
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102670:	ba 64 00 00 00       	mov    $0x64,%edx
80102675:	ec                   	in     (%dx),%al
    normalmap, shiftmap, ctlmap, ctlmap
  };
  uint st, data, c;

  st = inb(KBSTATP);
  if((st & KBS_DIB) == 0)
80102676:	a8 01                	test   $0x1,%al
80102678:	0f 84 c2 00 00 00    	je     80102740 <kbdgetc+0xd0>
{
8010267e:	55                   	push   %ebp
8010267f:	ba 60 00 00 00       	mov    $0x60,%edx
80102684:	89 e5                	mov    %esp,%ebp
80102686:	53                   	push   %ebx
80102687:	ec                   	in     (%dx),%al
    return -1;
  data = inb(KBDATAP);

  if(data == 0xE0){
    shift |= E0ESC;
80102688:	8b 1d b4 a5 10 80    	mov    0x8010a5b4,%ebx
  data = inb(KBDATAP);
8010268e:	0f b6 c8             	movzbl %al,%ecx
  if(data == 0xE0){
80102691:	3c e0                	cmp    $0xe0,%al
80102693:	74 5b                	je     801026f0 <kbdgetc+0x80>
    return 0;
  } else if(data & 0x80){
    // Key released
    data = (shift & E0ESC ? data : data & 0x7F);
80102695:	89 da                	mov    %ebx,%edx
80102697:	83 e2 40             	and    $0x40,%edx
  } else if(data & 0x80){
8010269a:	84 c0                	test   %al,%al
8010269c:	78 62                	js     80102700 <kbdgetc+0x90>
    shift &= ~(shiftcode[data] | E0ESC);
    return 0;
  } else if(shift & E0ESC){
8010269e:	85 d2                	test   %edx,%edx
801026a0:	74 09                	je     801026ab <kbdgetc+0x3b>
    // Last character was an E0 escape; or with 0x80
    data |= 0x80;
801026a2:	83 c8 80             	or     $0xffffff80,%eax
    shift &= ~E0ESC;
801026a5:	83 e3 bf             	and    $0xffffffbf,%ebx
    data |= 0x80;
801026a8:	0f b6 c8             	movzbl %al,%ecx
  }

  shift |= shiftcode[data];
801026ab:	0f b6 91 00 77 10 80 	movzbl -0x7fef8900(%ecx),%edx
  shift ^= togglecode[data];
801026b2:	0f b6 81 00 76 10 80 	movzbl -0x7fef8a00(%ecx),%eax
  shift |= shiftcode[data];
801026b9:	09 da                	or     %ebx,%edx
  shift ^= togglecode[data];
801026bb:	31 c2                	xor    %eax,%edx
  c = charcode[shift & (CTL | SHIFT)][data];
801026bd:	89 d0                	mov    %edx,%eax
  shift ^= togglecode[data];
801026bf:	89 15 b4 a5 10 80    	mov    %edx,0x8010a5b4
  c = charcode[shift & (CTL | SHIFT)][data];
801026c5:	83 e0 03             	and    $0x3,%eax
  if(shift & CAPSLOCK){
801026c8:	83 e2 08             	and    $0x8,%edx
  c = charcode[shift & (CTL | SHIFT)][data];
801026cb:	8b 04 85 e0 75 10 80 	mov    -0x7fef8a20(,%eax,4),%eax
801026d2:	0f b6 04 08          	movzbl (%eax,%ecx,1),%eax
  if(shift & CAPSLOCK){
801026d6:	74 0b                	je     801026e3 <kbdgetc+0x73>
    if('a' <= c && c <= 'z')
801026d8:	8d 50 9f             	lea    -0x61(%eax),%edx
801026db:	83 fa 19             	cmp    $0x19,%edx
801026de:	77 48                	ja     80102728 <kbdgetc+0xb8>
      c += 'A' - 'a';
801026e0:	83 e8 20             	sub    $0x20,%eax
    else if('A' <= c && c <= 'Z')
      c += 'a' - 'A';
  }
  return c;
}
801026e3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801026e6:	c9                   	leave
801026e7:	c3                   	ret
801026e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801026ef:	00 
    shift |= E0ESC;
801026f0:	83 cb 40             	or     $0x40,%ebx
    return 0;
801026f3:	31 c0                	xor    %eax,%eax
    shift |= E0ESC;
801026f5:	89 1d b4 a5 10 80    	mov    %ebx,0x8010a5b4
}
801026fb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801026fe:	c9                   	leave
801026ff:	c3                   	ret
    data = (shift & E0ESC ? data : data & 0x7F);
80102700:	83 e0 7f             	and    $0x7f,%eax
80102703:	85 d2                	test   %edx,%edx
80102705:	0f 44 c8             	cmove  %eax,%ecx
    shift &= ~(shiftcode[data] | E0ESC);
80102708:	0f b6 81 00 77 10 80 	movzbl -0x7fef8900(%ecx),%eax
8010270f:	83 c8 40             	or     $0x40,%eax
80102712:	0f b6 c0             	movzbl %al,%eax
80102715:	f7 d0                	not    %eax
80102717:	21 d8                	and    %ebx,%eax
80102719:	a3 b4 a5 10 80       	mov    %eax,0x8010a5b4
    return 0;
8010271e:	31 c0                	xor    %eax,%eax
80102720:	eb d9                	jmp    801026fb <kbdgetc+0x8b>
80102722:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    else if('A' <= c && c <= 'Z')
80102728:	8d 48 bf             	lea    -0x41(%eax),%ecx
      c += 'a' - 'A';
8010272b:	8d 50 20             	lea    0x20(%eax),%edx
}
8010272e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102731:	c9                   	leave
      c += 'a' - 'A';
80102732:	83 f9 1a             	cmp    $0x1a,%ecx
80102735:	0f 42 c2             	cmovb  %edx,%eax
}
80102738:	c3                   	ret
80102739:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    return -1;
80102740:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80102745:	c3                   	ret
80102746:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010274d:	00 
8010274e:	66 90                	xchg   %ax,%ax

80102750 <kbdintr>:

void
kbdintr(void)
{
80102750:	55                   	push   %ebp
80102751:	89 e5                	mov    %esp,%ebp
80102753:	83 ec 14             	sub    $0x14,%esp
  consoleintr(kbdgetc);
80102756:	68 70 26 10 80       	push   $0x80102670
8010275b:	e8 20 e1 ff ff       	call   80100880 <consoleintr>
}
80102760:	83 c4 10             	add    $0x10,%esp
80102763:	c9                   	leave
80102764:	c3                   	ret
80102765:	66 90                	xchg   %ax,%ax
80102767:	66 90                	xchg   %ax,%ax
80102769:	66 90                	xchg   %ax,%ax
8010276b:	66 90                	xchg   %ax,%ax
8010276d:	66 90                	xchg   %ax,%ax
8010276f:	90                   	nop

80102770 <lapicinit>:
//PAGEBREAK!

void
lapicinit(void)
{
  if(!lapic)
80102770:	a1 dc 11 11 80       	mov    0x801111dc,%eax
80102775:	85 c0                	test   %eax,%eax
80102777:	0f 84 c3 00 00 00    	je     80102840 <lapicinit+0xd0>
  lapic[index] = value;
8010277d:	c7 80 f0 00 00 00 3f 	movl   $0x13f,0xf0(%eax)
80102784:	01 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102787:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
8010278a:	c7 80 e0 03 00 00 0b 	movl   $0xb,0x3e0(%eax)
80102791:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102794:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102797:	c7 80 20 03 00 00 20 	movl   $0x20020,0x320(%eax)
8010279e:	00 02 00 
  lapic[ID];  // wait for write to finish, by reading
801027a1:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
801027a4:	c7 80 80 03 00 00 80 	movl   $0x989680,0x380(%eax)
801027ab:	96 98 00 
  lapic[ID];  // wait for write to finish, by reading
801027ae:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
801027b1:	c7 80 50 03 00 00 00 	movl   $0x10000,0x350(%eax)
801027b8:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
801027bb:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
801027be:	c7 80 60 03 00 00 00 	movl   $0x10000,0x360(%eax)
801027c5:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
801027c8:	8b 50 20             	mov    0x20(%eax),%edx
  lapicw(LINT0, MASKED);
  lapicw(LINT1, MASKED);

  // Disable performance counter overflow interrupts
  // on machines that provide that interrupt entry.
  if(((lapic[VER]>>16) & 0xFF) >= 4)
801027cb:	8b 50 30             	mov    0x30(%eax),%edx
801027ce:	81 e2 00 00 fc 00    	and    $0xfc0000,%edx
801027d4:	75 72                	jne    80102848 <lapicinit+0xd8>
  lapic[index] = value;
801027d6:	c7 80 70 03 00 00 33 	movl   $0x33,0x370(%eax)
801027dd:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
801027e0:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
801027e3:	c7 80 80 02 00 00 00 	movl   $0x0,0x280(%eax)
801027ea:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
801027ed:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
801027f0:	c7 80 80 02 00 00 00 	movl   $0x0,0x280(%eax)
801027f7:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
801027fa:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
801027fd:	c7 80 b0 00 00 00 00 	movl   $0x0,0xb0(%eax)
80102804:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102807:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
8010280a:	c7 80 10 03 00 00 00 	movl   $0x0,0x310(%eax)
80102811:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102814:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
80102817:	c7 80 00 03 00 00 00 	movl   $0x88500,0x300(%eax)
8010281e:	85 08 00 
  lapic[ID];  // wait for write to finish, by reading
80102821:	8b 50 20             	mov    0x20(%eax),%edx
  lapicw(EOI, 0);

  // Send an Init Level De-Assert to synchronise arbitration ID's.
  lapicw(ICRHI, 0);
  lapicw(ICRLO, BCAST | INIT | LEVEL);
  while(lapic[ICRLO] & DELIVS)
80102824:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80102828:	8b 90 00 03 00 00    	mov    0x300(%eax),%edx
8010282e:	80 e6 10             	and    $0x10,%dh
80102831:	75 f5                	jne    80102828 <lapicinit+0xb8>
  lapic[index] = value;
80102833:	c7 80 80 00 00 00 00 	movl   $0x0,0x80(%eax)
8010283a:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
8010283d:	8b 40 20             	mov    0x20(%eax),%eax
    ;

  // Enable interrupts on the APIC (but not on the processor).
  lapicw(TPR, 0);
}
80102840:	c3                   	ret
80102841:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  lapic[index] = value;
80102848:	c7 80 40 03 00 00 00 	movl   $0x10000,0x340(%eax)
8010284f:	00 01 00 
  lapic[ID];  // wait for write to finish, by reading
80102852:	8b 50 20             	mov    0x20(%eax),%edx
}
80102855:	e9 7c ff ff ff       	jmp    801027d6 <lapicinit+0x66>
8010285a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80102860 <cpunum>:

int
cpunum(void)
{
80102860:	55                   	push   %ebp
80102861:	89 e5                	mov    %esp,%ebp
80102863:	53                   	push   %ebx
80102864:	83 ec 04             	sub    $0x4,%esp
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80102867:	9c                   	pushf
80102868:	58                   	pop    %eax
  // Cannot call cpu when interrupts are enabled:
  // result not guaranteed to last long enough to be used!
  // Would prefer to panic but even printing is chancy here:
  // almost everything, including cprintf and panic, calls cpu,
  // often indirectly through acquire and release.
  if(readeflags()&FL_IF){
80102869:	f6 c4 02             	test   $0x2,%ah
8010286c:	74 12                	je     80102880 <cpunum+0x20>
    static int n;
    if(n++ == 0)
8010286e:	a1 b8 a5 10 80       	mov    0x8010a5b8,%eax
80102873:	8d 50 01             	lea    0x1(%eax),%edx
80102876:	89 15 b8 a5 10 80    	mov    %edx,0x8010a5b8
8010287c:	85 c0                	test   %eax,%eax
8010287e:	74 40                	je     801028c0 <cpunum+0x60>
      cprintf("cpu called from %x with interrupts enabled\n",
        __builtin_return_address(0));
  }

  if (!lapic)
80102880:	a1 dc 11 11 80       	mov    0x801111dc,%eax
80102885:	85 c0                	test   %eax,%eax
80102887:	74 53                	je     801028dc <cpunum+0x7c>
    return 0;

  apicid = lapic[ID] >> 24;
80102889:	8b 48 20             	mov    0x20(%eax),%ecx
  for (i = 0; i < ncpu; ++i) {
8010288c:	8b 1d c0 18 11 80    	mov    0x801118c0,%ebx
  apicid = lapic[ID] >> 24;
80102892:	c1 e9 18             	shr    $0x18,%ecx
  for (i = 0; i < ncpu; ++i) {
80102895:	85 db                	test   %ebx,%ebx
80102897:	7e 4a                	jle    801028e3 <cpunum+0x83>
80102899:	31 c0                	xor    %eax,%eax
8010289b:	eb 0a                	jmp    801028a7 <cpunum+0x47>
8010289d:	8d 76 00             	lea    0x0(%esi),%esi
801028a0:	83 c0 01             	add    $0x1,%eax
801028a3:	39 d8                	cmp    %ebx,%eax
801028a5:	74 3c                	je     801028e3 <cpunum+0x83>
    if (cpus[i].apicid == apicid)
801028a7:	69 d0 bc 00 00 00    	imul   $0xbc,%eax,%edx
801028ad:	0f b6 92 e0 12 11 80 	movzbl -0x7feeed20(%edx),%edx
801028b4:	39 ca                	cmp    %ecx,%edx
801028b6:	75 e8                	jne    801028a0 <cpunum+0x40>
      return i;
  }
  panic("unknown apicid\n");
}
801028b8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801028bb:	c9                   	leave
801028bc:	c3                   	ret
801028bd:	8d 76 00             	lea    0x0(%esi),%esi
      cprintf("cpu called from %x with interrupts enabled\n",
801028c0:	83 ec 08             	sub    $0x8,%esp
801028c3:	ff 75 04             	push   0x4(%ebp)
801028c6:	68 f4 74 10 80       	push   $0x801074f4
801028cb:	e8 c0 dd ff ff       	call   80100690 <cprintf>
  if (!lapic)
801028d0:	a1 dc 11 11 80       	mov    0x801111dc,%eax
      cprintf("cpu called from %x with interrupts enabled\n",
801028d5:	83 c4 10             	add    $0x10,%esp
  if (!lapic)
801028d8:	85 c0                	test   %eax,%eax
801028da:	75 ad                	jne    80102889 <cpunum+0x29>
}
801028dc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return 0;
801028df:	31 c0                	xor    %eax,%eax
}
801028e1:	c9                   	leave
801028e2:	c3                   	ret
  panic("unknown apicid\n");
801028e3:	83 ec 0c             	sub    $0xc,%esp
801028e6:	68 5f 71 10 80       	push   $0x8010715f
801028eb:	e8 70 da ff ff       	call   80100360 <panic>

801028f0 <lapiceoi>:

// Acknowledge interrupt.
void
lapiceoi(void)
{
  if(lapic)
801028f0:	a1 dc 11 11 80       	mov    0x801111dc,%eax
801028f5:	85 c0                	test   %eax,%eax
801028f7:	74 0d                	je     80102906 <lapiceoi+0x16>
  lapic[index] = value;
801028f9:	c7 80 b0 00 00 00 00 	movl   $0x0,0xb0(%eax)
80102900:	00 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102903:	8b 40 20             	mov    0x20(%eax),%eax
    lapicw(EOI, 0);
}
80102906:	c3                   	ret
80102907:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010290e:	00 
8010290f:	90                   	nop

80102910 <microdelay>:
// Spin for a given number of microseconds.
// On real hardware would want to tune this dynamically.
void
microdelay(int us)
{
}
80102910:	c3                   	ret
80102911:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102918:	00 
80102919:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80102920 <lapicstartap>:

// Start additional processor running entry code at addr.
// See Appendix B of MultiProcessor Specification.
void
lapicstartap(uchar apicid, uint addr)
{
80102920:	55                   	push   %ebp
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102921:	b8 0f 00 00 00       	mov    $0xf,%eax
80102926:	ba 70 00 00 00       	mov    $0x70,%edx
8010292b:	89 e5                	mov    %esp,%ebp
8010292d:	53                   	push   %ebx
8010292e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80102931:	8b 5d 08             	mov    0x8(%ebp),%ebx
80102934:	ee                   	out    %al,(%dx)
80102935:	b8 0a 00 00 00       	mov    $0xa,%eax
8010293a:	ba 71 00 00 00       	mov    $0x71,%edx
8010293f:	ee                   	out    %al,(%dx)
  // and the warm reset vector (DWORD based at 40:67) to point at
  // the AP startup code prior to the [universal startup algorithm]."
  outb(CMOS_PORT, 0xF);  // offset 0xF is shutdown code
  outb(CMOS_PORT+1, 0x0A);
  wrv = (ushort*)P2V((0x40<<4 | 0x67));  // Warm reset vector
  wrv[0] = 0;
80102940:	31 c0                	xor    %eax,%eax
  lapic[index] = value;
80102942:	c1 e3 18             	shl    $0x18,%ebx
  wrv[0] = 0;
80102945:	66 a3 67 04 00 80    	mov    %ax,0x80000467
  wrv[1] = addr >> 4;
8010294b:	89 c8                	mov    %ecx,%eax
  // when it is in the halted state due to an INIT.  So the second
  // should be ignored, but it is part of the official Intel algorithm.
  // Bochs complains about the second one.  Too bad for Bochs.
  for(i = 0; i < 2; i++){
    lapicw(ICRHI, apicid<<24);
    lapicw(ICRLO, STARTUP | (addr>>12));
8010294d:	c1 e9 0c             	shr    $0xc,%ecx
  lapic[index] = value;
80102950:	89 da                	mov    %ebx,%edx
  wrv[1] = addr >> 4;
80102952:	c1 e8 04             	shr    $0x4,%eax
    lapicw(ICRLO, STARTUP | (addr>>12));
80102955:	80 cd 06             	or     $0x6,%ch
  wrv[1] = addr >> 4;
80102958:	66 a3 69 04 00 80    	mov    %ax,0x80000469
  lapic[index] = value;
8010295e:	a1 dc 11 11 80       	mov    0x801111dc,%eax
80102963:	89 98 10 03 00 00    	mov    %ebx,0x310(%eax)
  lapic[ID];  // wait for write to finish, by reading
80102969:	8b 58 20             	mov    0x20(%eax),%ebx
  lapic[index] = value;
8010296c:	c7 80 00 03 00 00 00 	movl   $0xc500,0x300(%eax)
80102973:	c5 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102976:	8b 58 20             	mov    0x20(%eax),%ebx
  lapic[index] = value;
80102979:	c7 80 00 03 00 00 00 	movl   $0x8500,0x300(%eax)
80102980:	85 00 00 
  lapic[ID];  // wait for write to finish, by reading
80102983:	8b 58 20             	mov    0x20(%eax),%ebx
  lapic[index] = value;
80102986:	89 90 10 03 00 00    	mov    %edx,0x310(%eax)
  lapic[ID];  // wait for write to finish, by reading
8010298c:	8b 58 20             	mov    0x20(%eax),%ebx
  lapic[index] = value;
8010298f:	89 88 00 03 00 00    	mov    %ecx,0x300(%eax)
  lapic[ID];  // wait for write to finish, by reading
80102995:	8b 58 20             	mov    0x20(%eax),%ebx
  lapic[index] = value;
80102998:	89 90 10 03 00 00    	mov    %edx,0x310(%eax)
  lapic[ID];  // wait for write to finish, by reading
8010299e:	8b 50 20             	mov    0x20(%eax),%edx
  lapic[index] = value;
801029a1:	89 88 00 03 00 00    	mov    %ecx,0x300(%eax)
  lapic[ID];  // wait for write to finish, by reading
801029a7:	8b 40 20             	mov    0x20(%eax),%eax
    microdelay(200);
  }
}
801029aa:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801029ad:	c9                   	leave
801029ae:	c3                   	ret
801029af:	90                   	nop

801029b0 <cmostime>:
  r->year   = cmos_read(YEAR);
}

// qemu seems to use 24-hour GWT and the values are BCD encoded
void cmostime(struct rtcdate *r)
{
801029b0:	55                   	push   %ebp
801029b1:	b8 0b 00 00 00       	mov    $0xb,%eax
801029b6:	ba 70 00 00 00       	mov    $0x70,%edx
801029bb:	89 e5                	mov    %esp,%ebp
801029bd:	57                   	push   %edi
801029be:	56                   	push   %esi
801029bf:	53                   	push   %ebx
801029c0:	83 ec 4c             	sub    $0x4c,%esp
801029c3:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801029c4:	ba 71 00 00 00       	mov    $0x71,%edx
801029c9:	ec                   	in     (%dx),%al
  struct rtcdate t1, t2;
  int sb, bcd;

  sb = cmos_read(CMOS_STATB);

  bcd = (sb & (1 << 2)) == 0;
801029ca:	83 e0 04             	and    $0x4,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801029cd:	bf 70 00 00 00       	mov    $0x70,%edi
801029d2:	88 45 b3             	mov    %al,-0x4d(%ebp)
801029d5:	8d 76 00             	lea    0x0(%esi),%esi
801029d8:	31 c0                	xor    %eax,%eax
801029da:	89 fa                	mov    %edi,%edx
801029dc:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801029dd:	b9 71 00 00 00       	mov    $0x71,%ecx
801029e2:	89 ca                	mov    %ecx,%edx
801029e4:	ec                   	in     (%dx),%al
801029e5:	88 45 b7             	mov    %al,-0x49(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801029e8:	89 fa                	mov    %edi,%edx
801029ea:	b8 02 00 00 00       	mov    $0x2,%eax
801029ef:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801029f0:	89 ca                	mov    %ecx,%edx
801029f2:	ec                   	in     (%dx),%al
801029f3:	88 45 b6             	mov    %al,-0x4a(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801029f6:	89 fa                	mov    %edi,%edx
801029f8:	b8 04 00 00 00       	mov    $0x4,%eax
801029fd:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
801029fe:	89 ca                	mov    %ecx,%edx
80102a00:	ec                   	in     (%dx),%al
80102a01:	88 45 b5             	mov    %al,-0x4b(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102a04:	89 fa                	mov    %edi,%edx
80102a06:	b8 07 00 00 00       	mov    $0x7,%eax
80102a0b:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102a0c:	89 ca                	mov    %ecx,%edx
80102a0e:	ec                   	in     (%dx),%al
80102a0f:	88 45 b4             	mov    %al,-0x4c(%ebp)
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102a12:	89 fa                	mov    %edi,%edx
80102a14:	b8 08 00 00 00       	mov    $0x8,%eax
80102a19:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102a1a:	89 ca                	mov    %ecx,%edx
80102a1c:	ec                   	in     (%dx),%al
80102a1d:	89 c6                	mov    %eax,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102a1f:	89 fa                	mov    %edi,%edx
80102a21:	b8 09 00 00 00       	mov    $0x9,%eax
80102a26:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102a27:	89 ca                	mov    %ecx,%edx
80102a29:	ec                   	in     (%dx),%al
80102a2a:	0f b6 d8             	movzbl %al,%ebx
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102a2d:	89 fa                	mov    %edi,%edx
80102a2f:	b8 0a 00 00 00       	mov    $0xa,%eax
80102a34:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102a35:	89 ca                	mov    %ecx,%edx
80102a37:	ec                   	in     (%dx),%al

  // make sure CMOS doesn't modify time while we read it
  for(;;) {
    fill_rtcdate(&t1);
    if(cmos_read(CMOS_STATA) & CMOS_UIP)
80102a38:	84 c0                	test   %al,%al
80102a3a:	78 9c                	js     801029d8 <cmostime+0x28>
  return inb(CMOS_RETURN);
80102a3c:	0f b6 45 b7          	movzbl -0x49(%ebp),%eax
80102a40:	89 f2                	mov    %esi,%edx
80102a42:	89 5d cc             	mov    %ebx,-0x34(%ebp)
80102a45:	0f b6 f2             	movzbl %dl,%esi
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102a48:	89 fa                	mov    %edi,%edx
80102a4a:	89 45 b8             	mov    %eax,-0x48(%ebp)
80102a4d:	0f b6 45 b6          	movzbl -0x4a(%ebp),%eax
80102a51:	89 75 c8             	mov    %esi,-0x38(%ebp)
80102a54:	89 45 bc             	mov    %eax,-0x44(%ebp)
80102a57:	0f b6 45 b5          	movzbl -0x4b(%ebp),%eax
80102a5b:	89 45 c0             	mov    %eax,-0x40(%ebp)
80102a5e:	0f b6 45 b4          	movzbl -0x4c(%ebp),%eax
80102a62:	89 45 c4             	mov    %eax,-0x3c(%ebp)
80102a65:	31 c0                	xor    %eax,%eax
80102a67:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102a68:	89 ca                	mov    %ecx,%edx
80102a6a:	ec                   	in     (%dx),%al
80102a6b:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102a6e:	89 fa                	mov    %edi,%edx
80102a70:	89 45 d0             	mov    %eax,-0x30(%ebp)
80102a73:	b8 02 00 00 00       	mov    $0x2,%eax
80102a78:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102a79:	89 ca                	mov    %ecx,%edx
80102a7b:	ec                   	in     (%dx),%al
80102a7c:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102a7f:	89 fa                	mov    %edi,%edx
80102a81:	89 45 d4             	mov    %eax,-0x2c(%ebp)
80102a84:	b8 04 00 00 00       	mov    $0x4,%eax
80102a89:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102a8a:	89 ca                	mov    %ecx,%edx
80102a8c:	ec                   	in     (%dx),%al
80102a8d:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102a90:	89 fa                	mov    %edi,%edx
80102a92:	89 45 d8             	mov    %eax,-0x28(%ebp)
80102a95:	b8 07 00 00 00       	mov    $0x7,%eax
80102a9a:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102a9b:	89 ca                	mov    %ecx,%edx
80102a9d:	ec                   	in     (%dx),%al
80102a9e:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102aa1:	89 fa                	mov    %edi,%edx
80102aa3:	89 45 dc             	mov    %eax,-0x24(%ebp)
80102aa6:	b8 08 00 00 00       	mov    $0x8,%eax
80102aab:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102aac:	89 ca                	mov    %ecx,%edx
80102aae:	ec                   	in     (%dx),%al
80102aaf:	0f b6 c0             	movzbl %al,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80102ab2:	89 fa                	mov    %edi,%edx
80102ab4:	89 45 e0             	mov    %eax,-0x20(%ebp)
80102ab7:	b8 09 00 00 00       	mov    $0x9,%eax
80102abc:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80102abd:	89 ca                	mov    %ecx,%edx
80102abf:	ec                   	in     (%dx),%al
80102ac0:	0f b6 c0             	movzbl %al,%eax
        continue;
    fill_rtcdate(&t2);
    if(memcmp(&t1, &t2, sizeof(t1)) == 0)
80102ac3:	83 ec 04             	sub    $0x4,%esp
  return inb(CMOS_RETURN);
80102ac6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
    if(memcmp(&t1, &t2, sizeof(t1)) == 0)
80102ac9:	8d 45 d0             	lea    -0x30(%ebp),%eax
80102acc:	6a 18                	push   $0x18
80102ace:	50                   	push   %eax
80102acf:	8d 45 b8             	lea    -0x48(%ebp),%eax
80102ad2:	50                   	push   %eax
80102ad3:	e8 48 1a 00 00       	call   80104520 <memcmp>
80102ad8:	83 c4 10             	add    $0x10,%esp
80102adb:	85 c0                	test   %eax,%eax
80102add:	0f 85 f5 fe ff ff    	jne    801029d8 <cmostime+0x28>
      break;
  }

  // convert
  if(bcd) {
80102ae3:	0f b6 75 b3          	movzbl -0x4d(%ebp),%esi
80102ae7:	8b 5d 08             	mov    0x8(%ebp),%ebx
80102aea:	89 f0                	mov    %esi,%eax
80102aec:	84 c0                	test   %al,%al
80102aee:	75 78                	jne    80102b68 <cmostime+0x1b8>
#define    CONV(x)     (t1.x = ((t1.x >> 4) * 10) + (t1.x & 0xf))
    CONV(second);
80102af0:	8b 45 b8             	mov    -0x48(%ebp),%eax
80102af3:	89 c2                	mov    %eax,%edx
80102af5:	83 e0 0f             	and    $0xf,%eax
80102af8:	c1 ea 04             	shr    $0x4,%edx
80102afb:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102afe:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102b01:	89 45 b8             	mov    %eax,-0x48(%ebp)
    CONV(minute);
80102b04:	8b 45 bc             	mov    -0x44(%ebp),%eax
80102b07:	89 c2                	mov    %eax,%edx
80102b09:	83 e0 0f             	and    $0xf,%eax
80102b0c:	c1 ea 04             	shr    $0x4,%edx
80102b0f:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102b12:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102b15:	89 45 bc             	mov    %eax,-0x44(%ebp)
    CONV(hour  );
80102b18:	8b 45 c0             	mov    -0x40(%ebp),%eax
80102b1b:	89 c2                	mov    %eax,%edx
80102b1d:	83 e0 0f             	and    $0xf,%eax
80102b20:	c1 ea 04             	shr    $0x4,%edx
80102b23:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102b26:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102b29:	89 45 c0             	mov    %eax,-0x40(%ebp)
    CONV(day   );
80102b2c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
80102b2f:	89 c2                	mov    %eax,%edx
80102b31:	83 e0 0f             	and    $0xf,%eax
80102b34:	c1 ea 04             	shr    $0x4,%edx
80102b37:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102b3a:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102b3d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
    CONV(month );
80102b40:	8b 45 c8             	mov    -0x38(%ebp),%eax
80102b43:	89 c2                	mov    %eax,%edx
80102b45:	83 e0 0f             	and    $0xf,%eax
80102b48:	c1 ea 04             	shr    $0x4,%edx
80102b4b:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102b4e:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102b51:	89 45 c8             	mov    %eax,-0x38(%ebp)
    CONV(year  );
80102b54:	8b 45 cc             	mov    -0x34(%ebp),%eax
80102b57:	89 c2                	mov    %eax,%edx
80102b59:	83 e0 0f             	and    $0xf,%eax
80102b5c:	c1 ea 04             	shr    $0x4,%edx
80102b5f:	8d 14 92             	lea    (%edx,%edx,4),%edx
80102b62:	8d 04 50             	lea    (%eax,%edx,2),%eax
80102b65:	89 45 cc             	mov    %eax,-0x34(%ebp)
#undef     CONV
  }

  *r = t1;
80102b68:	8b 45 b8             	mov    -0x48(%ebp),%eax
80102b6b:	89 03                	mov    %eax,(%ebx)
80102b6d:	8b 45 bc             	mov    -0x44(%ebp),%eax
80102b70:	89 43 04             	mov    %eax,0x4(%ebx)
80102b73:	8b 45 c0             	mov    -0x40(%ebp),%eax
80102b76:	89 43 08             	mov    %eax,0x8(%ebx)
80102b79:	8b 45 c4             	mov    -0x3c(%ebp),%eax
80102b7c:	89 43 0c             	mov    %eax,0xc(%ebx)
80102b7f:	8b 45 c8             	mov    -0x38(%ebp),%eax
80102b82:	89 43 10             	mov    %eax,0x10(%ebx)
80102b85:	8b 45 cc             	mov    -0x34(%ebp),%eax
80102b88:	89 43 14             	mov    %eax,0x14(%ebx)
  r->year += 2000;
80102b8b:	81 43 14 d0 07 00 00 	addl   $0x7d0,0x14(%ebx)
}
80102b92:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102b95:	5b                   	pop    %ebx
80102b96:	5e                   	pop    %esi
80102b97:	5f                   	pop    %edi
80102b98:	5d                   	pop    %ebp
80102b99:	c3                   	ret
80102b9a:	66 90                	xchg   %ax,%ax
80102b9c:	66 90                	xchg   %ax,%ax
80102b9e:	66 90                	xchg   %ax,%ax

80102ba0 <install_trans>:
static void
install_trans(void)
{
  int tail;

  for (tail = 0; tail < log.lh.n; tail++) {
80102ba0:	8b 0d 28 12 11 80    	mov    0x80111228,%ecx
80102ba6:	85 c9                	test   %ecx,%ecx
80102ba8:	0f 8e 8a 00 00 00    	jle    80102c38 <install_trans+0x98>
{
80102bae:	55                   	push   %ebp
80102baf:	89 e5                	mov    %esp,%ebp
80102bb1:	57                   	push   %edi
  for (tail = 0; tail < log.lh.n; tail++) {
80102bb2:	31 ff                	xor    %edi,%edi
{
80102bb4:	56                   	push   %esi
80102bb5:	53                   	push   %ebx
80102bb6:	83 ec 0c             	sub    $0xc,%esp
80102bb9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    struct buf *lbuf = bread(log.dev, log.start+tail+1); // read log block
80102bc0:	a1 14 12 11 80       	mov    0x80111214,%eax
80102bc5:	83 ec 08             	sub    $0x8,%esp
80102bc8:	01 f8                	add    %edi,%eax
80102bca:	83 c0 01             	add    $0x1,%eax
80102bcd:	50                   	push   %eax
80102bce:	ff 35 24 12 11 80    	push   0x80111224
80102bd4:	e8 e7 d4 ff ff       	call   801000c0 <bread>
80102bd9:	89 c6                	mov    %eax,%esi
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
80102bdb:	58                   	pop    %eax
80102bdc:	5a                   	pop    %edx
80102bdd:	ff 34 bd 2c 12 11 80 	push   -0x7feeedd4(,%edi,4)
80102be4:	ff 35 24 12 11 80    	push   0x80111224
  for (tail = 0; tail < log.lh.n; tail++) {
80102bea:	83 c7 01             	add    $0x1,%edi
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
80102bed:	e8 ce d4 ff ff       	call   801000c0 <bread>
    memmove(dbuf->data, lbuf->data, BSIZE);  // copy block to dst
80102bf2:	83 c4 0c             	add    $0xc,%esp
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]); // read dst
80102bf5:	89 c3                	mov    %eax,%ebx
    memmove(dbuf->data, lbuf->data, BSIZE);  // copy block to dst
80102bf7:	8d 46 18             	lea    0x18(%esi),%eax
80102bfa:	68 00 02 00 00       	push   $0x200
80102bff:	50                   	push   %eax
80102c00:	8d 43 18             	lea    0x18(%ebx),%eax
80102c03:	50                   	push   %eax
80102c04:	e8 67 19 00 00       	call   80104570 <memmove>
    bwrite(dbuf);  // write dst to disk
80102c09:	89 1c 24             	mov    %ebx,(%esp)
80102c0c:	e8 9f d5 ff ff       	call   801001b0 <bwrite>
    brelse(lbuf);
80102c11:	89 34 24             	mov    %esi,(%esp)
80102c14:	e8 c7 d5 ff ff       	call   801001e0 <brelse>
    brelse(dbuf);
80102c19:	89 1c 24             	mov    %ebx,(%esp)
80102c1c:	e8 bf d5 ff ff       	call   801001e0 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
80102c21:	83 c4 10             	add    $0x10,%esp
80102c24:	39 3d 28 12 11 80    	cmp    %edi,0x80111228
80102c2a:	7f 94                	jg     80102bc0 <install_trans+0x20>
  }
}
80102c2c:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102c2f:	5b                   	pop    %ebx
80102c30:	5e                   	pop    %esi
80102c31:	5f                   	pop    %edi
80102c32:	5d                   	pop    %ebp
80102c33:	c3                   	ret
80102c34:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80102c38:	c3                   	ret
80102c39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80102c40 <write_head>:
// Write in-memory log header to disk.
// This is the true point at which the
// current transaction commits.
static void
write_head(void)
{
80102c40:	55                   	push   %ebp
80102c41:	89 e5                	mov    %esp,%ebp
80102c43:	53                   	push   %ebx
80102c44:	83 ec 0c             	sub    $0xc,%esp
  struct buf *buf = bread(log.dev, log.start);
80102c47:	ff 35 14 12 11 80    	push   0x80111214
80102c4d:	ff 35 24 12 11 80    	push   0x80111224
80102c53:	e8 68 d4 ff ff       	call   801000c0 <bread>
  struct logheader *hb = (struct logheader *) (buf->data);
  int i;
  hb->n = log.lh.n;
  for (i = 0; i < log.lh.n; i++) {
80102c58:	83 c4 10             	add    $0x10,%esp
80102c5b:	31 d2                	xor    %edx,%edx
  struct buf *buf = bread(log.dev, log.start);
80102c5d:	89 c3                	mov    %eax,%ebx
  hb->n = log.lh.n;
80102c5f:	a1 28 12 11 80       	mov    0x80111228,%eax
80102c64:	89 43 18             	mov    %eax,0x18(%ebx)
  for (i = 0; i < log.lh.n; i++) {
80102c67:	85 c0                	test   %eax,%eax
80102c69:	7e 1b                	jle    80102c86 <write_head+0x46>
80102c6b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    hb->block[i] = log.lh.block[i];
80102c70:	8b 0c 95 2c 12 11 80 	mov    -0x7feeedd4(,%edx,4),%ecx
80102c77:	89 4c 93 1c          	mov    %ecx,0x1c(%ebx,%edx,4)
  for (i = 0; i < log.lh.n; i++) {
80102c7b:	83 c2 01             	add    $0x1,%edx
80102c7e:	39 15 28 12 11 80    	cmp    %edx,0x80111228
80102c84:	7f ea                	jg     80102c70 <write_head+0x30>
  }
  bwrite(buf);
80102c86:	83 ec 0c             	sub    $0xc,%esp
80102c89:	53                   	push   %ebx
80102c8a:	e8 21 d5 ff ff       	call   801001b0 <bwrite>
  brelse(buf);
80102c8f:	89 1c 24             	mov    %ebx,(%esp)
80102c92:	e8 49 d5 ff ff       	call   801001e0 <brelse>
}
80102c97:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102c9a:	c9                   	leave
80102c9b:	c3                   	ret
80102c9c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80102ca0 <initlog>:
{
80102ca0:	55                   	push   %ebp
80102ca1:	89 e5                	mov    %esp,%ebp
80102ca3:	53                   	push   %ebx
80102ca4:	83 ec 2c             	sub    $0x2c,%esp
80102ca7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  initlock(&log.lock, "log");
80102caa:	68 6f 71 10 80       	push   $0x8010716f
80102caf:	68 e0 11 11 80       	push   $0x801111e0
80102cb4:	e8 87 15 00 00       	call   80104240 <initlock>
  readsb(dev, &sb);
80102cb9:	58                   	pop    %eax
80102cba:	8d 45 dc             	lea    -0x24(%ebp),%eax
80102cbd:	5a                   	pop    %edx
80102cbe:	50                   	push   %eax
80102cbf:	53                   	push   %ebx
80102cc0:	e8 5b e8 ff ff       	call   80101520 <readsb>
  log.start = sb.logstart;
80102cc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  struct buf *buf = bread(log.dev, log.start);
80102cc8:	59                   	pop    %ecx
  log.dev = dev;
80102cc9:	89 1d 24 12 11 80    	mov    %ebx,0x80111224
  log.size = sb.nlog;
80102ccf:	8b 55 e8             	mov    -0x18(%ebp),%edx
  log.start = sb.logstart;
80102cd2:	a3 14 12 11 80       	mov    %eax,0x80111214
  log.size = sb.nlog;
80102cd7:	89 15 18 12 11 80    	mov    %edx,0x80111218
  struct buf *buf = bread(log.dev, log.start);
80102cdd:	5a                   	pop    %edx
80102cde:	50                   	push   %eax
80102cdf:	53                   	push   %ebx
80102ce0:	e8 db d3 ff ff       	call   801000c0 <bread>
  for (i = 0; i < log.lh.n; i++) {
80102ce5:	83 c4 10             	add    $0x10,%esp
  log.lh.n = lh->n;
80102ce8:	8b 58 18             	mov    0x18(%eax),%ebx
80102ceb:	89 1d 28 12 11 80    	mov    %ebx,0x80111228
  for (i = 0; i < log.lh.n; i++) {
80102cf1:	85 db                	test   %ebx,%ebx
80102cf3:	7e 1d                	jle    80102d12 <initlog+0x72>
80102cf5:	31 d2                	xor    %edx,%edx
80102cf7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102cfe:	00 
80102cff:	90                   	nop
    log.lh.block[i] = lh->block[i];
80102d00:	8b 4c 90 1c          	mov    0x1c(%eax,%edx,4),%ecx
80102d04:	89 0c 95 2c 12 11 80 	mov    %ecx,-0x7feeedd4(,%edx,4)
  for (i = 0; i < log.lh.n; i++) {
80102d0b:	83 c2 01             	add    $0x1,%edx
80102d0e:	39 d3                	cmp    %edx,%ebx
80102d10:	75 ee                	jne    80102d00 <initlog+0x60>
  brelse(buf);
80102d12:	83 ec 0c             	sub    $0xc,%esp
80102d15:	50                   	push   %eax
80102d16:	e8 c5 d4 ff ff       	call   801001e0 <brelse>

static void
recover_from_log(void)
{
  read_head();
  install_trans(); // if committed, copy from log to disk
80102d1b:	e8 80 fe ff ff       	call   80102ba0 <install_trans>
  log.lh.n = 0;
80102d20:	c7 05 28 12 11 80 00 	movl   $0x0,0x80111228
80102d27:	00 00 00 
  write_head(); // clear the log
80102d2a:	e8 11 ff ff ff       	call   80102c40 <write_head>
}
80102d2f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80102d32:	83 c4 10             	add    $0x10,%esp
80102d35:	c9                   	leave
80102d36:	c3                   	ret
80102d37:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102d3e:	00 
80102d3f:	90                   	nop

80102d40 <begin_op>:
}

// called at the start of each FS system call.
void
begin_op(void)
{
80102d40:	55                   	push   %ebp
80102d41:	89 e5                	mov    %esp,%ebp
80102d43:	83 ec 14             	sub    $0x14,%esp
  acquire(&log.lock);
80102d46:	68 e0 11 11 80       	push   $0x801111e0
80102d4b:	e8 10 15 00 00       	call   80104260 <acquire>
80102d50:	83 c4 10             	add    $0x10,%esp
80102d53:	eb 18                	jmp    80102d6d <begin_op+0x2d>
80102d55:	8d 76 00             	lea    0x0(%esi),%esi
  while(1){
    if(log.committing){
      sleep(&log, &log.lock);
80102d58:	83 ec 08             	sub    $0x8,%esp
80102d5b:	68 e0 11 11 80       	push   $0x801111e0
80102d60:	68 e0 11 11 80       	push   $0x801111e0
80102d65:	e8 76 12 00 00       	call   80103fe0 <sleep>
80102d6a:	83 c4 10             	add    $0x10,%esp
    if(log.committing){
80102d6d:	a1 20 12 11 80       	mov    0x80111220,%eax
80102d72:	85 c0                	test   %eax,%eax
80102d74:	75 e2                	jne    80102d58 <begin_op+0x18>
    } else if(log.lh.n + (log.outstanding+1)*MAXOPBLOCKS > LOGSIZE){
80102d76:	a1 1c 12 11 80       	mov    0x8011121c,%eax
80102d7b:	8b 15 28 12 11 80    	mov    0x80111228,%edx
80102d81:	83 c0 01             	add    $0x1,%eax
80102d84:	8d 0c 80             	lea    (%eax,%eax,4),%ecx
80102d87:	8d 14 4a             	lea    (%edx,%ecx,2),%edx
80102d8a:	83 fa 1e             	cmp    $0x1e,%edx
80102d8d:	7f c9                	jg     80102d58 <begin_op+0x18>
      // this op might exhaust log space; wait for commit.
      sleep(&log, &log.lock);
    } else {
      log.outstanding += 1;
      release(&log.lock);
80102d8f:	83 ec 0c             	sub    $0xc,%esp
      log.outstanding += 1;
80102d92:	a3 1c 12 11 80       	mov    %eax,0x8011121c
      release(&log.lock);
80102d97:	68 e0 11 11 80       	push   $0x801111e0
80102d9c:	e8 ef 16 00 00       	call   80104490 <release>
      break;
    }
  }
}
80102da1:	83 c4 10             	add    $0x10,%esp
80102da4:	c9                   	leave
80102da5:	c3                   	ret
80102da6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102dad:	00 
80102dae:	66 90                	xchg   %ax,%ax

80102db0 <end_op>:

// called at the end of each FS system call.
// commits if this was the last outstanding operation.
void
end_op(void)
{
80102db0:	55                   	push   %ebp
80102db1:	89 e5                	mov    %esp,%ebp
80102db3:	57                   	push   %edi
80102db4:	56                   	push   %esi
80102db5:	53                   	push   %ebx
80102db6:	83 ec 18             	sub    $0x18,%esp
  int do_commit = 0;

  acquire(&log.lock);
80102db9:	68 e0 11 11 80       	push   $0x801111e0
80102dbe:	e8 9d 14 00 00       	call   80104260 <acquire>
  log.outstanding -= 1;
80102dc3:	a1 1c 12 11 80       	mov    0x8011121c,%eax
  if(log.committing)
80102dc8:	8b 35 20 12 11 80    	mov    0x80111220,%esi
80102dce:	83 c4 10             	add    $0x10,%esp
  log.outstanding -= 1;
80102dd1:	8d 58 ff             	lea    -0x1(%eax),%ebx
80102dd4:	89 1d 1c 12 11 80    	mov    %ebx,0x8011121c
  if(log.committing)
80102dda:	85 f6                	test   %esi,%esi
80102ddc:	0f 85 22 01 00 00    	jne    80102f04 <end_op+0x154>
    panic("log.committing");
  if(log.outstanding == 0){
80102de2:	85 db                	test   %ebx,%ebx
80102de4:	0f 85 f6 00 00 00    	jne    80102ee0 <end_op+0x130>
    do_commit = 1;
    log.committing = 1;
80102dea:	c7 05 20 12 11 80 01 	movl   $0x1,0x80111220
80102df1:	00 00 00 
  } else {
    // begin_op() may be waiting for log space.
    wakeup(&log);
  }
  release(&log.lock);
80102df4:	83 ec 0c             	sub    $0xc,%esp
80102df7:	68 e0 11 11 80       	push   $0x801111e0
80102dfc:	e8 8f 16 00 00       	call   80104490 <release>
}

static void
commit()
{
  if (log.lh.n > 0) {
80102e01:	8b 0d 28 12 11 80    	mov    0x80111228,%ecx
80102e07:	83 c4 10             	add    $0x10,%esp
80102e0a:	85 c9                	test   %ecx,%ecx
80102e0c:	7f 42                	jg     80102e50 <end_op+0xa0>
    acquire(&log.lock);
80102e0e:	83 ec 0c             	sub    $0xc,%esp
80102e11:	68 e0 11 11 80       	push   $0x801111e0
80102e16:	e8 45 14 00 00       	call   80104260 <acquire>
    log.committing = 0;
80102e1b:	c7 05 20 12 11 80 00 	movl   $0x0,0x80111220
80102e22:	00 00 00 
    wakeup(&log);
80102e25:	c7 04 24 e0 11 11 80 	movl   $0x801111e0,(%esp)
80102e2c:	e8 6f 12 00 00       	call   801040a0 <wakeup>
    release(&log.lock);
80102e31:	c7 04 24 e0 11 11 80 	movl   $0x801111e0,(%esp)
80102e38:	e8 53 16 00 00       	call   80104490 <release>
80102e3d:	83 c4 10             	add    $0x10,%esp
}
80102e40:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102e43:	5b                   	pop    %ebx
80102e44:	5e                   	pop    %esi
80102e45:	5f                   	pop    %edi
80102e46:	5d                   	pop    %ebp
80102e47:	c3                   	ret
80102e48:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102e4f:	00 
    struct buf *to = bread(log.dev, log.start+tail+1); // log block
80102e50:	a1 14 12 11 80       	mov    0x80111214,%eax
80102e55:	83 ec 08             	sub    $0x8,%esp
80102e58:	01 d8                	add    %ebx,%eax
80102e5a:	83 c0 01             	add    $0x1,%eax
80102e5d:	50                   	push   %eax
80102e5e:	ff 35 24 12 11 80    	push   0x80111224
80102e64:	e8 57 d2 ff ff       	call   801000c0 <bread>
80102e69:	89 c6                	mov    %eax,%esi
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
80102e6b:	58                   	pop    %eax
80102e6c:	5a                   	pop    %edx
80102e6d:	ff 34 9d 2c 12 11 80 	push   -0x7feeedd4(,%ebx,4)
80102e74:	ff 35 24 12 11 80    	push   0x80111224
  for (tail = 0; tail < log.lh.n; tail++) {
80102e7a:	83 c3 01             	add    $0x1,%ebx
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
80102e7d:	e8 3e d2 ff ff       	call   801000c0 <bread>
    memmove(to->data, from->data, BSIZE);
80102e82:	83 c4 0c             	add    $0xc,%esp
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
80102e85:	89 c7                	mov    %eax,%edi
    memmove(to->data, from->data, BSIZE);
80102e87:	8d 40 18             	lea    0x18(%eax),%eax
80102e8a:	68 00 02 00 00       	push   $0x200
80102e8f:	50                   	push   %eax
80102e90:	8d 46 18             	lea    0x18(%esi),%eax
80102e93:	50                   	push   %eax
80102e94:	e8 d7 16 00 00       	call   80104570 <memmove>
    bwrite(to);  // write the log
80102e99:	89 34 24             	mov    %esi,(%esp)
80102e9c:	e8 0f d3 ff ff       	call   801001b0 <bwrite>
    brelse(from);
80102ea1:	89 3c 24             	mov    %edi,(%esp)
80102ea4:	e8 37 d3 ff ff       	call   801001e0 <brelse>
    brelse(to);
80102ea9:	89 34 24             	mov    %esi,(%esp)
80102eac:	e8 2f d3 ff ff       	call   801001e0 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
80102eb1:	83 c4 10             	add    $0x10,%esp
80102eb4:	3b 1d 28 12 11 80    	cmp    0x80111228,%ebx
80102eba:	7c 94                	jl     80102e50 <end_op+0xa0>
    write_log();     // Write modified blocks from cache to log
    write_head();    // Write header to disk -- the real commit
80102ebc:	e8 7f fd ff ff       	call   80102c40 <write_head>
    install_trans(); // Now install writes to home locations
80102ec1:	e8 da fc ff ff       	call   80102ba0 <install_trans>
    log.lh.n = 0;
80102ec6:	c7 05 28 12 11 80 00 	movl   $0x0,0x80111228
80102ecd:	00 00 00 
    write_head();    // Erase the transaction from the log
80102ed0:	e8 6b fd ff ff       	call   80102c40 <write_head>
80102ed5:	e9 34 ff ff ff       	jmp    80102e0e <end_op+0x5e>
80102eda:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    wakeup(&log);
80102ee0:	83 ec 0c             	sub    $0xc,%esp
80102ee3:	68 e0 11 11 80       	push   $0x801111e0
80102ee8:	e8 b3 11 00 00       	call   801040a0 <wakeup>
  release(&log.lock);
80102eed:	c7 04 24 e0 11 11 80 	movl   $0x801111e0,(%esp)
80102ef4:	e8 97 15 00 00       	call   80104490 <release>
80102ef9:	83 c4 10             	add    $0x10,%esp
}
80102efc:	8d 65 f4             	lea    -0xc(%ebp),%esp
80102eff:	5b                   	pop    %ebx
80102f00:	5e                   	pop    %esi
80102f01:	5f                   	pop    %edi
80102f02:	5d                   	pop    %ebp
80102f03:	c3                   	ret
    panic("log.committing");
80102f04:	83 ec 0c             	sub    $0xc,%esp
80102f07:	68 73 71 10 80       	push   $0x80107173
80102f0c:	e8 4f d4 ff ff       	call   80100360 <panic>
80102f11:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80102f18:	00 
80102f19:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80102f20 <log_write>:
//   modify bp->data[]
//   log_write(bp)
//   brelse(bp)
void
log_write(struct buf *b)
{
80102f20:	55                   	push   %ebp
80102f21:	89 e5                	mov    %esp,%ebp
80102f23:	53                   	push   %ebx
80102f24:	83 ec 04             	sub    $0x4,%esp
  int i;

  if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
80102f27:	8b 15 28 12 11 80    	mov    0x80111228,%edx
{
80102f2d:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if (log.lh.n >= LOGSIZE || log.lh.n >= log.size - 1)
80102f30:	83 fa 1d             	cmp    $0x1d,%edx
80102f33:	7f 7d                	jg     80102fb2 <log_write+0x92>
80102f35:	a1 18 12 11 80       	mov    0x80111218,%eax
80102f3a:	83 e8 01             	sub    $0x1,%eax
80102f3d:	39 c2                	cmp    %eax,%edx
80102f3f:	7d 71                	jge    80102fb2 <log_write+0x92>
    panic("too big a transaction");
  if (log.outstanding < 1)
80102f41:	a1 1c 12 11 80       	mov    0x8011121c,%eax
80102f46:	85 c0                	test   %eax,%eax
80102f48:	7e 75                	jle    80102fbf <log_write+0x9f>
    panic("log_write outside of trans");

  acquire(&log.lock);
80102f4a:	83 ec 0c             	sub    $0xc,%esp
80102f4d:	68 e0 11 11 80       	push   $0x801111e0
80102f52:	e8 09 13 00 00       	call   80104260 <acquire>
  for (i = 0; i < log.lh.n; i++) {
    if (log.lh.block[i] == b->blockno)   // log absorbtion
80102f57:	8b 4b 08             	mov    0x8(%ebx),%ecx
  for (i = 0; i < log.lh.n; i++) {
80102f5a:	83 c4 10             	add    $0x10,%esp
80102f5d:	31 c0                	xor    %eax,%eax
80102f5f:	8b 15 28 12 11 80    	mov    0x80111228,%edx
80102f65:	85 d2                	test   %edx,%edx
80102f67:	7f 0e                	jg     80102f77 <log_write+0x57>
80102f69:	eb 15                	jmp    80102f80 <log_write+0x60>
80102f6b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80102f70:	83 c0 01             	add    $0x1,%eax
80102f73:	39 c2                	cmp    %eax,%edx
80102f75:	74 29                	je     80102fa0 <log_write+0x80>
    if (log.lh.block[i] == b->blockno)   // log absorbtion
80102f77:	39 0c 85 2c 12 11 80 	cmp    %ecx,-0x7feeedd4(,%eax,4)
80102f7e:	75 f0                	jne    80102f70 <log_write+0x50>
      break;
  }
  log.lh.block[i] = b->blockno;
80102f80:	89 0c 85 2c 12 11 80 	mov    %ecx,-0x7feeedd4(,%eax,4)
  if (i == log.lh.n)
80102f87:	39 c2                	cmp    %eax,%edx
80102f89:	74 1c                	je     80102fa7 <log_write+0x87>
    log.lh.n++;
  b->flags |= B_DIRTY; // prevent eviction
80102f8b:	83 0b 04             	orl    $0x4,(%ebx)
  release(&log.lock);
}
80102f8e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  release(&log.lock);
80102f91:	c7 45 08 e0 11 11 80 	movl   $0x801111e0,0x8(%ebp)
}
80102f98:	c9                   	leave
  release(&log.lock);
80102f99:	e9 f2 14 00 00       	jmp    80104490 <release>
80102f9e:	66 90                	xchg   %ax,%ax
  log.lh.block[i] = b->blockno;
80102fa0:	89 0c 95 2c 12 11 80 	mov    %ecx,-0x7feeedd4(,%edx,4)
    log.lh.n++;
80102fa7:	83 c2 01             	add    $0x1,%edx
80102faa:	89 15 28 12 11 80    	mov    %edx,0x80111228
80102fb0:	eb d9                	jmp    80102f8b <log_write+0x6b>
    panic("too big a transaction");
80102fb2:	83 ec 0c             	sub    $0xc,%esp
80102fb5:	68 82 71 10 80       	push   $0x80107182
80102fba:	e8 a1 d3 ff ff       	call   80100360 <panic>
    panic("log_write outside of trans");
80102fbf:	83 ec 0c             	sub    $0xc,%esp
80102fc2:	68 98 71 10 80       	push   $0x80107198
80102fc7:	e8 94 d3 ff ff       	call   80100360 <panic>
80102fcc:	66 90                	xchg   %ax,%ax
80102fce:	66 90                	xchg   %ax,%ax

80102fd0 <mpmain>:
}

// Common CPU setup code.
static void
mpmain(void)
{
80102fd0:	55                   	push   %ebp
80102fd1:	89 e5                	mov    %esp,%ebp
80102fd3:	83 ec 08             	sub    $0x8,%esp
  cprintf("cpu%d: starting\n", cpunum());
80102fd6:	e8 85 f8 ff ff       	call   80102860 <cpunum>
80102fdb:	83 ec 08             	sub    $0x8,%esp
80102fde:	50                   	push   %eax
80102fdf:	68 b3 71 10 80       	push   $0x801071b3
80102fe4:	e8 a7 d6 ff ff       	call   80100690 <cprintf>
  idtinit();       // load idt register
80102fe9:	e8 b2 27 00 00       	call   801057a0 <idtinit>
  xchg(&cpu->started, 1); // tell startothers() we're up
80102fee:	65 a1 00 00 00 00    	mov    %gs:0x0,%eax
80102ff4:	8d 90 a8 00 00 00    	lea    0xa8(%eax),%edx
xchg(volatile uint *addr, uint newval)
{
  uint result;

  // The + in "+m" denotes a read-modify-write operand.
  asm volatile("lock; xchgl %0, %1" :
80102ffa:	b8 01 00 00 00       	mov    $0x1,%eax
80102fff:	f0 87 02             	lock xchg %eax,(%edx)
  scheduler();     // start running processes
80103002:	e8 19 0c 00 00       	call   80103c20 <scheduler>
80103007:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010300e:	00 
8010300f:	90                   	nop

80103010 <mpenter>:
{
80103010:	55                   	push   %ebp
80103011:	89 e5                	mov    %esp,%ebp
80103013:	83 ec 08             	sub    $0x8,%esp
  switchkvm();
80103016:	e8 15 39 00 00       	call   80106930 <switchkvm>
  seginit();
8010301b:	e8 a0 37 00 00       	call   801067c0 <seginit>
  lapicinit();
80103020:	e8 4b f7 ff ff       	call   80102770 <lapicinit>
  mpmain();
80103025:	e8 a6 ff ff ff       	call   80102fd0 <mpmain>
8010302a:	66 90                	xchg   %ax,%ax
8010302c:	66 90                	xchg   %ax,%ax
8010302e:	66 90                	xchg   %ax,%ax

80103030 <main>:
{
80103030:	8d 4c 24 04          	lea    0x4(%esp),%ecx
80103034:	83 e4 f0             	and    $0xfffffff0,%esp
80103037:	ff 71 fc             	push   -0x4(%ecx)
8010303a:	55                   	push   %ebp
8010303b:	89 e5                	mov    %esp,%ebp
8010303d:	53                   	push   %ebx
8010303e:	51                   	push   %ecx
  kinit1(end, P2V(4*1024*1024)); // phys page allocator
8010303f:	83 ec 08             	sub    $0x8,%esp
80103042:	68 00 00 40 80       	push   $0x80400000
80103047:	68 68 40 11 80       	push   $0x80114068
8010304c:	e8 2f f5 ff ff       	call   80102580 <kinit1>
  kvmalloc();      // kernel page table
80103051:	e8 ba 38 00 00       	call   80106910 <kvmalloc>
  mpinit();        // detect other processors
80103056:	e8 b5 01 00 00       	call   80103210 <mpinit>
  lapicinit();     // interrupt controller
8010305b:	e8 10 f7 ff ff       	call   80102770 <lapicinit>
  seginit();       // segment descriptors
80103060:	e8 5b 37 00 00       	call   801067c0 <seginit>
  cprintf("\ncpu%d: starting xv6\n\n", cpunum());
80103065:	e8 f6 f7 ff ff       	call   80102860 <cpunum>
8010306a:	5a                   	pop    %edx
8010306b:	59                   	pop    %ecx
8010306c:	50                   	push   %eax
8010306d:	68 c4 71 10 80       	push   $0x801071c4
80103072:	e8 19 d6 ff ff       	call   80100690 <cprintf>
  picinit();       // another interrupt controller
80103077:	e8 d4 03 00 00       	call   80103450 <picinit>
  ioapicinit();    // another interrupt controller
8010307c:	e8 9f f2 ff ff       	call   80102320 <ioapicinit>
  consoleinit();   // console hardware
80103081:	e8 ba d9 ff ff       	call   80100a40 <consoleinit>
  uartinit();      // serial port
80103086:	e8 a5 29 00 00       	call   80105a30 <uartinit>
  pinit();         // process table
8010308b:	e8 e0 08 00 00       	call   80103970 <pinit>
  tvinit();        // trap vectors
80103090:	e8 8b 26 00 00       	call   80105720 <tvinit>
  binit();         // buffer cache
80103095:	e8 a6 cf ff ff       	call   80100040 <binit>
  fileinit();      // file table
8010309a:	e8 61 dd ff ff       	call   80100e00 <fileinit>
  ideinit();       // disk
8010309f:	e8 4c f0 ff ff       	call   801020f0 <ideinit>
  if(!ismp)
801030a4:	8b 1d c4 12 11 80    	mov    0x801112c4,%ebx
801030aa:	83 c4 10             	add    $0x10,%esp
801030ad:	85 db                	test   %ebx,%ebx
801030af:	0f 84 cf 00 00 00    	je     80103184 <main+0x154>

  // Write entry code to unused memory at 0x7000.
  // The linker has placed the image of entryother.S in
  // _binary_entryother_start.
  code = P2V(0x7000);
  memmove(code, _binary_entryother_start, (uint)_binary_entryother_size);
801030b5:	83 ec 04             	sub    $0x4,%esp
801030b8:	68 8a 00 00 00       	push   $0x8a
801030bd:	68 8c a4 10 80       	push   $0x8010a48c
801030c2:	68 00 70 00 80       	push   $0x80007000
801030c7:	e8 a4 14 00 00       	call   80104570 <memmove>

  for(c = cpus; c < cpus+ncpu; c++){
801030cc:	83 c4 10             	add    $0x10,%esp
801030cf:	69 05 c0 18 11 80 bc 	imul   $0xbc,0x801118c0,%eax
801030d6:	00 00 00 
801030d9:	05 e0 12 11 80       	add    $0x801112e0,%eax
801030de:	3d e0 12 11 80       	cmp    $0x801112e0,%eax
801030e3:	0f 86 7f 00 00 00    	jbe    80103168 <main+0x138>
801030e9:	bb e0 12 11 80       	mov    $0x801112e0,%ebx
801030ee:	eb 19                	jmp    80103109 <main+0xd9>
801030f0:	69 05 c0 18 11 80 bc 	imul   $0xbc,0x801118c0,%eax
801030f7:	00 00 00 
801030fa:	81 c3 bc 00 00 00    	add    $0xbc,%ebx
80103100:	05 e0 12 11 80       	add    $0x801112e0,%eax
80103105:	39 c3                	cmp    %eax,%ebx
80103107:	73 5f                	jae    80103168 <main+0x138>
    if(c == cpus+cpunum())  // We've started already.
80103109:	e8 52 f7 ff ff       	call   80102860 <cpunum>
8010310e:	69 c0 bc 00 00 00    	imul   $0xbc,%eax,%eax
80103114:	05 e0 12 11 80       	add    $0x801112e0,%eax
80103119:	39 c3                	cmp    %eax,%ebx
8010311b:	74 d3                	je     801030f0 <main+0xc0>
      continue;

    // Tell entryother.S what stack to use, where to enter, and what
    // pgdir to use. We cannot use kpgdir yet, because the AP processor
    // is running in low  memory, so we use entrypgdir for the APs too.
    stack = kalloc();
8010311d:	e8 ce f4 ff ff       	call   801025f0 <kalloc>
    *(void**)(code-4) = stack + KSTACKSIZE;
    *(void**)(code-8) = mpenter;
    *(int**)(code-12) = (void *) V2P(entrypgdir);

    lapicstartap(c->apicid, V2P(code));
80103122:	83 ec 08             	sub    $0x8,%esp
    *(void**)(code-8) = mpenter;
80103125:	c7 05 f8 6f 00 80 10 	movl   $0x80103010,0x80006ff8
8010312c:	30 10 80 
    *(int**)(code-12) = (void *) V2P(entrypgdir);
8010312f:	c7 05 f4 6f 00 80 00 	movl   $0x109000,0x80006ff4
80103136:	90 10 00 
    *(void**)(code-4) = stack + KSTACKSIZE;
80103139:	05 00 10 00 00       	add    $0x1000,%eax
8010313e:	a3 fc 6f 00 80       	mov    %eax,0x80006ffc
    lapicstartap(c->apicid, V2P(code));
80103143:	68 00 70 00 00       	push   $0x7000
80103148:	0f b6 03             	movzbl (%ebx),%eax
8010314b:	50                   	push   %eax
8010314c:	e8 cf f7 ff ff       	call   80102920 <lapicstartap>

    // wait for cpu to finish mpmain()
    while(c->started == 0)
80103151:	83 c4 10             	add    $0x10,%esp
80103154:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80103158:	8b 83 a8 00 00 00    	mov    0xa8(%ebx),%eax
8010315e:	85 c0                	test   %eax,%eax
80103160:	74 f6                	je     80103158 <main+0x128>
80103162:	eb 8c                	jmp    801030f0 <main+0xc0>
80103164:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  kinit2(P2V(4*1024*1024), P2V(PHYSTOP)); // must come after startothers()
80103168:	83 ec 08             	sub    $0x8,%esp
8010316b:	68 00 00 00 8e       	push   $0x8e000000
80103170:	68 00 00 40 80       	push   $0x80400000
80103175:	e8 a6 f3 ff ff       	call   80102520 <kinit2>
  userinit();      // first user process
8010317a:	e8 11 08 00 00       	call   80103990 <userinit>
  mpmain();        // finish this processor's setup
8010317f:	e8 4c fe ff ff       	call   80102fd0 <mpmain>
    timerinit();   // uniprocessor timer
80103184:	e8 37 25 00 00       	call   801056c0 <timerinit>
80103189:	e9 27 ff ff ff       	jmp    801030b5 <main+0x85>
8010318e:	66 90                	xchg   %ax,%ax

80103190 <mpsearch1>:
}

// Look for an MP structure in the len bytes at addr.
static struct mp*
mpsearch1(uint a, int len)
{
80103190:	55                   	push   %ebp
80103191:	89 e5                	mov    %esp,%ebp
80103193:	57                   	push   %edi
80103194:	56                   	push   %esi
  uchar *e, *p, *addr;

  addr = P2V(a);
80103195:	8d b0 00 00 00 80    	lea    -0x80000000(%eax),%esi
{
8010319b:	53                   	push   %ebx
  e = addr+len;
8010319c:	8d 1c 16             	lea    (%esi,%edx,1),%ebx
{
8010319f:	83 ec 0c             	sub    $0xc,%esp
  for(p = addr; p < e; p += sizeof(struct mp))
801031a2:	39 de                	cmp    %ebx,%esi
801031a4:	72 10                	jb     801031b6 <mpsearch1+0x26>
801031a6:	eb 50                	jmp    801031f8 <mpsearch1+0x68>
801031a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801031af:	00 
801031b0:	89 fe                	mov    %edi,%esi
801031b2:	39 df                	cmp    %ebx,%edi
801031b4:	73 42                	jae    801031f8 <mpsearch1+0x68>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
801031b6:	83 ec 04             	sub    $0x4,%esp
801031b9:	8d 7e 10             	lea    0x10(%esi),%edi
801031bc:	6a 04                	push   $0x4
801031be:	68 db 71 10 80       	push   $0x801071db
801031c3:	56                   	push   %esi
801031c4:	e8 57 13 00 00       	call   80104520 <memcmp>
801031c9:	83 c4 10             	add    $0x10,%esp
801031cc:	85 c0                	test   %eax,%eax
801031ce:	75 e0                	jne    801031b0 <mpsearch1+0x20>
801031d0:	89 f2                	mov    %esi,%edx
801031d2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    sum += addr[i];
801031d8:	0f b6 0a             	movzbl (%edx),%ecx
  for(i=0; i<len; i++)
801031db:	83 c2 01             	add    $0x1,%edx
    sum += addr[i];
801031de:	01 c8                	add    %ecx,%eax
  for(i=0; i<len; i++)
801031e0:	39 fa                	cmp    %edi,%edx
801031e2:	75 f4                	jne    801031d8 <mpsearch1+0x48>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
801031e4:	84 c0                	test   %al,%al
801031e6:	75 c8                	jne    801031b0 <mpsearch1+0x20>
      return (struct mp*)p;
  return 0;
}
801031e8:	8d 65 f4             	lea    -0xc(%ebp),%esp
801031eb:	89 f0                	mov    %esi,%eax
801031ed:	5b                   	pop    %ebx
801031ee:	5e                   	pop    %esi
801031ef:	5f                   	pop    %edi
801031f0:	5d                   	pop    %ebp
801031f1:	c3                   	ret
801031f2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
801031f8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
801031fb:	31 f6                	xor    %esi,%esi
}
801031fd:	5b                   	pop    %ebx
801031fe:	89 f0                	mov    %esi,%eax
80103200:	5e                   	pop    %esi
80103201:	5f                   	pop    %edi
80103202:	5d                   	pop    %ebp
80103203:	c3                   	ret
80103204:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010320b:	00 
8010320c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80103210 <mpinit>:
  return conf;
}

void
mpinit(void)
{
80103210:	55                   	push   %ebp
80103211:	89 e5                	mov    %esp,%ebp
80103213:	57                   	push   %edi
80103214:	56                   	push   %esi
80103215:	53                   	push   %ebx
80103216:	83 ec 1c             	sub    $0x1c,%esp
  if((p = ((bda[0x0F]<<8)| bda[0x0E]) << 4)){
80103219:	0f b6 05 0f 04 00 80 	movzbl 0x8000040f,%eax
80103220:	0f b6 15 0e 04 00 80 	movzbl 0x8000040e,%edx
80103227:	c1 e0 08             	shl    $0x8,%eax
8010322a:	09 d0                	or     %edx,%eax
8010322c:	c1 e0 04             	shl    $0x4,%eax
8010322f:	75 1b                	jne    8010324c <mpinit+0x3c>
    p = ((bda[0x14]<<8)|bda[0x13])*1024;
80103231:	0f b6 05 14 04 00 80 	movzbl 0x80000414,%eax
80103238:	0f b6 15 13 04 00 80 	movzbl 0x80000413,%edx
8010323f:	c1 e0 08             	shl    $0x8,%eax
80103242:	09 d0                	or     %edx,%eax
80103244:	c1 e0 0a             	shl    $0xa,%eax
    if((mp = mpsearch1(p-1024, 1024)))
80103247:	2d 00 04 00 00       	sub    $0x400,%eax
    if((mp = mpsearch1(p, 1024)))
8010324c:	ba 00 04 00 00       	mov    $0x400,%edx
80103251:	e8 3a ff ff ff       	call   80103190 <mpsearch1>
80103256:	89 c3                	mov    %eax,%ebx
80103258:	85 c0                	test   %eax,%eax
8010325a:	0f 84 68 01 00 00    	je     801033c8 <mpinit+0x1b8>
  if((mp = mpsearch()) == 0 || mp->physaddr == 0)
80103260:	8b 73 04             	mov    0x4(%ebx),%esi
80103263:	85 f6                	test   %esi,%esi
80103265:	0f 84 e4 00 00 00    	je     8010334f <mpinit+0x13f>
  if(memcmp(conf, "PCMP", 4) != 0)
8010326b:	83 ec 04             	sub    $0x4,%esp
  conf = (struct mpconf*) P2V((uint) mp->physaddr);
8010326e:	8d 86 00 00 00 80    	lea    -0x80000000(%esi),%eax
80103274:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  if(memcmp(conf, "PCMP", 4) != 0)
80103277:	6a 04                	push   $0x4
80103279:	68 e0 71 10 80       	push   $0x801071e0
8010327e:	50                   	push   %eax
8010327f:	e8 9c 12 00 00       	call   80104520 <memcmp>
80103284:	83 c4 10             	add    $0x10,%esp
80103287:	89 c2                	mov    %eax,%edx
80103289:	85 c0                	test   %eax,%eax
8010328b:	0f 85 be 00 00 00    	jne    8010334f <mpinit+0x13f>
  if(conf->version != 1 && conf->version != 4)
80103291:	0f b6 86 06 00 00 80 	movzbl -0x7ffffffa(%esi),%eax
80103298:	3c 01                	cmp    $0x1,%al
8010329a:	74 08                	je     801032a4 <mpinit+0x94>
8010329c:	3c 04                	cmp    $0x4,%al
8010329e:	0f 85 ab 00 00 00    	jne    8010334f <mpinit+0x13f>
  if(sum((uchar*)conf, conf->length) != 0)
801032a4:	0f b7 be 04 00 00 80 	movzwl -0x7ffffffc(%esi),%edi
  for(i=0; i<len; i++)
801032ab:	66 85 ff             	test   %di,%di
801032ae:	74 20                	je     801032d0 <mpinit+0xc0>
801032b0:	89 f0                	mov    %esi,%eax
801032b2:	01 f7                	add    %esi,%edi
801032b4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    sum += addr[i];
801032b8:	0f b6 88 00 00 00 80 	movzbl -0x80000000(%eax),%ecx
  for(i=0; i<len; i++)
801032bf:	83 c0 01             	add    $0x1,%eax
    sum += addr[i];
801032c2:	01 ca                	add    %ecx,%edx
  for(i=0; i<len; i++)
801032c4:	39 f8                	cmp    %edi,%eax
801032c6:	75 f0                	jne    801032b8 <mpinit+0xa8>
  if(sum((uchar*)conf, conf->length) != 0)
801032c8:	84 d2                	test   %dl,%dl
801032ca:	0f 85 7f 00 00 00    	jne    8010334f <mpinit+0x13f>
  struct mpproc *proc;
  struct mpioapic *ioapic;

  if((conf = mpconfig(&mp)) == 0)
    return;
  ismp = 1;
801032d0:	c7 05 c4 12 11 80 01 	movl   $0x1,0x801112c4
801032d7:	00 00 00 
  lapic = (uint*)conf->lapicaddr;
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
801032da:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  lapic = (uint*)conf->lapicaddr;
801032dd:	8b 86 24 00 00 80    	mov    -0x7fffffdc(%esi),%eax
801032e3:	a3 dc 11 11 80       	mov    %eax,0x801111dc
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
801032e8:	0f b7 8e 04 00 00 80 	movzwl -0x7ffffffc(%esi),%ecx
801032ef:	8d 86 2c 00 00 80    	lea    -0x7fffffd4(%esi),%eax
801032f5:	01 cf                	add    %ecx,%edi
801032f7:	89 f9                	mov    %edi,%ecx
801032f9:	39 f8                	cmp    %edi,%eax
801032fb:	72 0e                	jb     8010330b <mpinit+0xfb>
801032fd:	eb 35                	jmp    80103334 <mpinit+0x124>
801032ff:	90                   	nop
    switch(*p){
80103300:	84 d2                	test   %dl,%dl
80103302:	74 6c                	je     80103370 <mpinit+0x160>
      p += sizeof(struct mpioapic);
      continue;
    case MPBUS:
    case MPIOINTR:
    case MPLINTR:
      p += 8;
80103304:	83 c0 08             	add    $0x8,%eax
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
80103307:	39 c8                	cmp    %ecx,%eax
80103309:	73 20                	jae    8010332b <mpinit+0x11b>
    switch(*p){
8010330b:	0f b6 10             	movzbl (%eax),%edx
8010330e:	80 fa 02             	cmp    $0x2,%dl
80103311:	74 4d                	je     80103360 <mpinit+0x150>
80103313:	76 eb                	jbe    80103300 <mpinit+0xf0>
80103315:	83 ea 03             	sub    $0x3,%edx
80103318:	80 fa 01             	cmp    $0x1,%dl
8010331b:	76 e7                	jbe    80103304 <mpinit+0xf4>
      continue;
    default:
      ismp = 0;
8010331d:	c7 05 c4 12 11 80 00 	movl   $0x0,0x801112c4
80103324:	00 00 00 
  for(p=(uchar*)(conf+1), e=(uchar*)conf+conf->length; p<e; ){
80103327:	39 c8                	cmp    %ecx,%eax
80103329:	72 e0                	jb     8010330b <mpinit+0xfb>
      break;
    }
  }
  if(!ismp){
8010332b:	a1 c4 12 11 80       	mov    0x801112c4,%eax
80103330:	85 c0                	test   %eax,%eax
80103332:	74 6c                	je     801033a0 <mpinit+0x190>
    lapic = 0;
    ioapicid = 0;
    return;
  }

  if(mp->imcrp){
80103334:	80 7b 0c 00          	cmpb   $0x0,0xc(%ebx)
80103338:	74 15                	je     8010334f <mpinit+0x13f>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010333a:	b8 70 00 00 00       	mov    $0x70,%eax
8010333f:	ba 22 00 00 00       	mov    $0x22,%edx
80103344:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80103345:	ba 23 00 00 00       	mov    $0x23,%edx
8010334a:	ec                   	in     (%dx),%al
    // Bochs doesn't support IMCR, so this doesn't run on Bochs.
    // But it would on real hardware.
    outb(0x22, 0x70);   // Select IMCR
    outb(0x23, inb(0x23) | 1);  // Mask external interrupts.
8010334b:	83 c8 01             	or     $0x1,%eax
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
8010334e:	ee                   	out    %al,(%dx)
  }
}
8010334f:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103352:	5b                   	pop    %ebx
80103353:	5e                   	pop    %esi
80103354:	5f                   	pop    %edi
80103355:	5d                   	pop    %ebp
80103356:	c3                   	ret
80103357:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010335e:	00 
8010335f:	90                   	nop
      ioapicid = ioapic->apicno;
80103360:	0f b6 50 01          	movzbl 0x1(%eax),%edx
      p += sizeof(struct mpioapic);
80103364:	83 c0 08             	add    $0x8,%eax
      ioapicid = ioapic->apicno;
80103367:	88 15 c0 12 11 80    	mov    %dl,0x801112c0
      continue;
8010336d:	eb 98                	jmp    80103307 <mpinit+0xf7>
8010336f:	90                   	nop
      if(ncpu < NCPU) {
80103370:	8b 35 c0 18 11 80    	mov    0x801118c0,%esi
80103376:	83 fe 07             	cmp    $0x7,%esi
80103379:	7f 19                	jg     80103394 <mpinit+0x184>
        cpus[ncpu].apicid = proc->apicid;  // apicid may differ from ncpu
8010337b:	69 fe bc 00 00 00    	imul   $0xbc,%esi,%edi
80103381:	0f b6 50 01          	movzbl 0x1(%eax),%edx
        ncpu++;
80103385:	83 c6 01             	add    $0x1,%esi
80103388:	89 35 c0 18 11 80    	mov    %esi,0x801118c0
        cpus[ncpu].apicid = proc->apicid;  // apicid may differ from ncpu
8010338e:	88 97 e0 12 11 80    	mov    %dl,-0x7feeed20(%edi)
      p += sizeof(struct mpproc);
80103394:	83 c0 14             	add    $0x14,%eax
      continue;
80103397:	e9 6b ff ff ff       	jmp    80103307 <mpinit+0xf7>
8010339c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    ncpu = 1;
801033a0:	c7 05 c0 18 11 80 01 	movl   $0x1,0x801118c0
801033a7:	00 00 00 
    lapic = 0;
801033aa:	c7 05 dc 11 11 80 00 	movl   $0x0,0x801111dc
801033b1:	00 00 00 
    ioapicid = 0;
801033b4:	c6 05 c0 12 11 80 00 	movb   $0x0,0x801112c0
}
801033bb:	8d 65 f4             	lea    -0xc(%ebp),%esp
801033be:	5b                   	pop    %ebx
801033bf:	5e                   	pop    %esi
801033c0:	5f                   	pop    %edi
801033c1:	5d                   	pop    %ebp
801033c2:	c3                   	ret
801033c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
{
801033c8:	bb 00 00 0f 80       	mov    $0x800f0000,%ebx
801033cd:	eb 0f                	jmp    801033de <mpinit+0x1ce>
801033cf:	90                   	nop
  for(p = addr; p < e; p += sizeof(struct mp))
801033d0:	89 f3                	mov    %esi,%ebx
801033d2:	81 fe 00 00 10 80    	cmp    $0x80100000,%esi
801033d8:	0f 84 71 ff ff ff    	je     8010334f <mpinit+0x13f>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
801033de:	83 ec 04             	sub    $0x4,%esp
801033e1:	8d 73 10             	lea    0x10(%ebx),%esi
801033e4:	6a 04                	push   $0x4
801033e6:	68 db 71 10 80       	push   $0x801071db
801033eb:	53                   	push   %ebx
801033ec:	e8 2f 11 00 00       	call   80104520 <memcmp>
801033f1:	83 c4 10             	add    $0x10,%esp
801033f4:	85 c0                	test   %eax,%eax
801033f6:	75 d8                	jne    801033d0 <mpinit+0x1c0>
801033f8:	89 da                	mov    %ebx,%edx
801033fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    sum += addr[i];
80103400:	0f b6 0a             	movzbl (%edx),%ecx
  for(i=0; i<len; i++)
80103403:	83 c2 01             	add    $0x1,%edx
    sum += addr[i];
80103406:	01 c8                	add    %ecx,%eax
  for(i=0; i<len; i++)
80103408:	39 f2                	cmp    %esi,%edx
8010340a:	75 f4                	jne    80103400 <mpinit+0x1f0>
    if(memcmp(p, "_MP_", 4) == 0 && sum(p, sizeof(struct mp)) == 0)
8010340c:	84 c0                	test   %al,%al
8010340e:	75 c0                	jne    801033d0 <mpinit+0x1c0>
80103410:	e9 4b fe ff ff       	jmp    80103260 <mpinit+0x50>
80103415:	66 90                	xchg   %ax,%ax
80103417:	66 90                	xchg   %ax,%ax
80103419:	66 90                	xchg   %ax,%ax
8010341b:	66 90                	xchg   %ax,%ax
8010341d:	66 90                	xchg   %ax,%ax
8010341f:	90                   	nop

80103420 <picenable>:
  outb(IO_PIC2+1, mask >> 8);
}

void
picenable(int irq)
{
80103420:	55                   	push   %ebp
  picsetmask(irqmask & ~(1<<irq));
80103421:	0f b7 05 00 a0 10 80 	movzwl 0x8010a000,%eax
{
80103428:	89 e5                	mov    %esp,%ebp
  picsetmask(irqmask & ~(1<<irq));
8010342a:	8b 55 08             	mov    0x8(%ebp),%edx
8010342d:	0f b3 d0             	btr    %edx,%eax
80103430:	ba 21 00 00 00       	mov    $0x21,%edx
  irqmask = mask;
80103435:	66 a3 00 a0 10 80    	mov    %ax,0x8010a000
8010343b:	ee                   	out    %al,(%dx)
8010343c:	ba a1 00 00 00       	mov    $0xa1,%edx
  outb(IO_PIC2+1, mask >> 8);
80103441:	66 c1 e8 08          	shr    $0x8,%ax
80103445:	ee                   	out    %al,(%dx)
}
80103446:	5d                   	pop    %ebp
80103447:	c3                   	ret
80103448:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010344f:	00 

80103450 <picinit>:

// Initialize the 8259A interrupt controllers.
void
picinit(void)
{
80103450:	55                   	push   %ebp
80103451:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80103456:	89 e5                	mov    %esp,%ebp
80103458:	57                   	push   %edi
80103459:	56                   	push   %esi
8010345a:	53                   	push   %ebx
8010345b:	bb 21 00 00 00       	mov    $0x21,%ebx
80103460:	89 da                	mov    %ebx,%edx
80103462:	ee                   	out    %al,(%dx)
80103463:	b9 a1 00 00 00       	mov    $0xa1,%ecx
80103468:	89 ca                	mov    %ecx,%edx
8010346a:	ee                   	out    %al,(%dx)
8010346b:	be 11 00 00 00       	mov    $0x11,%esi
80103470:	ba 20 00 00 00       	mov    $0x20,%edx
80103475:	89 f0                	mov    %esi,%eax
80103477:	ee                   	out    %al,(%dx)
80103478:	b8 20 00 00 00       	mov    $0x20,%eax
8010347d:	89 da                	mov    %ebx,%edx
8010347f:	ee                   	out    %al,(%dx)
80103480:	b8 04 00 00 00       	mov    $0x4,%eax
80103485:	ee                   	out    %al,(%dx)
80103486:	bf 03 00 00 00       	mov    $0x3,%edi
8010348b:	89 f8                	mov    %edi,%eax
8010348d:	ee                   	out    %al,(%dx)
8010348e:	ba a0 00 00 00       	mov    $0xa0,%edx
80103493:	89 f0                	mov    %esi,%eax
80103495:	ee                   	out    %al,(%dx)
80103496:	b8 28 00 00 00       	mov    $0x28,%eax
8010349b:	89 ca                	mov    %ecx,%edx
8010349d:	ee                   	out    %al,(%dx)
8010349e:	b8 02 00 00 00       	mov    $0x2,%eax
801034a3:	ee                   	out    %al,(%dx)
801034a4:	89 f8                	mov    %edi,%eax
801034a6:	ee                   	out    %al,(%dx)
801034a7:	bf 68 00 00 00       	mov    $0x68,%edi
801034ac:	ba 20 00 00 00       	mov    $0x20,%edx
801034b1:	89 f8                	mov    %edi,%eax
801034b3:	ee                   	out    %al,(%dx)
801034b4:	be 0a 00 00 00       	mov    $0xa,%esi
801034b9:	89 f0                	mov    %esi,%eax
801034bb:	ee                   	out    %al,(%dx)
801034bc:	ba a0 00 00 00       	mov    $0xa0,%edx
801034c1:	89 f8                	mov    %edi,%eax
801034c3:	ee                   	out    %al,(%dx)
801034c4:	89 f0                	mov    %esi,%eax
801034c6:	ee                   	out    %al,(%dx)
  outb(IO_PIC1, 0x0a);             // read IRR by default

  outb(IO_PIC2, 0x68);             // OCW3
  outb(IO_PIC2, 0x0a);             // OCW3

  if(irqmask != 0xFFFF)
801034c7:	0f b7 05 00 a0 10 80 	movzwl 0x8010a000,%eax
801034ce:	66 83 f8 ff          	cmp    $0xffff,%ax
801034d2:	74 0a                	je     801034de <picinit+0x8e>
801034d4:	89 da                	mov    %ebx,%edx
801034d6:	ee                   	out    %al,(%dx)
  outb(IO_PIC2+1, mask >> 8);
801034d7:	66 c1 e8 08          	shr    $0x8,%ax
801034db:	89 ca                	mov    %ecx,%edx
801034dd:	ee                   	out    %al,(%dx)
    picsetmask(irqmask);
}
801034de:	5b                   	pop    %ebx
801034df:	5e                   	pop    %esi
801034e0:	5f                   	pop    %edi
801034e1:	5d                   	pop    %ebp
801034e2:	c3                   	ret
801034e3:	66 90                	xchg   %ax,%ax
801034e5:	66 90                	xchg   %ax,%ax
801034e7:	66 90                	xchg   %ax,%ax
801034e9:	66 90                	xchg   %ax,%ax
801034eb:	66 90                	xchg   %ax,%ax
801034ed:	66 90                	xchg   %ax,%ax
801034ef:	90                   	nop

801034f0 <pipealloc>:
  int writeopen;  // write fd is still open
};

int
pipealloc(struct file **f0, struct file **f1)
{
801034f0:	55                   	push   %ebp
801034f1:	89 e5                	mov    %esp,%ebp
801034f3:	57                   	push   %edi
801034f4:	56                   	push   %esi
801034f5:	53                   	push   %ebx
801034f6:	83 ec 0c             	sub    $0xc,%esp
801034f9:	8b 75 08             	mov    0x8(%ebp),%esi
801034fc:	8b 7d 0c             	mov    0xc(%ebp),%edi
  struct pipe *p;

  p = 0;
  *f0 = *f1 = 0;
801034ff:	c7 07 00 00 00 00    	movl   $0x0,(%edi)
80103505:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
  if((*f0 = filealloc()) == 0 || (*f1 = filealloc()) == 0)
8010350b:	e8 10 d9 ff ff       	call   80100e20 <filealloc>
80103510:	89 06                	mov    %eax,(%esi)
80103512:	85 c0                	test   %eax,%eax
80103514:	0f 84 a5 00 00 00    	je     801035bf <pipealloc+0xcf>
8010351a:	e8 01 d9 ff ff       	call   80100e20 <filealloc>
8010351f:	89 07                	mov    %eax,(%edi)
80103521:	85 c0                	test   %eax,%eax
80103523:	0f 84 84 00 00 00    	je     801035ad <pipealloc+0xbd>
    goto bad;
  if((p = (struct pipe*)kalloc()) == 0)
80103529:	e8 c2 f0 ff ff       	call   801025f0 <kalloc>
8010352e:	89 c3                	mov    %eax,%ebx
80103530:	85 c0                	test   %eax,%eax
80103532:	0f 84 a0 00 00 00    	je     801035d8 <pipealloc+0xe8>
    goto bad;
  p->readopen = 1;
80103538:	c7 80 3c 02 00 00 01 	movl   $0x1,0x23c(%eax)
8010353f:	00 00 00 
  p->writeopen = 1;
  p->nwrite = 0;
  p->nread = 0;
  initlock(&p->lock, "pipe");
80103542:	83 ec 08             	sub    $0x8,%esp
  p->writeopen = 1;
80103545:	c7 80 40 02 00 00 01 	movl   $0x1,0x240(%eax)
8010354c:	00 00 00 
  p->nwrite = 0;
8010354f:	c7 80 38 02 00 00 00 	movl   $0x0,0x238(%eax)
80103556:	00 00 00 
  p->nread = 0;
80103559:	c7 80 34 02 00 00 00 	movl   $0x0,0x234(%eax)
80103560:	00 00 00 
  initlock(&p->lock, "pipe");
80103563:	68 e5 71 10 80       	push   $0x801071e5
80103568:	50                   	push   %eax
80103569:	e8 d2 0c 00 00       	call   80104240 <initlock>
  (*f0)->type = FD_PIPE;
8010356e:	8b 06                	mov    (%esi),%eax
  (*f0)->pipe = p;
  (*f1)->type = FD_PIPE;
  (*f1)->readable = 0;
  (*f1)->writable = 1;
  (*f1)->pipe = p;
  return 0;
80103570:	83 c4 10             	add    $0x10,%esp
  (*f0)->type = FD_PIPE;
80103573:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  (*f0)->readable = 1;
80103579:	8b 06                	mov    (%esi),%eax
8010357b:	c6 40 08 01          	movb   $0x1,0x8(%eax)
  (*f0)->writable = 0;
8010357f:	8b 06                	mov    (%esi),%eax
80103581:	c6 40 09 00          	movb   $0x0,0x9(%eax)
  (*f0)->pipe = p;
80103585:	8b 06                	mov    (%esi),%eax
80103587:	89 58 0c             	mov    %ebx,0xc(%eax)
  (*f1)->type = FD_PIPE;
8010358a:	8b 07                	mov    (%edi),%eax
8010358c:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  (*f1)->readable = 0;
80103592:	8b 07                	mov    (%edi),%eax
80103594:	c6 40 08 00          	movb   $0x0,0x8(%eax)
  (*f1)->writable = 1;
80103598:	8b 07                	mov    (%edi),%eax
8010359a:	c6 40 09 01          	movb   $0x1,0x9(%eax)
  (*f1)->pipe = p;
8010359e:	8b 07                	mov    (%edi),%eax
801035a0:	89 58 0c             	mov    %ebx,0xc(%eax)
  return 0;
801035a3:	31 c0                	xor    %eax,%eax
  if(*f0)
    fileclose(*f0);
  if(*f1)
    fileclose(*f1);
  return -1;
}
801035a5:	8d 65 f4             	lea    -0xc(%ebp),%esp
801035a8:	5b                   	pop    %ebx
801035a9:	5e                   	pop    %esi
801035aa:	5f                   	pop    %edi
801035ab:	5d                   	pop    %ebp
801035ac:	c3                   	ret
  if(*f0)
801035ad:	8b 06                	mov    (%esi),%eax
801035af:	85 c0                	test   %eax,%eax
801035b1:	74 1e                	je     801035d1 <pipealloc+0xe1>
    fileclose(*f0);
801035b3:	83 ec 0c             	sub    $0xc,%esp
801035b6:	50                   	push   %eax
801035b7:	e8 24 d9 ff ff       	call   80100ee0 <fileclose>
801035bc:	83 c4 10             	add    $0x10,%esp
  if(*f1)
801035bf:	8b 07                	mov    (%edi),%eax
801035c1:	85 c0                	test   %eax,%eax
801035c3:	74 0c                	je     801035d1 <pipealloc+0xe1>
    fileclose(*f1);
801035c5:	83 ec 0c             	sub    $0xc,%esp
801035c8:	50                   	push   %eax
801035c9:	e8 12 d9 ff ff       	call   80100ee0 <fileclose>
801035ce:	83 c4 10             	add    $0x10,%esp
  return -1;
801035d1:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
801035d6:	eb cd                	jmp    801035a5 <pipealloc+0xb5>
  if(*f0)
801035d8:	8b 06                	mov    (%esi),%eax
801035da:	85 c0                	test   %eax,%eax
801035dc:	75 d5                	jne    801035b3 <pipealloc+0xc3>
801035de:	eb df                	jmp    801035bf <pipealloc+0xcf>

801035e0 <pipeclose>:

void
pipeclose(struct pipe *p, int writable)
{
801035e0:	55                   	push   %ebp
801035e1:	89 e5                	mov    %esp,%ebp
801035e3:	56                   	push   %esi
801035e4:	53                   	push   %ebx
801035e5:	8b 5d 08             	mov    0x8(%ebp),%ebx
801035e8:	8b 75 0c             	mov    0xc(%ebp),%esi
  acquire(&p->lock);
801035eb:	83 ec 0c             	sub    $0xc,%esp
801035ee:	53                   	push   %ebx
801035ef:	e8 6c 0c 00 00       	call   80104260 <acquire>
  if(writable){
801035f4:	83 c4 10             	add    $0x10,%esp
801035f7:	85 f6                	test   %esi,%esi
801035f9:	74 65                	je     80103660 <pipeclose+0x80>
    p->writeopen = 0;
    wakeup(&p->nread);
801035fb:	83 ec 0c             	sub    $0xc,%esp
801035fe:	8d 83 34 02 00 00    	lea    0x234(%ebx),%eax
    p->writeopen = 0;
80103604:	c7 83 40 02 00 00 00 	movl   $0x0,0x240(%ebx)
8010360b:	00 00 00 
    wakeup(&p->nread);
8010360e:	50                   	push   %eax
8010360f:	e8 8c 0a 00 00       	call   801040a0 <wakeup>
80103614:	83 c4 10             	add    $0x10,%esp
  } else {
    p->readopen = 0;
    wakeup(&p->nwrite);
  }
  if(p->readopen == 0 && p->writeopen == 0){
80103617:	8b 93 3c 02 00 00    	mov    0x23c(%ebx),%edx
8010361d:	85 d2                	test   %edx,%edx
8010361f:	75 0a                	jne    8010362b <pipeclose+0x4b>
80103621:	8b 83 40 02 00 00    	mov    0x240(%ebx),%eax
80103627:	85 c0                	test   %eax,%eax
80103629:	74 15                	je     80103640 <pipeclose+0x60>
    release(&p->lock);
    kfree((char*)p);
  } else
    release(&p->lock);
8010362b:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
8010362e:	8d 65 f8             	lea    -0x8(%ebp),%esp
80103631:	5b                   	pop    %ebx
80103632:	5e                   	pop    %esi
80103633:	5d                   	pop    %ebp
    release(&p->lock);
80103634:	e9 57 0e 00 00       	jmp    80104490 <release>
80103639:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    release(&p->lock);
80103640:	83 ec 0c             	sub    $0xc,%esp
80103643:	53                   	push   %ebx
80103644:	e8 47 0e 00 00       	call   80104490 <release>
    kfree((char*)p);
80103649:	83 c4 10             	add    $0x10,%esp
8010364c:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
8010364f:	8d 65 f8             	lea    -0x8(%ebp),%esp
80103652:	5b                   	pop    %ebx
80103653:	5e                   	pop    %esi
80103654:	5d                   	pop    %ebp
    kfree((char*)p);
80103655:	e9 d6 ed ff ff       	jmp    80102430 <kfree>
8010365a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    wakeup(&p->nwrite);
80103660:	83 ec 0c             	sub    $0xc,%esp
80103663:	8d 83 38 02 00 00    	lea    0x238(%ebx),%eax
    p->readopen = 0;
80103669:	c7 83 3c 02 00 00 00 	movl   $0x0,0x23c(%ebx)
80103670:	00 00 00 
    wakeup(&p->nwrite);
80103673:	50                   	push   %eax
80103674:	e8 27 0a 00 00       	call   801040a0 <wakeup>
80103679:	83 c4 10             	add    $0x10,%esp
8010367c:	eb 99                	jmp    80103617 <pipeclose+0x37>
8010367e:	66 90                	xchg   %ax,%ax

80103680 <pipewrite>:

//PAGEBREAK: 40
int
pipewrite(struct pipe *p, char *addr, int n)
{
80103680:	55                   	push   %ebp
80103681:	89 e5                	mov    %esp,%ebp
80103683:	57                   	push   %edi
80103684:	56                   	push   %esi
80103685:	53                   	push   %ebx
80103686:	83 ec 28             	sub    $0x28,%esp
80103689:	8b 5d 08             	mov    0x8(%ebp),%ebx
8010368c:	8b 7d 10             	mov    0x10(%ebp),%edi
  int i;

  acquire(&p->lock);
8010368f:	53                   	push   %ebx
80103690:	e8 cb 0b 00 00       	call   80104260 <acquire>
  for(i = 0; i < n; i++){
80103695:	83 c4 10             	add    $0x10,%esp
80103698:	85 ff                	test   %edi,%edi
8010369a:	0f 8e ce 00 00 00    	jle    8010376e <pipewrite+0xee>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
801036a0:	8b 83 38 02 00 00    	mov    0x238(%ebx),%eax
801036a6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
801036a9:	89 7d 10             	mov    %edi,0x10(%ebp)
801036ac:	89 45 e4             	mov    %eax,-0x1c(%ebp)
801036af:	8d 34 39             	lea    (%ecx,%edi,1),%esi
801036b2:	89 75 e0             	mov    %esi,-0x20(%ebp)
      if(p->readopen == 0 || proc->killed){
        release(&p->lock);
        return -1;
      }
      wakeup(&p->nread);
801036b5:	8d b3 34 02 00 00    	lea    0x234(%ebx),%esi
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
801036bb:	8b 83 34 02 00 00    	mov    0x234(%ebx),%eax
      sleep(&p->nwrite, &p->lock);  //DOC: pipewrite-sleep
801036c1:	8d bb 38 02 00 00    	lea    0x238(%ebx),%edi
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
801036c7:	8d 90 00 02 00 00    	lea    0x200(%eax),%edx
801036cd:	39 55 e4             	cmp    %edx,-0x1c(%ebp)
801036d0:	0f 85 b6 00 00 00    	jne    8010378c <pipewrite+0x10c>
801036d6:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
801036d9:	eb 3e                	jmp    80103719 <pipewrite+0x99>
801036db:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      if(p->readopen == 0 || proc->killed){
801036e0:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
801036e7:	8b 4a 24             	mov    0x24(%edx),%ecx
801036ea:	85 c9                	test   %ecx,%ecx
801036ec:	75 35                	jne    80103723 <pipewrite+0xa3>
      wakeup(&p->nread);
801036ee:	83 ec 0c             	sub    $0xc,%esp
801036f1:	56                   	push   %esi
801036f2:	e8 a9 09 00 00       	call   801040a0 <wakeup>
      sleep(&p->nwrite, &p->lock);  //DOC: pipewrite-sleep
801036f7:	58                   	pop    %eax
801036f8:	5a                   	pop    %edx
801036f9:	53                   	push   %ebx
801036fa:	57                   	push   %edi
801036fb:	e8 e0 08 00 00       	call   80103fe0 <sleep>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
80103700:	8b 83 34 02 00 00    	mov    0x234(%ebx),%eax
80103706:	8b 93 38 02 00 00    	mov    0x238(%ebx),%edx
8010370c:	83 c4 10             	add    $0x10,%esp
8010370f:	8d 88 00 02 00 00    	lea    0x200(%eax),%ecx
80103715:	39 ca                	cmp    %ecx,%edx
80103717:	75 27                	jne    80103740 <pipewrite+0xc0>
      if(p->readopen == 0 || proc->killed){
80103719:	8b 83 3c 02 00 00    	mov    0x23c(%ebx),%eax
8010371f:	85 c0                	test   %eax,%eax
80103721:	75 bd                	jne    801036e0 <pipewrite+0x60>
        release(&p->lock);
80103723:	83 ec 0c             	sub    $0xc,%esp
80103726:	53                   	push   %ebx
80103727:	e8 64 0d 00 00       	call   80104490 <release>
        return -1;
8010372c:	83 c4 10             	add    $0x10,%esp
8010372f:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
  }
  wakeup(&p->nread);  //DOC: pipewrite-wakeup1
  release(&p->lock);
  return n;
}
80103734:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103737:	5b                   	pop    %ebx
80103738:	5e                   	pop    %esi
80103739:	5f                   	pop    %edi
8010373a:	5d                   	pop    %ebp
8010373b:	c3                   	ret
8010373c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80103740:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
80103743:	8d 42 01             	lea    0x1(%edx),%eax
80103746:	81 e2 ff 01 00 00    	and    $0x1ff,%edx
  for(i = 0; i < n; i++){
8010374c:	83 c1 01             	add    $0x1,%ecx
    p->data[p->nwrite++ % PIPESIZE] = addr[i];
8010374f:	89 83 38 02 00 00    	mov    %eax,0x238(%ebx)
80103755:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80103758:	0f b6 41 ff          	movzbl -0x1(%ecx),%eax
8010375c:	88 44 13 34          	mov    %al,0x34(%ebx,%edx,1)
  for(i = 0; i < n; i++){
80103760:	8b 45 e0             	mov    -0x20(%ebp),%eax
80103763:	39 c1                	cmp    %eax,%ecx
80103765:	0f 85 50 ff ff ff    	jne    801036bb <pipewrite+0x3b>
8010376b:	8b 7d 10             	mov    0x10(%ebp),%edi
  wakeup(&p->nread);  //DOC: pipewrite-wakeup1
8010376e:	83 ec 0c             	sub    $0xc,%esp
80103771:	8d 83 34 02 00 00    	lea    0x234(%ebx),%eax
80103777:	50                   	push   %eax
80103778:	e8 23 09 00 00       	call   801040a0 <wakeup>
  release(&p->lock);
8010377d:	89 1c 24             	mov    %ebx,(%esp)
80103780:	e8 0b 0d 00 00       	call   80104490 <release>
  return n;
80103785:	83 c4 10             	add    $0x10,%esp
80103788:	89 f8                	mov    %edi,%eax
8010378a:	eb a8                	jmp    80103734 <pipewrite+0xb4>
    while(p->nwrite == p->nread + PIPESIZE){  //DOC: pipewrite-full
8010378c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
8010378f:	eb b2                	jmp    80103743 <pipewrite+0xc3>
80103791:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103798:	00 
80103799:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

801037a0 <piperead>:

int
piperead(struct pipe *p, char *addr, int n)
{
801037a0:	55                   	push   %ebp
801037a1:	89 e5                	mov    %esp,%ebp
801037a3:	57                   	push   %edi
801037a4:	56                   	push   %esi
801037a5:	53                   	push   %ebx
801037a6:	83 ec 18             	sub    $0x18,%esp
801037a9:	8b 75 08             	mov    0x8(%ebp),%esi
801037ac:	8b 7d 0c             	mov    0xc(%ebp),%edi
  int i;

  acquire(&p->lock);
801037af:	56                   	push   %esi
801037b0:	8d 9e 34 02 00 00    	lea    0x234(%esi),%ebx
801037b6:	e8 a5 0a 00 00       	call   80104260 <acquire>
  while(p->nread == p->nwrite && p->writeopen){  //DOC: pipe-empty
801037bb:	8b 96 34 02 00 00    	mov    0x234(%esi),%edx
801037c1:	83 c4 10             	add    $0x10,%esp
801037c4:	3b 96 38 02 00 00    	cmp    0x238(%esi),%edx
801037ca:	74 31                	je     801037fd <piperead+0x5d>
801037cc:	eb 39                	jmp    80103807 <piperead+0x67>
801037ce:	66 90                	xchg   %ax,%ax
    if(proc->killed){
801037d0:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
801037d7:	8b 42 24             	mov    0x24(%edx),%eax
801037da:	85 c0                	test   %eax,%eax
801037dc:	0f 85 8e 00 00 00    	jne    80103870 <piperead+0xd0>
      release(&p->lock);
      return -1;
    }
    sleep(&p->nread, &p->lock); //DOC: piperead-sleep
801037e2:	83 ec 08             	sub    $0x8,%esp
801037e5:	56                   	push   %esi
801037e6:	53                   	push   %ebx
801037e7:	e8 f4 07 00 00       	call   80103fe0 <sleep>
  while(p->nread == p->nwrite && p->writeopen){  //DOC: pipe-empty
801037ec:	8b 96 34 02 00 00    	mov    0x234(%esi),%edx
801037f2:	83 c4 10             	add    $0x10,%esp
801037f5:	3b 96 38 02 00 00    	cmp    0x238(%esi),%edx
801037fb:	75 0a                	jne    80103807 <piperead+0x67>
801037fd:	8b 86 40 02 00 00    	mov    0x240(%esi),%eax
80103803:	85 c0                	test   %eax,%eax
80103805:	75 c9                	jne    801037d0 <piperead+0x30>
  }
  for(i = 0; i < n; i++){  //DOC: piperead-copy
80103807:	8b 4d 10             	mov    0x10(%ebp),%ecx
8010380a:	31 db                	xor    %ebx,%ebx
8010380c:	85 c9                	test   %ecx,%ecx
8010380e:	7f 2d                	jg     8010383d <piperead+0x9d>
80103810:	eb 33                	jmp    80103845 <piperead+0xa5>
80103812:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    if(p->nread == p->nwrite)
      break;
    addr[i] = p->data[p->nread++ % PIPESIZE];
80103818:	8d 4a 01             	lea    0x1(%edx),%ecx
8010381b:	81 e2 ff 01 00 00    	and    $0x1ff,%edx
80103821:	89 8e 34 02 00 00    	mov    %ecx,0x234(%esi)
80103827:	0f b6 54 16 34       	movzbl 0x34(%esi,%edx,1),%edx
8010382c:	88 14 1f             	mov    %dl,(%edi,%ebx,1)
  for(i = 0; i < n; i++){  //DOC: piperead-copy
8010382f:	83 c3 01             	add    $0x1,%ebx
80103832:	39 5d 10             	cmp    %ebx,0x10(%ebp)
80103835:	74 0e                	je     80103845 <piperead+0xa5>
80103837:	8b 96 34 02 00 00    	mov    0x234(%esi),%edx
    if(p->nread == p->nwrite)
8010383d:	3b 96 38 02 00 00    	cmp    0x238(%esi),%edx
80103843:	75 d3                	jne    80103818 <piperead+0x78>
  }
  wakeup(&p->nwrite);  //DOC: piperead-wakeup
80103845:	83 ec 0c             	sub    $0xc,%esp
80103848:	8d 96 38 02 00 00    	lea    0x238(%esi),%edx
8010384e:	52                   	push   %edx
8010384f:	e8 4c 08 00 00       	call   801040a0 <wakeup>
  release(&p->lock);
80103854:	89 34 24             	mov    %esi,(%esp)
80103857:	e8 34 0c 00 00       	call   80104490 <release>
  return i;
8010385c:	83 c4 10             	add    $0x10,%esp
}
8010385f:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103862:	89 d8                	mov    %ebx,%eax
80103864:	5b                   	pop    %ebx
80103865:	5e                   	pop    %esi
80103866:	5f                   	pop    %edi
80103867:	5d                   	pop    %ebp
80103868:	c3                   	ret
80103869:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      release(&p->lock);
80103870:	83 ec 0c             	sub    $0xc,%esp
      return -1;
80103873:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
      release(&p->lock);
80103878:	56                   	push   %esi
80103879:	e8 12 0c 00 00       	call   80104490 <release>
      return -1;
8010387e:	83 c4 10             	add    $0x10,%esp
}
80103881:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103884:	89 d8                	mov    %ebx,%eax
80103886:	5b                   	pop    %ebx
80103887:	5e                   	pop    %esi
80103888:	5f                   	pop    %edi
80103889:	5d                   	pop    %ebp
8010388a:	c3                   	ret
8010388b:	66 90                	xchg   %ax,%ax
8010388d:	66 90                	xchg   %ax,%ax
8010388f:	90                   	nop

80103890 <allocproc>:
// state required to run in the kernel.
// Otherwise return 0.
// Must hold ptable.lock.
static struct proc*
allocproc(void)
{
80103890:	55                   	push   %ebp
80103891:	89 e5                	mov    %esp,%ebp
80103893:	53                   	push   %ebx
  struct proc *p;
  char *sp;

  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103894:	bb 14 19 11 80       	mov    $0x80111914,%ebx
{
80103899:	83 ec 04             	sub    $0x4,%esp
8010389c:	eb 0d                	jmp    801038ab <allocproc+0x1b>
8010389e:	66 90                	xchg   %ax,%ax
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
801038a0:	83 c3 7c             	add    $0x7c,%ebx
801038a3:	81 fb 14 38 11 80    	cmp    $0x80113814,%ebx
801038a9:	74 6b                	je     80103916 <allocproc+0x86>
    if(p->state == UNUSED)
801038ab:	8b 43 0c             	mov    0xc(%ebx),%eax
801038ae:	85 c0                	test   %eax,%eax
801038b0:	75 ee                	jne    801038a0 <allocproc+0x10>
      goto found;
  return 0;

found:
  p->state = EMBRYO;
  p->pid = nextpid++;
801038b2:	a1 08 a0 10 80       	mov    0x8010a008,%eax
  p->state = EMBRYO;
801038b7:	c7 43 0c 01 00 00 00 	movl   $0x1,0xc(%ebx)
  p->pid = nextpid++;
801038be:	89 43 10             	mov    %eax,0x10(%ebx)
801038c1:	8d 50 01             	lea    0x1(%eax),%edx
801038c4:	89 15 08 a0 10 80    	mov    %edx,0x8010a008

  // Allocate kernel stack.
  if((p->kstack = kalloc()) == 0){
801038ca:	e8 21 ed ff ff       	call   801025f0 <kalloc>
801038cf:	89 43 08             	mov    %eax,0x8(%ebx)
801038d2:	85 c0                	test   %eax,%eax
801038d4:	74 39                	je     8010390f <allocproc+0x7f>
    return 0;
  }
  sp = p->kstack + KSTACKSIZE;

  // Leave room for trap frame.
  sp -= sizeof *p->tf;
801038d6:	8d 90 b4 0f 00 00    	lea    0xfb4(%eax),%edx
  sp -= 4;
  *(uint*)sp = (uint)trapret;

  sp -= sizeof *p->context;
  p->context = (struct context*)sp;
  memset(p->context, 0, sizeof *p->context);
801038dc:	83 ec 04             	sub    $0x4,%esp
  sp -= sizeof *p->context;
801038df:	05 9c 0f 00 00       	add    $0xf9c,%eax
  sp -= sizeof *p->tf;
801038e4:	89 53 18             	mov    %edx,0x18(%ebx)
  *(uint*)sp = (uint)trapret;
801038e7:	c7 40 14 0e 57 10 80 	movl   $0x8010570e,0x14(%eax)
  p->context = (struct context*)sp;
801038ee:	89 43 1c             	mov    %eax,0x1c(%ebx)
  memset(p->context, 0, sizeof *p->context);
801038f1:	6a 14                	push   $0x14
801038f3:	6a 00                	push   $0x0
801038f5:	50                   	push   %eax
801038f6:	e8 e5 0b 00 00       	call   801044e0 <memset>
  p->context->eip = (uint)forkret;
801038fb:	8b 43 1c             	mov    0x1c(%ebx),%eax

  return p;
801038fe:	83 c4 10             	add    $0x10,%esp
  p->context->eip = (uint)forkret;
80103901:	c7 40 10 20 39 10 80 	movl   $0x80103920,0x10(%eax)
}
80103908:	89 d8                	mov    %ebx,%eax
8010390a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
8010390d:	c9                   	leave
8010390e:	c3                   	ret
    p->state = UNUSED;
8010390f:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
  return 0;
80103916:	31 db                	xor    %ebx,%ebx
}
80103918:	89 d8                	mov    %ebx,%eax
8010391a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
8010391d:	c9                   	leave
8010391e:	c3                   	ret
8010391f:	90                   	nop

80103920 <forkret>:

// A fork child's very first scheduling by scheduler()
// will swtch here.  "Return" to user space.
void
forkret(void)
{
80103920:	55                   	push   %ebp
80103921:	89 e5                	mov    %esp,%ebp
80103923:	83 ec 14             	sub    $0x14,%esp
  static int first = 1;
  // Still holding ptable.lock from scheduler.
  release(&ptable.lock);
80103926:	68 e0 18 11 80       	push   $0x801118e0
8010392b:	e8 60 0b 00 00       	call   80104490 <release>

  if (first) {
80103930:	a1 04 a0 10 80       	mov    0x8010a004,%eax
80103935:	83 c4 10             	add    $0x10,%esp
80103938:	85 c0                	test   %eax,%eax
8010393a:	75 04                	jne    80103940 <forkret+0x20>
    iinit(ROOTDEV);
    initlog(ROOTDEV);
  }

  // Return to "caller", actually trapret (see allocproc).
}
8010393c:	c9                   	leave
8010393d:	c3                   	ret
8010393e:	66 90                	xchg   %ax,%ax
    first = 0;
80103940:	c7 05 04 a0 10 80 00 	movl   $0x0,0x8010a004
80103947:	00 00 00 
    iinit(ROOTDEV);
8010394a:	83 ec 0c             	sub    $0xc,%esp
8010394d:	6a 01                	push   $0x1
8010394f:	e8 0c dc ff ff       	call   80101560 <iinit>
    initlog(ROOTDEV);
80103954:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
8010395b:	e8 40 f3 ff ff       	call   80102ca0 <initlog>
}
80103960:	83 c4 10             	add    $0x10,%esp
80103963:	c9                   	leave
80103964:	c3                   	ret
80103965:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010396c:	00 
8010396d:	8d 76 00             	lea    0x0(%esi),%esi

80103970 <pinit>:
{
80103970:	55                   	push   %ebp
80103971:	89 e5                	mov    %esp,%ebp
80103973:	83 ec 10             	sub    $0x10,%esp
  initlock(&ptable.lock, "ptable");
80103976:	68 ea 71 10 80       	push   $0x801071ea
8010397b:	68 e0 18 11 80       	push   $0x801118e0
80103980:	e8 bb 08 00 00       	call   80104240 <initlock>
}
80103985:	83 c4 10             	add    $0x10,%esp
80103988:	c9                   	leave
80103989:	c3                   	ret
8010398a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80103990 <userinit>:
{
80103990:	55                   	push   %ebp
80103991:	89 e5                	mov    %esp,%ebp
80103993:	53                   	push   %ebx
80103994:	83 ec 10             	sub    $0x10,%esp
  acquire(&ptable.lock);
80103997:	68 e0 18 11 80       	push   $0x801118e0
8010399c:	e8 bf 08 00 00       	call   80104260 <acquire>
  p = allocproc();
801039a1:	e8 ea fe ff ff       	call   80103890 <allocproc>
801039a6:	89 c3                	mov    %eax,%ebx
  initproc = p;
801039a8:	a3 bc a5 10 80       	mov    %eax,0x8010a5bc
  if((p->pgdir = setupkvm()) == 0)
801039ad:	e8 ee 2e 00 00       	call   801068a0 <setupkvm>
801039b2:	83 c4 10             	add    $0x10,%esp
801039b5:	89 43 04             	mov    %eax,0x4(%ebx)
801039b8:	85 c0                	test   %eax,%eax
801039ba:	0f 84 b1 00 00 00    	je     80103a71 <userinit+0xe1>
  inituvm(p->pgdir, _binary_initcode_start, (int)_binary_initcode_size);
801039c0:	83 ec 04             	sub    $0x4,%esp
801039c3:	68 2c 00 00 00       	push   $0x2c
801039c8:	68 60 a4 10 80       	push   $0x8010a460
801039cd:	50                   	push   %eax
801039ce:	e8 0d 30 00 00       	call   801069e0 <inituvm>
  memset(p->tf, 0, sizeof(*p->tf));
801039d3:	83 c4 0c             	add    $0xc,%esp
  p->sz = PGSIZE;
801039d6:	c7 03 00 10 00 00    	movl   $0x1000,(%ebx)
  memset(p->tf, 0, sizeof(*p->tf));
801039dc:	6a 4c                	push   $0x4c
801039de:	6a 00                	push   $0x0
801039e0:	ff 73 18             	push   0x18(%ebx)
801039e3:	e8 f8 0a 00 00       	call   801044e0 <memset>
  p->tf->cs = (SEG_UCODE << 3) | DPL_USER;
801039e8:	8b 43 18             	mov    0x18(%ebx),%eax
801039eb:	ba 23 00 00 00       	mov    $0x23,%edx
  safestrcpy(p->name, "initcode", sizeof(p->name));
801039f0:	83 c4 0c             	add    $0xc,%esp
  p->tf->ds = (SEG_UDATA << 3) | DPL_USER;
801039f3:	b9 2b 00 00 00       	mov    $0x2b,%ecx
  p->tf->cs = (SEG_UCODE << 3) | DPL_USER;
801039f8:	66 89 50 3c          	mov    %dx,0x3c(%eax)
  p->tf->ds = (SEG_UDATA << 3) | DPL_USER;
801039fc:	8b 43 18             	mov    0x18(%ebx),%eax
801039ff:	66 89 48 2c          	mov    %cx,0x2c(%eax)
  p->tf->es = p->tf->ds;
80103a03:	8b 43 18             	mov    0x18(%ebx),%eax
80103a06:	0f b7 50 2c          	movzwl 0x2c(%eax),%edx
80103a0a:	66 89 50 28          	mov    %dx,0x28(%eax)
  p->tf->ss = p->tf->ds;
80103a0e:	8b 43 18             	mov    0x18(%ebx),%eax
80103a11:	0f b7 50 2c          	movzwl 0x2c(%eax),%edx
80103a15:	66 89 50 48          	mov    %dx,0x48(%eax)
  p->tf->eflags = FL_IF;
80103a19:	8b 43 18             	mov    0x18(%ebx),%eax
80103a1c:	c7 40 40 00 02 00 00 	movl   $0x200,0x40(%eax)
  p->tf->esp = PGSIZE;
80103a23:	8b 43 18             	mov    0x18(%ebx),%eax
80103a26:	c7 40 44 00 10 00 00 	movl   $0x1000,0x44(%eax)
  p->tf->eip = 0;  // beginning of initcode.S
80103a2d:	8b 43 18             	mov    0x18(%ebx),%eax
80103a30:	c7 40 38 00 00 00 00 	movl   $0x0,0x38(%eax)
  safestrcpy(p->name, "initcode", sizeof(p->name));
80103a37:	8d 43 6c             	lea    0x6c(%ebx),%eax
80103a3a:	6a 10                	push   $0x10
80103a3c:	68 0a 72 10 80       	push   $0x8010720a
80103a41:	50                   	push   %eax
80103a42:	e8 49 0c 00 00       	call   80104690 <safestrcpy>
  p->cwd = namei("/");
80103a47:	c7 04 24 13 72 10 80 	movl   $0x80107213,(%esp)
80103a4e:	e8 7d e5 ff ff       	call   80101fd0 <namei>
  p->state = RUNNABLE;
80103a53:	c7 43 0c 03 00 00 00 	movl   $0x3,0xc(%ebx)
  p->cwd = namei("/");
80103a5a:	89 43 68             	mov    %eax,0x68(%ebx)
  release(&ptable.lock);
80103a5d:	c7 04 24 e0 18 11 80 	movl   $0x801118e0,(%esp)
80103a64:	e8 27 0a 00 00       	call   80104490 <release>
}
80103a69:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103a6c:	83 c4 10             	add    $0x10,%esp
80103a6f:	c9                   	leave
80103a70:	c3                   	ret
    panic("userinit: out of memory?");
80103a71:	83 ec 0c             	sub    $0xc,%esp
80103a74:	68 f1 71 10 80       	push   $0x801071f1
80103a79:	e8 e2 c8 ff ff       	call   80100360 <panic>
80103a7e:	66 90                	xchg   %ax,%ax

80103a80 <growproc>:
{
80103a80:	55                   	push   %ebp
80103a81:	89 e5                	mov    %esp,%ebp
80103a83:	83 ec 08             	sub    $0x8,%esp
  sz = proc->sz;
80103a86:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
{
80103a8d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  sz = proc->sz;
80103a90:	8b 02                	mov    (%edx),%eax
  if(n > 0){
80103a92:	85 c9                	test   %ecx,%ecx
80103a94:	7f 1a                	jg     80103ab0 <growproc+0x30>
  } else if(n < 0){
80103a96:	75 38                	jne    80103ad0 <growproc+0x50>
  proc->sz = sz;
80103a98:	89 02                	mov    %eax,(%edx)
  switchuvm(proc);
80103a9a:	83 ec 0c             	sub    $0xc,%esp
80103a9d:	65 ff 35 04 00 00 00 	push   %gs:0x4
80103aa4:	e8 97 2e 00 00       	call   80106940 <switchuvm>
  return 0;
80103aa9:	83 c4 10             	add    $0x10,%esp
80103aac:	31 c0                	xor    %eax,%eax
}
80103aae:	c9                   	leave
80103aaf:	c3                   	ret
    if((sz = allocuvm(proc->pgdir, sz, sz + n)) == 0)
80103ab0:	83 ec 04             	sub    $0x4,%esp
80103ab3:	01 c1                	add    %eax,%ecx
80103ab5:	51                   	push   %ecx
80103ab6:	50                   	push   %eax
80103ab7:	ff 72 04             	push   0x4(%edx)
80103aba:	e8 71 30 00 00       	call   80106b30 <allocuvm>
80103abf:	83 c4 10             	add    $0x10,%esp
80103ac2:	85 c0                	test   %eax,%eax
80103ac4:	74 20                	je     80103ae6 <growproc+0x66>
  proc->sz = sz;
80103ac6:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
80103acd:	eb c9                	jmp    80103a98 <growproc+0x18>
80103acf:	90                   	nop
    if((sz = deallocuvm(proc->pgdir, sz, sz + n)) == 0)
80103ad0:	83 ec 04             	sub    $0x4,%esp
80103ad3:	01 c1                	add    %eax,%ecx
80103ad5:	51                   	push   %ecx
80103ad6:	50                   	push   %eax
80103ad7:	ff 72 04             	push   0x4(%edx)
80103ada:	e8 71 31 00 00       	call   80106c50 <deallocuvm>
80103adf:	83 c4 10             	add    $0x10,%esp
80103ae2:	85 c0                	test   %eax,%eax
80103ae4:	75 e0                	jne    80103ac6 <growproc+0x46>
}
80103ae6:	c9                   	leave
      return -1;
80103ae7:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80103aec:	c3                   	ret
80103aed:	8d 76 00             	lea    0x0(%esi),%esi

80103af0 <fork>:
{
80103af0:	55                   	push   %ebp
80103af1:	89 e5                	mov    %esp,%ebp
80103af3:	57                   	push   %edi
80103af4:	56                   	push   %esi
80103af5:	53                   	push   %ebx
80103af6:	83 ec 18             	sub    $0x18,%esp
  acquire(&ptable.lock);
80103af9:	68 e0 18 11 80       	push   $0x801118e0
80103afe:	e8 5d 07 00 00       	call   80104260 <acquire>
  if((np = allocproc()) == 0){
80103b03:	e8 88 fd ff ff       	call   80103890 <allocproc>
80103b08:	83 c4 10             	add    $0x10,%esp
80103b0b:	85 c0                	test   %eax,%eax
80103b0d:	0f 84 c4 00 00 00    	je     80103bd7 <fork+0xe7>
80103b13:	89 c3                	mov    %eax,%ebx
  if((np->pgdir = copyuvm(proc->pgdir, proc->sz)) == 0){
80103b15:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103b1b:	83 ec 08             	sub    $0x8,%esp
80103b1e:	ff 30                	push   (%eax)
80103b20:	ff 70 04             	push   0x4(%eax)
80103b23:	e8 28 32 00 00       	call   80106d50 <copyuvm>
80103b28:	83 c4 10             	add    $0x10,%esp
80103b2b:	89 43 04             	mov    %eax,0x4(%ebx)
80103b2e:	85 c0                	test   %eax,%eax
80103b30:	0f 84 b8 00 00 00    	je     80103bee <fork+0xfe>
  np->sz = proc->sz;
80103b36:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
  *np->tf = *proc->tf;
80103b3c:	8b 7b 18             	mov    0x18(%ebx),%edi
80103b3f:	b9 13 00 00 00       	mov    $0x13,%ecx
  np->sz = proc->sz;
80103b44:	8b 00                	mov    (%eax),%eax
80103b46:	89 03                	mov    %eax,(%ebx)
  np->parent = proc;
80103b48:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103b4e:	89 43 14             	mov    %eax,0x14(%ebx)
  *np->tf = *proc->tf;
80103b51:	8b 70 18             	mov    0x18(%eax),%esi
80103b54:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
  for(i = 0; i < NOFILE; i++)
80103b56:	31 f6                	xor    %esi,%esi
  np->tf->eax = 0;
80103b58:	8b 53 18             	mov    0x18(%ebx),%edx
80103b5b:	c7 42 1c 00 00 00 00 	movl   $0x0,0x1c(%edx)
  for(i = 0; i < NOFILE; i++)
80103b62:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    if(proc->ofile[i])
80103b68:	8b 54 b0 28          	mov    0x28(%eax,%esi,4),%edx
80103b6c:	85 d2                	test   %edx,%edx
80103b6e:	74 16                	je     80103b86 <fork+0x96>
      np->ofile[i] = filedup(proc->ofile[i]);
80103b70:	83 ec 0c             	sub    $0xc,%esp
80103b73:	52                   	push   %edx
80103b74:	e8 17 d3 ff ff       	call   80100e90 <filedup>
  np->cwd = idup(proc->cwd);
80103b79:	83 c4 10             	add    $0x10,%esp
      np->ofile[i] = filedup(proc->ofile[i]);
80103b7c:	89 44 b3 28          	mov    %eax,0x28(%ebx,%esi,4)
  np->cwd = idup(proc->cwd);
80103b80:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
  for(i = 0; i < NOFILE; i++)
80103b86:	83 c6 01             	add    $0x1,%esi
80103b89:	83 fe 10             	cmp    $0x10,%esi
80103b8c:	75 da                	jne    80103b68 <fork+0x78>
  np->cwd = idup(proc->cwd);
80103b8e:	83 ec 0c             	sub    $0xc,%esp
80103b91:	ff 70 68             	push   0x68(%eax)
80103b94:	e8 87 db ff ff       	call   80101720 <idup>
  safestrcpy(np->name, proc->name, sizeof(proc->name));
80103b99:	83 c4 0c             	add    $0xc,%esp
  np->cwd = idup(proc->cwd);
80103b9c:	89 43 68             	mov    %eax,0x68(%ebx)
  safestrcpy(np->name, proc->name, sizeof(proc->name));
80103b9f:	6a 10                	push   $0x10
80103ba1:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103ba7:	83 c0 6c             	add    $0x6c,%eax
80103baa:	50                   	push   %eax
80103bab:	8d 43 6c             	lea    0x6c(%ebx),%eax
80103bae:	50                   	push   %eax
80103baf:	e8 dc 0a 00 00       	call   80104690 <safestrcpy>
  np->state = RUNNABLE;
80103bb4:	c7 43 0c 03 00 00 00 	movl   $0x3,0xc(%ebx)
  pid = np->pid;
80103bbb:	8b 73 10             	mov    0x10(%ebx),%esi
  release(&ptable.lock);
80103bbe:	c7 04 24 e0 18 11 80 	movl   $0x801118e0,(%esp)
80103bc5:	e8 c6 08 00 00       	call   80104490 <release>
  return pid;
80103bca:	83 c4 10             	add    $0x10,%esp
}
80103bcd:	8d 65 f4             	lea    -0xc(%ebp),%esp
80103bd0:	89 f0                	mov    %esi,%eax
80103bd2:	5b                   	pop    %ebx
80103bd3:	5e                   	pop    %esi
80103bd4:	5f                   	pop    %edi
80103bd5:	5d                   	pop    %ebp
80103bd6:	c3                   	ret
    release(&ptable.lock);
80103bd7:	83 ec 0c             	sub    $0xc,%esp
80103bda:	68 e0 18 11 80       	push   $0x801118e0
80103bdf:	e8 ac 08 00 00       	call   80104490 <release>
    return -1;
80103be4:	83 c4 10             	add    $0x10,%esp
80103be7:	be ff ff ff ff       	mov    $0xffffffff,%esi
80103bec:	eb df                	jmp    80103bcd <fork+0xdd>
    kfree(np->kstack);
80103bee:	83 ec 0c             	sub    $0xc,%esp
80103bf1:	ff 73 08             	push   0x8(%ebx)
80103bf4:	e8 37 e8 ff ff       	call   80102430 <kfree>
    np->kstack = 0;
80103bf9:	c7 43 08 00 00 00 00 	movl   $0x0,0x8(%ebx)
    np->state = UNUSED;
80103c00:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
    release(&ptable.lock);
80103c07:	c7 04 24 e0 18 11 80 	movl   $0x801118e0,(%esp)
80103c0e:	e8 7d 08 00 00       	call   80104490 <release>
    return -1;
80103c13:	83 c4 10             	add    $0x10,%esp
80103c16:	eb cf                	jmp    80103be7 <fork+0xf7>
80103c18:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103c1f:	00 

80103c20 <scheduler>:
{
80103c20:	55                   	push   %ebp
80103c21:	89 e5                	mov    %esp,%ebp
80103c23:	53                   	push   %ebx
80103c24:	83 ec 04             	sub    $0x4,%esp
80103c27:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103c2e:	00 
80103c2f:	90                   	nop
  asm volatile("sti");
80103c30:	fb                   	sti
    acquire(&ptable.lock);
80103c31:	83 ec 0c             	sub    $0xc,%esp
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80103c34:	bb 14 19 11 80       	mov    $0x80111914,%ebx
    acquire(&ptable.lock);
80103c39:	68 e0 18 11 80       	push   $0x801118e0
80103c3e:	e8 1d 06 00 00       	call   80104260 <acquire>
80103c43:	83 c4 10             	add    $0x10,%esp
80103c46:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103c4d:	00 
80103c4e:	66 90                	xchg   %ax,%ax
      if(p->state != RUNNABLE)
80103c50:	83 7b 0c 03          	cmpl   $0x3,0xc(%ebx)
80103c54:	75 3e                	jne    80103c94 <scheduler+0x74>
      switchuvm(p);
80103c56:	83 ec 0c             	sub    $0xc,%esp
      proc = p;
80103c59:	65 89 1d 04 00 00 00 	mov    %ebx,%gs:0x4
      switchuvm(p);
80103c60:	53                   	push   %ebx
80103c61:	e8 da 2c 00 00       	call   80106940 <switchuvm>
      swtch(&cpu->scheduler, p->context);
80103c66:	58                   	pop    %eax
80103c67:	5a                   	pop    %edx
80103c68:	ff 73 1c             	push   0x1c(%ebx)
80103c6b:	65 a1 00 00 00 00    	mov    %gs:0x0,%eax
      p->state = RUNNING;
80103c71:	c7 43 0c 04 00 00 00 	movl   $0x4,0xc(%ebx)
      swtch(&cpu->scheduler, p->context);
80103c78:	83 c0 04             	add    $0x4,%eax
80103c7b:	50                   	push   %eax
80103c7c:	e8 6a 0a 00 00       	call   801046eb <swtch>
      switchkvm();
80103c81:	e8 aa 2c 00 00       	call   80106930 <switchkvm>
      proc = 0;
80103c86:	83 c4 10             	add    $0x10,%esp
80103c89:	65 c7 05 04 00 00 00 	movl   $0x0,%gs:0x4
80103c90:	00 00 00 00 
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80103c94:	83 c3 7c             	add    $0x7c,%ebx
80103c97:	81 fb 14 38 11 80    	cmp    $0x80113814,%ebx
80103c9d:	75 b1                	jne    80103c50 <scheduler+0x30>
    release(&ptable.lock);
80103c9f:	83 ec 0c             	sub    $0xc,%esp
80103ca2:	68 e0 18 11 80       	push   $0x801118e0
80103ca7:	e8 e4 07 00 00       	call   80104490 <release>
    sti();
80103cac:	83 c4 10             	add    $0x10,%esp
80103caf:	e9 7c ff ff ff       	jmp    80103c30 <scheduler+0x10>
80103cb4:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103cbb:	00 
80103cbc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80103cc0 <sched>:
{
80103cc0:	55                   	push   %ebp
80103cc1:	89 e5                	mov    %esp,%ebp
80103cc3:	53                   	push   %ebx
80103cc4:	83 ec 10             	sub    $0x10,%esp
  if(!holding(&ptable.lock))
80103cc7:	68 e0 18 11 80       	push   $0x801118e0
80103ccc:	e8 0f 07 00 00       	call   801043e0 <holding>
80103cd1:	83 c4 10             	add    $0x10,%esp
80103cd4:	85 c0                	test   %eax,%eax
80103cd6:	74 4c                	je     80103d24 <sched+0x64>
  if(cpu->ncli != 1)
80103cd8:	65 8b 15 00 00 00 00 	mov    %gs:0x0,%edx
80103cdf:	83 ba ac 00 00 00 01 	cmpl   $0x1,0xac(%edx)
80103ce6:	75 63                	jne    80103d4b <sched+0x8b>
  if(proc->state == RUNNING)
80103ce8:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103cee:	83 78 0c 04          	cmpl   $0x4,0xc(%eax)
80103cf2:	74 4a                	je     80103d3e <sched+0x7e>
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80103cf4:	9c                   	pushf
80103cf5:	59                   	pop    %ecx
  if(readeflags()&FL_IF)
80103cf6:	80 e5 02             	and    $0x2,%ch
80103cf9:	75 36                	jne    80103d31 <sched+0x71>
  swtch(&proc->context, cpu->scheduler);
80103cfb:	83 ec 08             	sub    $0x8,%esp
80103cfe:	83 c0 1c             	add    $0x1c,%eax
  intena = cpu->intena;
80103d01:	8b 9a b0 00 00 00    	mov    0xb0(%edx),%ebx
  swtch(&proc->context, cpu->scheduler);
80103d07:	ff 72 04             	push   0x4(%edx)
80103d0a:	50                   	push   %eax
80103d0b:	e8 db 09 00 00       	call   801046eb <swtch>
  cpu->intena = intena;
80103d10:	65 a1 00 00 00 00    	mov    %gs:0x0,%eax
}
80103d16:	83 c4 10             	add    $0x10,%esp
  cpu->intena = intena;
80103d19:	89 98 b0 00 00 00    	mov    %ebx,0xb0(%eax)
}
80103d1f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80103d22:	c9                   	leave
80103d23:	c3                   	ret
    panic("sched ptable.lock");
80103d24:	83 ec 0c             	sub    $0xc,%esp
80103d27:	68 15 72 10 80       	push   $0x80107215
80103d2c:	e8 2f c6 ff ff       	call   80100360 <panic>
    panic("sched interruptible");
80103d31:	83 ec 0c             	sub    $0xc,%esp
80103d34:	68 41 72 10 80       	push   $0x80107241
80103d39:	e8 22 c6 ff ff       	call   80100360 <panic>
    panic("sched running");
80103d3e:	83 ec 0c             	sub    $0xc,%esp
80103d41:	68 33 72 10 80       	push   $0x80107233
80103d46:	e8 15 c6 ff ff       	call   80100360 <panic>
    panic("sched locks");
80103d4b:	83 ec 0c             	sub    $0xc,%esp
80103d4e:	68 27 72 10 80       	push   $0x80107227
80103d53:	e8 08 c6 ff ff       	call   80100360 <panic>
80103d58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103d5f:	00 

80103d60 <exit>:
{
80103d60:	55                   	push   %ebp
  if(proc == initproc)
80103d61:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
{
80103d68:	89 e5                	mov    %esp,%ebp
80103d6a:	56                   	push   %esi
80103d6b:	53                   	push   %ebx
80103d6c:	31 db                	xor    %ebx,%ebx
  if(proc == initproc)
80103d6e:	3b 15 bc a5 10 80    	cmp    0x8010a5bc,%edx
80103d74:	0f 84 1d 01 00 00    	je     80103e97 <exit+0x137>
80103d7a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    if(proc->ofile[fd]){
80103d80:	8d 73 08             	lea    0x8(%ebx),%esi
80103d83:	8b 44 b2 08          	mov    0x8(%edx,%esi,4),%eax
80103d87:	85 c0                	test   %eax,%eax
80103d89:	74 1b                	je     80103da6 <exit+0x46>
      fileclose(proc->ofile[fd]);
80103d8b:	83 ec 0c             	sub    $0xc,%esp
80103d8e:	50                   	push   %eax
80103d8f:	e8 4c d1 ff ff       	call   80100ee0 <fileclose>
      proc->ofile[fd] = 0;
80103d94:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
80103d9b:	83 c4 10             	add    $0x10,%esp
80103d9e:	c7 44 b2 08 00 00 00 	movl   $0x0,0x8(%edx,%esi,4)
80103da5:	00 
  for(fd = 0; fd < NOFILE; fd++){
80103da6:	83 c3 01             	add    $0x1,%ebx
80103da9:	83 fb 10             	cmp    $0x10,%ebx
80103dac:	75 d2                	jne    80103d80 <exit+0x20>
  begin_op();
80103dae:	e8 8d ef ff ff       	call   80102d40 <begin_op>
  iput(proc->cwd);
80103db3:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103db9:	83 ec 0c             	sub    $0xc,%esp
80103dbc:	ff 70 68             	push   0x68(%eax)
80103dbf:	e8 fc da ff ff       	call   801018c0 <iput>
  end_op();
80103dc4:	e8 e7 ef ff ff       	call   80102db0 <end_op>
  proc->cwd = 0;
80103dc9:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103dcf:	c7 40 68 00 00 00 00 	movl   $0x0,0x68(%eax)
  acquire(&ptable.lock);
80103dd6:	c7 04 24 e0 18 11 80 	movl   $0x801118e0,(%esp)
80103ddd:	e8 7e 04 00 00       	call   80104260 <acquire>
  wakeup1(proc->parent);
80103de2:	65 8b 1d 04 00 00 00 	mov    %gs:0x4,%ebx
80103de9:	83 c4 10             	add    $0x10,%esp
static void
wakeup1(void *chan)
{
  struct proc *p;

  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103dec:	b8 14 19 11 80       	mov    $0x80111914,%eax
  wakeup1(proc->parent);
80103df1:	8b 53 14             	mov    0x14(%ebx),%edx
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103df4:	eb 14                	jmp    80103e0a <exit+0xaa>
80103df6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103dfd:	00 
80103dfe:	66 90                	xchg   %ax,%ax
80103e00:	83 c0 7c             	add    $0x7c,%eax
80103e03:	3d 14 38 11 80       	cmp    $0x80113814,%eax
80103e08:	74 1c                	je     80103e26 <exit+0xc6>
    if(p->state == SLEEPING && p->chan == chan)
80103e0a:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
80103e0e:	75 f0                	jne    80103e00 <exit+0xa0>
80103e10:	3b 50 20             	cmp    0x20(%eax),%edx
80103e13:	75 eb                	jne    80103e00 <exit+0xa0>
      p->state = RUNNABLE;
80103e15:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103e1c:	83 c0 7c             	add    $0x7c,%eax
80103e1f:	3d 14 38 11 80       	cmp    $0x80113814,%eax
80103e24:	75 e4                	jne    80103e0a <exit+0xaa>
      p->parent = initproc;
80103e26:	8b 0d bc a5 10 80    	mov    0x8010a5bc,%ecx
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80103e2c:	ba 14 19 11 80       	mov    $0x80111914,%edx
80103e31:	eb 10                	jmp    80103e43 <exit+0xe3>
80103e33:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80103e38:	83 c2 7c             	add    $0x7c,%edx
80103e3b:	81 fa 14 38 11 80    	cmp    $0x80113814,%edx
80103e41:	74 3b                	je     80103e7e <exit+0x11e>
    if(p->parent == proc){
80103e43:	3b 5a 14             	cmp    0x14(%edx),%ebx
80103e46:	75 f0                	jne    80103e38 <exit+0xd8>
      if(p->state == ZOMBIE)
80103e48:	83 7a 0c 05          	cmpl   $0x5,0xc(%edx)
      p->parent = initproc;
80103e4c:	89 4a 14             	mov    %ecx,0x14(%edx)
      if(p->state == ZOMBIE)
80103e4f:	75 e7                	jne    80103e38 <exit+0xd8>
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
80103e51:	b8 14 19 11 80       	mov    $0x80111914,%eax
80103e56:	eb 12                	jmp    80103e6a <exit+0x10a>
80103e58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103e5f:	00 
80103e60:	83 c0 7c             	add    $0x7c,%eax
80103e63:	3d 14 38 11 80       	cmp    $0x80113814,%eax
80103e68:	74 ce                	je     80103e38 <exit+0xd8>
    if(p->state == SLEEPING && p->chan == chan)
80103e6a:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
80103e6e:	75 f0                	jne    80103e60 <exit+0x100>
80103e70:	3b 48 20             	cmp    0x20(%eax),%ecx
80103e73:	75 eb                	jne    80103e60 <exit+0x100>
      p->state = RUNNABLE;
80103e75:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
80103e7c:	eb e2                	jmp    80103e60 <exit+0x100>
  proc->state = ZOMBIE;
80103e7e:	c7 43 0c 05 00 00 00 	movl   $0x5,0xc(%ebx)
  sched();
80103e85:	e8 36 fe ff ff       	call   80103cc0 <sched>
  panic("zombie exit");
80103e8a:	83 ec 0c             	sub    $0xc,%esp
80103e8d:	68 62 72 10 80       	push   $0x80107262
80103e92:	e8 c9 c4 ff ff       	call   80100360 <panic>
    panic("init exiting");
80103e97:	83 ec 0c             	sub    $0xc,%esp
80103e9a:	68 55 72 10 80       	push   $0x80107255
80103e9f:	e8 bc c4 ff ff       	call   80100360 <panic>
80103ea4:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103eab:	00 
80103eac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80103eb0 <wait>:
{
80103eb0:	55                   	push   %ebp
80103eb1:	89 e5                	mov    %esp,%ebp
80103eb3:	56                   	push   %esi
80103eb4:	53                   	push   %ebx
  acquire(&ptable.lock);
80103eb5:	83 ec 0c             	sub    $0xc,%esp
80103eb8:	68 e0 18 11 80       	push   $0x801118e0
80103ebd:	e8 9e 03 00 00       	call   80104260 <acquire>
      if(p->parent != proc)
80103ec2:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103ec8:	83 c4 10             	add    $0x10,%esp
    havekids = 0;
80103ecb:	31 d2                	xor    %edx,%edx
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80103ecd:	bb 14 19 11 80       	mov    $0x80111914,%ebx
80103ed2:	eb 0f                	jmp    80103ee3 <wait+0x33>
80103ed4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80103ed8:	83 c3 7c             	add    $0x7c,%ebx
80103edb:	81 fb 14 38 11 80    	cmp    $0x80113814,%ebx
80103ee1:	74 1b                	je     80103efe <wait+0x4e>
      if(p->parent != proc)
80103ee3:	39 43 14             	cmp    %eax,0x14(%ebx)
80103ee6:	75 f0                	jne    80103ed8 <wait+0x28>
      if(p->state == ZOMBIE){
80103ee8:	83 7b 0c 05          	cmpl   $0x5,0xc(%ebx)
80103eec:	74 42                	je     80103f30 <wait+0x80>
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80103eee:	83 c3 7c             	add    $0x7c,%ebx
      havekids = 1;
80103ef1:	ba 01 00 00 00       	mov    $0x1,%edx
    for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80103ef6:	81 fb 14 38 11 80    	cmp    $0x80113814,%ebx
80103efc:	75 e5                	jne    80103ee3 <wait+0x33>
    if(!havekids || proc->killed){
80103efe:	85 d2                	test   %edx,%edx
80103f00:	0f 84 80 00 00 00    	je     80103f86 <wait+0xd6>
80103f06:	8b 50 24             	mov    0x24(%eax),%edx
80103f09:	85 d2                	test   %edx,%edx
80103f0b:	75 79                	jne    80103f86 <wait+0xd6>
  proc->chan = chan;
80103f0d:	89 40 20             	mov    %eax,0x20(%eax)
  proc->state = SLEEPING;
80103f10:	c7 40 0c 02 00 00 00 	movl   $0x2,0xc(%eax)
  sched();
80103f17:	e8 a4 fd ff ff       	call   80103cc0 <sched>
  proc->chan = 0;
80103f1c:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103f22:	c7 40 20 00 00 00 00 	movl   $0x0,0x20(%eax)
}
80103f29:	eb a0                	jmp    80103ecb <wait+0x1b>
80103f2b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        kfree(p->kstack);
80103f30:	83 ec 0c             	sub    $0xc,%esp
        pid = p->pid;
80103f33:	8b 73 10             	mov    0x10(%ebx),%esi
        kfree(p->kstack);
80103f36:	ff 73 08             	push   0x8(%ebx)
80103f39:	e8 f2 e4 ff ff       	call   80102430 <kfree>
        p->kstack = 0;
80103f3e:	c7 43 08 00 00 00 00 	movl   $0x0,0x8(%ebx)
        freevm(p->pgdir);
80103f45:	59                   	pop    %ecx
80103f46:	ff 73 04             	push   0x4(%ebx)
80103f49:	e8 32 2d 00 00       	call   80106c80 <freevm>
        p->pid = 0;
80103f4e:	c7 43 10 00 00 00 00 	movl   $0x0,0x10(%ebx)
        p->parent = 0;
80103f55:	c7 43 14 00 00 00 00 	movl   $0x0,0x14(%ebx)
        p->name[0] = 0;
80103f5c:	c6 43 6c 00          	movb   $0x0,0x6c(%ebx)
        p->killed = 0;
80103f60:	c7 43 24 00 00 00 00 	movl   $0x0,0x24(%ebx)
        p->state = UNUSED;
80103f67:	c7 43 0c 00 00 00 00 	movl   $0x0,0xc(%ebx)
        release(&ptable.lock);
80103f6e:	c7 04 24 e0 18 11 80 	movl   $0x801118e0,(%esp)
80103f75:	e8 16 05 00 00       	call   80104490 <release>
        return pid;
80103f7a:	83 c4 10             	add    $0x10,%esp
}
80103f7d:	8d 65 f8             	lea    -0x8(%ebp),%esp
80103f80:	89 f0                	mov    %esi,%eax
80103f82:	5b                   	pop    %ebx
80103f83:	5e                   	pop    %esi
80103f84:	5d                   	pop    %ebp
80103f85:	c3                   	ret
      release(&ptable.lock);
80103f86:	83 ec 0c             	sub    $0xc,%esp
      return -1;
80103f89:	be ff ff ff ff       	mov    $0xffffffff,%esi
      release(&ptable.lock);
80103f8e:	68 e0 18 11 80       	push   $0x801118e0
80103f93:	e8 f8 04 00 00       	call   80104490 <release>
      return -1;
80103f98:	83 c4 10             	add    $0x10,%esp
80103f9b:	eb e0                	jmp    80103f7d <wait+0xcd>
80103f9d:	8d 76 00             	lea    0x0(%esi),%esi

80103fa0 <yield>:
{
80103fa0:	55                   	push   %ebp
80103fa1:	89 e5                	mov    %esp,%ebp
80103fa3:	83 ec 14             	sub    $0x14,%esp
  acquire(&ptable.lock);  //DOC: yieldlock
80103fa6:	68 e0 18 11 80       	push   $0x801118e0
80103fab:	e8 b0 02 00 00       	call   80104260 <acquire>
  proc->state = RUNNABLE;
80103fb0:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80103fb6:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
  sched();
80103fbd:	e8 fe fc ff ff       	call   80103cc0 <sched>
  release(&ptable.lock);
80103fc2:	c7 04 24 e0 18 11 80 	movl   $0x801118e0,(%esp)
80103fc9:	e8 c2 04 00 00       	call   80104490 <release>
}
80103fce:	83 c4 10             	add    $0x10,%esp
80103fd1:	c9                   	leave
80103fd2:	c3                   	ret
80103fd3:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80103fda:	00 
80103fdb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80103fe0 <sleep>:
{
80103fe0:	55                   	push   %ebp
80103fe1:	89 e5                	mov    %esp,%ebp
80103fe3:	56                   	push   %esi
80103fe4:	53                   	push   %ebx
  if(proc == 0)
80103fe5:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
{
80103feb:	8b 75 08             	mov    0x8(%ebp),%esi
80103fee:	8b 5d 0c             	mov    0xc(%ebp),%ebx
  if(proc == 0)
80103ff1:	85 c0                	test   %eax,%eax
80103ff3:	0f 84 97 00 00 00    	je     80104090 <sleep+0xb0>
  if(lk == 0)
80103ff9:	85 db                	test   %ebx,%ebx
80103ffb:	0f 84 82 00 00 00    	je     80104083 <sleep+0xa3>
  if(lk != &ptable.lock){  //DOC: sleeplock0
80104001:	81 fb e0 18 11 80    	cmp    $0x801118e0,%ebx
80104007:	74 57                	je     80104060 <sleep+0x80>
    acquire(&ptable.lock);  //DOC: sleeplock1
80104009:	83 ec 0c             	sub    $0xc,%esp
8010400c:	68 e0 18 11 80       	push   $0x801118e0
80104011:	e8 4a 02 00 00       	call   80104260 <acquire>
    release(lk);
80104016:	89 1c 24             	mov    %ebx,(%esp)
80104019:	e8 72 04 00 00       	call   80104490 <release>
  proc->chan = chan;
8010401e:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80104024:	89 70 20             	mov    %esi,0x20(%eax)
  proc->state = SLEEPING;
80104027:	c7 40 0c 02 00 00 00 	movl   $0x2,0xc(%eax)
  sched();
8010402e:	e8 8d fc ff ff       	call   80103cc0 <sched>
  proc->chan = 0;
80104033:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80104039:	c7 40 20 00 00 00 00 	movl   $0x0,0x20(%eax)
    release(&ptable.lock);
80104040:	c7 04 24 e0 18 11 80 	movl   $0x801118e0,(%esp)
80104047:	e8 44 04 00 00       	call   80104490 <release>
    acquire(lk);
8010404c:	83 c4 10             	add    $0x10,%esp
8010404f:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
80104052:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104055:	5b                   	pop    %ebx
80104056:	5e                   	pop    %esi
80104057:	5d                   	pop    %ebp
    acquire(lk);
80104058:	e9 03 02 00 00       	jmp    80104260 <acquire>
8010405d:	8d 76 00             	lea    0x0(%esi),%esi
  proc->chan = chan;
80104060:	89 70 20             	mov    %esi,0x20(%eax)
  proc->state = SLEEPING;
80104063:	c7 40 0c 02 00 00 00 	movl   $0x2,0xc(%eax)
  sched();
8010406a:	e8 51 fc ff ff       	call   80103cc0 <sched>
  proc->chan = 0;
8010406f:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80104075:	c7 40 20 00 00 00 00 	movl   $0x0,0x20(%eax)
}
8010407c:	8d 65 f8             	lea    -0x8(%ebp),%esp
8010407f:	5b                   	pop    %ebx
80104080:	5e                   	pop    %esi
80104081:	5d                   	pop    %ebp
80104082:	c3                   	ret
    panic("sleep without lk");
80104083:	83 ec 0c             	sub    $0xc,%esp
80104086:	68 74 72 10 80       	push   $0x80107274
8010408b:	e8 d0 c2 ff ff       	call   80100360 <panic>
    panic("sleep");
80104090:	83 ec 0c             	sub    $0xc,%esp
80104093:	68 6e 72 10 80       	push   $0x8010726e
80104098:	e8 c3 c2 ff ff       	call   80100360 <panic>
8010409d:	8d 76 00             	lea    0x0(%esi),%esi

801040a0 <wakeup>:
}

// Wake up all processes sleeping on chan.
void
wakeup(void *chan)
{
801040a0:	55                   	push   %ebp
801040a1:	89 e5                	mov    %esp,%ebp
801040a3:	53                   	push   %ebx
801040a4:	83 ec 10             	sub    $0x10,%esp
801040a7:	8b 5d 08             	mov    0x8(%ebp),%ebx
  acquire(&ptable.lock);
801040aa:	68 e0 18 11 80       	push   $0x801118e0
801040af:	e8 ac 01 00 00       	call   80104260 <acquire>
801040b4:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
801040b7:	b8 14 19 11 80       	mov    $0x80111914,%eax
801040bc:	eb 0c                	jmp    801040ca <wakeup+0x2a>
801040be:	66 90                	xchg   %ax,%ax
801040c0:	83 c0 7c             	add    $0x7c,%eax
801040c3:	3d 14 38 11 80       	cmp    $0x80113814,%eax
801040c8:	74 1c                	je     801040e6 <wakeup+0x46>
    if(p->state == SLEEPING && p->chan == chan)
801040ca:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
801040ce:	75 f0                	jne    801040c0 <wakeup+0x20>
801040d0:	3b 58 20             	cmp    0x20(%eax),%ebx
801040d3:	75 eb                	jne    801040c0 <wakeup+0x20>
      p->state = RUNNABLE;
801040d5:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++)
801040dc:	83 c0 7c             	add    $0x7c,%eax
801040df:	3d 14 38 11 80       	cmp    $0x80113814,%eax
801040e4:	75 e4                	jne    801040ca <wakeup+0x2a>
  wakeup1(chan);
  release(&ptable.lock);
801040e6:	c7 45 08 e0 18 11 80 	movl   $0x801118e0,0x8(%ebp)
}
801040ed:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801040f0:	c9                   	leave
  release(&ptable.lock);
801040f1:	e9 9a 03 00 00       	jmp    80104490 <release>
801040f6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801040fd:	00 
801040fe:	66 90                	xchg   %ax,%ax

80104100 <kill>:
// Kill the process with the given pid.
// Process won't exit until it returns
// to user space (see trap in trap.c).
int
kill(int pid)
{
80104100:	55                   	push   %ebp
80104101:	89 e5                	mov    %esp,%ebp
80104103:	53                   	push   %ebx
80104104:	83 ec 10             	sub    $0x10,%esp
80104107:	8b 5d 08             	mov    0x8(%ebp),%ebx
  struct proc *p;

  acquire(&ptable.lock);
8010410a:	68 e0 18 11 80       	push   $0x801118e0
8010410f:	e8 4c 01 00 00       	call   80104260 <acquire>
80104114:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
80104117:	b8 14 19 11 80       	mov    $0x80111914,%eax
8010411c:	eb 0c                	jmp    8010412a <kill+0x2a>
8010411e:	66 90                	xchg   %ax,%ax
80104120:	83 c0 7c             	add    $0x7c,%eax
80104123:	3d 14 38 11 80       	cmp    $0x80113814,%eax
80104128:	74 36                	je     80104160 <kill+0x60>
    if(p->pid == pid){
8010412a:	39 58 10             	cmp    %ebx,0x10(%eax)
8010412d:	75 f1                	jne    80104120 <kill+0x20>
      p->killed = 1;
      // Wake process from sleep if necessary.
      if(p->state == SLEEPING)
8010412f:	83 78 0c 02          	cmpl   $0x2,0xc(%eax)
      p->killed = 1;
80104133:	c7 40 24 01 00 00 00 	movl   $0x1,0x24(%eax)
      if(p->state == SLEEPING)
8010413a:	75 07                	jne    80104143 <kill+0x43>
        p->state = RUNNABLE;
8010413c:	c7 40 0c 03 00 00 00 	movl   $0x3,0xc(%eax)
      release(&ptable.lock);
80104143:	83 ec 0c             	sub    $0xc,%esp
80104146:	68 e0 18 11 80       	push   $0x801118e0
8010414b:	e8 40 03 00 00       	call   80104490 <release>
      return 0;
    }
  }
  release(&ptable.lock);
  return -1;
}
80104150:	8b 5d fc             	mov    -0x4(%ebp),%ebx
      return 0;
80104153:	83 c4 10             	add    $0x10,%esp
80104156:	31 c0                	xor    %eax,%eax
}
80104158:	c9                   	leave
80104159:	c3                   	ret
8010415a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  release(&ptable.lock);
80104160:	83 ec 0c             	sub    $0xc,%esp
80104163:	68 e0 18 11 80       	push   $0x801118e0
80104168:	e8 23 03 00 00       	call   80104490 <release>
}
8010416d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  return -1;
80104170:	83 c4 10             	add    $0x10,%esp
80104173:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80104178:	c9                   	leave
80104179:	c3                   	ret
8010417a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80104180 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
80104180:	55                   	push   %ebp
80104181:	89 e5                	mov    %esp,%ebp
80104183:	57                   	push   %edi
80104184:	56                   	push   %esi
80104185:	8d 75 e8             	lea    -0x18(%ebp),%esi
80104188:	53                   	push   %ebx
80104189:	bb 80 19 11 80       	mov    $0x80111980,%ebx
8010418e:	83 ec 3c             	sub    $0x3c,%esp
80104191:	eb 24                	jmp    801041b7 <procdump+0x37>
80104193:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(p->state == SLEEPING){
      getcallerpcs((uint*)p->context->ebp+2, pc);
      for(i=0; i<10 && pc[i] != 0; i++)
        cprintf(" %p", pc[i]);
    }
    cprintf("\n");
80104198:	83 ec 0c             	sub    $0xc,%esp
8010419b:	68 d9 71 10 80       	push   $0x801071d9
801041a0:	e8 eb c4 ff ff       	call   80100690 <cprintf>
801041a5:	83 c4 10             	add    $0x10,%esp
  for(p = ptable.proc; p < &ptable.proc[NPROC]; p++){
801041a8:	83 c3 7c             	add    $0x7c,%ebx
801041ab:	81 fb 80 38 11 80    	cmp    $0x80113880,%ebx
801041b1:	0f 84 81 00 00 00    	je     80104238 <procdump+0xb8>
    if(p->state == UNUSED)
801041b7:	8b 43 a0             	mov    -0x60(%ebx),%eax
801041ba:	85 c0                	test   %eax,%eax
801041bc:	74 ea                	je     801041a8 <procdump+0x28>
      state = "???";
801041be:	ba 85 72 10 80       	mov    $0x80107285,%edx
    if(p->state >= 0 && p->state < NELEM(states) && states[p->state])
801041c3:	83 f8 05             	cmp    $0x5,%eax
801041c6:	77 11                	ja     801041d9 <procdump+0x59>
801041c8:	8b 14 85 00 78 10 80 	mov    -0x7fef8800(,%eax,4),%edx
      state = "???";
801041cf:	b8 85 72 10 80       	mov    $0x80107285,%eax
801041d4:	85 d2                	test   %edx,%edx
801041d6:	0f 44 d0             	cmove  %eax,%edx
    cprintf("%d %s %s", p->pid, state, p->name);
801041d9:	53                   	push   %ebx
801041da:	52                   	push   %edx
801041db:	ff 73 a4             	push   -0x5c(%ebx)
801041de:	68 89 72 10 80       	push   $0x80107289
801041e3:	e8 a8 c4 ff ff       	call   80100690 <cprintf>
    if(p->state == SLEEPING){
801041e8:	83 c4 10             	add    $0x10,%esp
801041eb:	83 7b a0 02          	cmpl   $0x2,-0x60(%ebx)
801041ef:	75 a7                	jne    80104198 <procdump+0x18>
      getcallerpcs((uint*)p->context->ebp+2, pc);
801041f1:	83 ec 08             	sub    $0x8,%esp
801041f4:	8d 45 c0             	lea    -0x40(%ebp),%eax
801041f7:	8d 7d c0             	lea    -0x40(%ebp),%edi
801041fa:	50                   	push   %eax
801041fb:	8b 43 b0             	mov    -0x50(%ebx),%eax
801041fe:	8b 40 0c             	mov    0xc(%eax),%eax
80104201:	83 c0 08             	add    $0x8,%eax
80104204:	50                   	push   %eax
80104205:	e8 56 01 00 00       	call   80104360 <getcallerpcs>
      for(i=0; i<10 && pc[i] != 0; i++)
8010420a:	83 c4 10             	add    $0x10,%esp
8010420d:	8d 76 00             	lea    0x0(%esi),%esi
80104210:	8b 17                	mov    (%edi),%edx
80104212:	85 d2                	test   %edx,%edx
80104214:	74 82                	je     80104198 <procdump+0x18>
        cprintf(" %p", pc[i]);
80104216:	83 ec 08             	sub    $0x8,%esp
      for(i=0; i<10 && pc[i] != 0; i++)
80104219:	83 c7 04             	add    $0x4,%edi
        cprintf(" %p", pc[i]);
8010421c:	52                   	push   %edx
8010421d:	68 e2 6f 10 80       	push   $0x80106fe2
80104222:	e8 69 c4 ff ff       	call   80100690 <cprintf>
      for(i=0; i<10 && pc[i] != 0; i++)
80104227:	83 c4 10             	add    $0x10,%esp
8010422a:	39 f7                	cmp    %esi,%edi
8010422c:	75 e2                	jne    80104210 <procdump+0x90>
8010422e:	e9 65 ff ff ff       	jmp    80104198 <procdump+0x18>
80104233:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  }
}
80104238:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010423b:	5b                   	pop    %ebx
8010423c:	5e                   	pop    %esi
8010423d:	5f                   	pop    %edi
8010423e:	5d                   	pop    %ebp
8010423f:	c3                   	ret

80104240 <initlock>:
#include "proc.h"
#include "spinlock.h"

void
initlock(struct spinlock *lk, char *name)
{
80104240:	55                   	push   %ebp
80104241:	89 e5                	mov    %esp,%ebp
80104243:	8b 45 08             	mov    0x8(%ebp),%eax
  lk->name = name;
80104246:	8b 55 0c             	mov    0xc(%ebp),%edx
  lk->locked = 0;
80104249:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  lk->name = name;
8010424f:	89 50 04             	mov    %edx,0x4(%eax)
  lk->cpu = 0;
80104252:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
}
80104259:	5d                   	pop    %ebp
8010425a:	c3                   	ret
8010425b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80104260 <acquire>:
// Loops (spins) until the lock is acquired.
// Holding a lock for a long time may cause
// other CPUs to waste time spinning to acquire it.
void
acquire(struct spinlock *lk)
{
80104260:	55                   	push   %ebp
80104261:	89 e5                	mov    %esp,%ebp
80104263:	53                   	push   %ebx
80104264:	83 ec 04             	sub    $0x4,%esp
80104267:	9c                   	pushf
80104268:	5a                   	pop    %edx
  asm volatile("cli");
80104269:	fa                   	cli
{
  int eflags;

  eflags = readeflags();
  cli();
  if(cpu->ncli == 0)
8010426a:	65 8b 0d 00 00 00 00 	mov    %gs:0x0,%ecx
80104271:	8b 81 ac 00 00 00    	mov    0xac(%ecx),%eax
80104277:	85 c0                	test   %eax,%eax
80104279:	75 0c                	jne    80104287 <acquire+0x27>
    cpu->intena = eflags & FL_IF;
8010427b:	81 e2 00 02 00 00    	and    $0x200,%edx
80104281:	89 91 b0 00 00 00    	mov    %edx,0xb0(%ecx)
  if(holding(lk))
80104287:	8b 55 08             	mov    0x8(%ebp),%edx
  cpu->ncli += 1;
8010428a:	83 c0 01             	add    $0x1,%eax
8010428d:	89 81 ac 00 00 00    	mov    %eax,0xac(%ecx)
  return lock->locked && lock->cpu == cpu;
80104293:	8b 02                	mov    (%edx),%eax
80104295:	85 c0                	test   %eax,%eax
80104297:	74 09                	je     801042a2 <acquire+0x42>
80104299:	39 4a 08             	cmp    %ecx,0x8(%edx)
8010429c:	0f 84 ae 00 00 00    	je     80104350 <acquire+0xf0>
  asm volatile("lock; xchgl %0, %1" :
801042a2:	b8 01 00 00 00       	mov    $0x1,%eax
801042a7:	f0 87 02             	lock xchg %eax,(%edx)
801042aa:	b9 01 00 00 00       	mov    $0x1,%ecx
  while(xchg(&lk->locked, 1) != 0)
801042af:	85 c0                	test   %eax,%eax
801042b1:	74 11                	je     801042c4 <acquire+0x64>
801042b3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801042b8:	8b 55 08             	mov    0x8(%ebp),%edx
801042bb:	89 c8                	mov    %ecx,%eax
801042bd:	f0 87 02             	lock xchg %eax,(%edx)
801042c0:	85 c0                	test   %eax,%eax
801042c2:	75 f4                	jne    801042b8 <acquire+0x58>
  __sync_synchronize();
801042c4:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
  for(i = 0; i < 10; i++){
801042c9:	31 d2                	xor    %edx,%edx
  lk->cpu = cpu;
801042cb:	65 a1 00 00 00 00    	mov    %gs:0x0,%eax
801042d1:	8b 4d 08             	mov    0x8(%ebp),%ecx
801042d4:	89 41 08             	mov    %eax,0x8(%ecx)
    if(ebp == 0 || ebp < (uint*)KERNBASE || ebp == (uint*)0xffffffff)
801042d7:	8d 85 00 00 00 80    	lea    -0x80000000(%ebp),%eax
801042dd:	3d fe ff ff 7f       	cmp    $0x7ffffffe,%eax
801042e2:	77 34                	ja     80104318 <acquire+0xb8>
  ebp = (uint*)v - 2;
801042e4:	89 e8                	mov    %ebp,%eax
801042e6:	eb 16                	jmp    801042fe <acquire+0x9e>
801042e8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801042ef:	00 
    if(ebp == 0 || ebp < (uint*)KERNBASE || ebp == (uint*)0xffffffff)
801042f0:	8d 98 00 00 00 80    	lea    -0x80000000(%eax),%ebx
801042f6:	81 fb fe ff ff 7f    	cmp    $0x7ffffffe,%ebx
801042fc:	77 1a                	ja     80104318 <acquire+0xb8>
    pcs[i] = ebp[1];     // saved %eip
801042fe:	8b 58 04             	mov    0x4(%eax),%ebx
80104301:	89 5c 91 0c          	mov    %ebx,0xc(%ecx,%edx,4)
  for(i = 0; i < 10; i++){
80104305:	83 c2 01             	add    $0x1,%edx
    ebp = (uint*)ebp[0]; // saved %ebp
80104308:	8b 00                	mov    (%eax),%eax
  for(i = 0; i < 10; i++){
8010430a:	83 fa 0a             	cmp    $0xa,%edx
8010430d:	75 e1                	jne    801042f0 <acquire+0x90>
}
8010430f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104312:	c9                   	leave
80104313:	c3                   	ret
80104314:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
80104318:	8d 44 91 0c          	lea    0xc(%ecx,%edx,4),%eax
8010431c:	83 c1 34             	add    $0x34,%ecx
8010431f:	89 ca                	mov    %ecx,%edx
80104321:	29 c2                	sub    %eax,%edx
80104323:	83 e2 04             	and    $0x4,%edx
80104326:	74 10                	je     80104338 <acquire+0xd8>
    pcs[i] = 0;
80104328:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
8010432e:	83 c0 04             	add    $0x4,%eax
80104331:	39 c1                	cmp    %eax,%ecx
80104333:	74 da                	je     8010430f <acquire+0xaf>
80104335:	8d 76 00             	lea    0x0(%esi),%esi
    pcs[i] = 0;
80104338:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
8010433e:	83 c0 08             	add    $0x8,%eax
    pcs[i] = 0;
80104341:	c7 40 fc 00 00 00 00 	movl   $0x0,-0x4(%eax)
  for(; i < 10; i++)
80104348:	39 c1                	cmp    %eax,%ecx
8010434a:	75 ec                	jne    80104338 <acquire+0xd8>
8010434c:	eb c1                	jmp    8010430f <acquire+0xaf>
8010434e:	66 90                	xchg   %ax,%ax
    panic("acquire");
80104350:	83 ec 0c             	sub    $0xc,%esp
80104353:	68 bc 72 10 80       	push   $0x801072bc
80104358:	e8 03 c0 ff ff       	call   80100360 <panic>
8010435d:	8d 76 00             	lea    0x0(%esi),%esi

80104360 <getcallerpcs>:
{
80104360:	55                   	push   %ebp
80104361:	89 e5                	mov    %esp,%ebp
80104363:	53                   	push   %ebx
80104364:	8b 45 08             	mov    0x8(%ebp),%eax
80104367:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  ebp = (uint*)v - 2;
8010436a:	8d 50 f8             	lea    -0x8(%eax),%edx
    if(ebp == 0 || ebp < (uint*)KERNBASE || ebp == (uint*)0xffffffff)
8010436d:	05 f8 ff ff 7f       	add    $0x7ffffff8,%eax
80104372:	3d fe ff ff 7f       	cmp    $0x7ffffffe,%eax
  for(i = 0; i < 10; i++){
80104377:	b8 00 00 00 00       	mov    $0x0,%eax
    if(ebp == 0 || ebp < (uint*)KERNBASE || ebp == (uint*)0xffffffff)
8010437c:	76 10                	jbe    8010438e <getcallerpcs+0x2e>
8010437e:	eb 28                	jmp    801043a8 <getcallerpcs+0x48>
80104380:	8d 9a 00 00 00 80    	lea    -0x80000000(%edx),%ebx
80104386:	81 fb fe ff ff 7f    	cmp    $0x7ffffffe,%ebx
8010438c:	77 1a                	ja     801043a8 <getcallerpcs+0x48>
    pcs[i] = ebp[1];     // saved %eip
8010438e:	8b 5a 04             	mov    0x4(%edx),%ebx
80104391:	89 1c 81             	mov    %ebx,(%ecx,%eax,4)
  for(i = 0; i < 10; i++){
80104394:	83 c0 01             	add    $0x1,%eax
    ebp = (uint*)ebp[0]; // saved %ebp
80104397:	8b 12                	mov    (%edx),%edx
  for(i = 0; i < 10; i++){
80104399:	83 f8 0a             	cmp    $0xa,%eax
8010439c:	75 e2                	jne    80104380 <getcallerpcs+0x20>
}
8010439e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801043a1:	c9                   	leave
801043a2:	c3                   	ret
801043a3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801043a8:	8d 04 81             	lea    (%ecx,%eax,4),%eax
801043ab:	83 c1 28             	add    $0x28,%ecx
801043ae:	89 ca                	mov    %ecx,%edx
801043b0:	29 c2                	sub    %eax,%edx
801043b2:	83 e2 04             	and    $0x4,%edx
801043b5:	74 11                	je     801043c8 <getcallerpcs+0x68>
    pcs[i] = 0;
801043b7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
801043bd:	83 c0 04             	add    $0x4,%eax
801043c0:	39 c1                	cmp    %eax,%ecx
801043c2:	74 da                	je     8010439e <getcallerpcs+0x3e>
801043c4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    pcs[i] = 0;
801043c8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  for(; i < 10; i++)
801043ce:	83 c0 08             	add    $0x8,%eax
    pcs[i] = 0;
801043d1:	c7 40 fc 00 00 00 00 	movl   $0x0,-0x4(%eax)
  for(; i < 10; i++)
801043d8:	39 c1                	cmp    %eax,%ecx
801043da:	75 ec                	jne    801043c8 <getcallerpcs+0x68>
801043dc:	eb c0                	jmp    8010439e <getcallerpcs+0x3e>
801043de:	66 90                	xchg   %ax,%ax

801043e0 <holding>:
{
801043e0:	55                   	push   %ebp
801043e1:	89 e5                	mov    %esp,%ebp
801043e3:	8b 55 08             	mov    0x8(%ebp),%edx
  return lock->locked && lock->cpu == cpu;
801043e6:	8b 02                	mov    (%edx),%eax
801043e8:	85 c0                	test   %eax,%eax
801043ea:	74 14                	je     80104400 <holding+0x20>
801043ec:	65 a1 00 00 00 00    	mov    %gs:0x0,%eax
801043f2:	39 42 08             	cmp    %eax,0x8(%edx)
801043f5:	0f 94 c0             	sete   %al
}
801043f8:	5d                   	pop    %ebp
  return lock->locked && lock->cpu == cpu;
801043f9:	0f b6 c0             	movzbl %al,%eax
}
801043fc:	c3                   	ret
801043fd:	8d 76 00             	lea    0x0(%esi),%esi
80104400:	31 c0                	xor    %eax,%eax
80104402:	5d                   	pop    %ebp
80104403:	c3                   	ret
80104404:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010440b:	00 
8010440c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80104410 <pushcli>:
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80104410:	9c                   	pushf
80104411:	59                   	pop    %ecx
  asm volatile("cli");
80104412:	fa                   	cli
  if(cpu->ncli == 0)
80104413:	65 8b 15 00 00 00 00 	mov    %gs:0x0,%edx
8010441a:	8b 82 ac 00 00 00    	mov    0xac(%edx),%eax
80104420:	85 c0                	test   %eax,%eax
80104422:	75 0c                	jne    80104430 <pushcli+0x20>
    cpu->intena = eflags & FL_IF;
80104424:	81 e1 00 02 00 00    	and    $0x200,%ecx
8010442a:	89 8a b0 00 00 00    	mov    %ecx,0xb0(%edx)
  cpu->ncli += 1;
80104430:	83 c0 01             	add    $0x1,%eax
80104433:	89 82 ac 00 00 00    	mov    %eax,0xac(%edx)
}
80104439:	c3                   	ret
8010443a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80104440 <popcli>:

void
popcli(void)
{
80104440:	55                   	push   %ebp
80104441:	89 e5                	mov    %esp,%ebp
80104443:	83 ec 08             	sub    $0x8,%esp
  asm volatile("pushfl; popl %0" : "=r" (eflags));
80104446:	9c                   	pushf
80104447:	58                   	pop    %eax
  if(readeflags()&FL_IF)
80104448:	f6 c4 02             	test   $0x2,%ah
8010444b:	75 2c                	jne    80104479 <popcli+0x39>
    panic("popcli - interruptible");
  if(--cpu->ncli < 0)
8010444d:	65 8b 15 00 00 00 00 	mov    %gs:0x0,%edx
80104454:	83 aa ac 00 00 00 01 	subl   $0x1,0xac(%edx)
8010445b:	78 0f                	js     8010446c <popcli+0x2c>
    panic("popcli");
  if(cpu->ncli == 0 && cpu->intena)
8010445d:	75 0b                	jne    8010446a <popcli+0x2a>
8010445f:	8b 82 b0 00 00 00    	mov    0xb0(%edx),%eax
80104465:	85 c0                	test   %eax,%eax
80104467:	74 01                	je     8010446a <popcli+0x2a>
  asm volatile("sti");
80104469:	fb                   	sti
    sti();
}
8010446a:	c9                   	leave
8010446b:	c3                   	ret
    panic("popcli");
8010446c:	83 ec 0c             	sub    $0xc,%esp
8010446f:	68 db 72 10 80       	push   $0x801072db
80104474:	e8 e7 be ff ff       	call   80100360 <panic>
    panic("popcli - interruptible");
80104479:	83 ec 0c             	sub    $0xc,%esp
8010447c:	68 c4 72 10 80       	push   $0x801072c4
80104481:	e8 da be ff ff       	call   80100360 <panic>
80104486:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010448d:	00 
8010448e:	66 90                	xchg   %ax,%ax

80104490 <release>:
{
80104490:	55                   	push   %ebp
80104491:	89 e5                	mov    %esp,%ebp
80104493:	83 ec 08             	sub    $0x8,%esp
80104496:	8b 45 08             	mov    0x8(%ebp),%eax
  return lock->locked && lock->cpu == cpu;
80104499:	8b 10                	mov    (%eax),%edx
8010449b:	85 d2                	test   %edx,%edx
8010449d:	74 0c                	je     801044ab <release+0x1b>
8010449f:	65 8b 15 00 00 00 00 	mov    %gs:0x0,%edx
801044a6:	39 50 08             	cmp    %edx,0x8(%eax)
801044a9:	74 15                	je     801044c0 <release+0x30>
    panic("release");
801044ab:	83 ec 0c             	sub    $0xc,%esp
801044ae:	68 e2 72 10 80       	push   $0x801072e2
801044b3:	e8 a8 be ff ff       	call   80100360 <panic>
801044b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801044bf:	00 
  lk->pcs[0] = 0;
801044c0:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%eax)
  lk->cpu = 0;
801044c7:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
  __sync_synchronize();
801044ce:	f0 83 0c 24 00       	lock orl $0x0,(%esp)
  lk->locked = 0;
801044d3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
}
801044d9:	c9                   	leave
  popcli();
801044da:	e9 61 ff ff ff       	jmp    80104440 <popcli>
801044df:	90                   	nop

801044e0 <memset>:
#include "types.h"
#include "x86.h"

void*
memset(void *dst, int c, uint n)
{
801044e0:	55                   	push   %ebp
801044e1:	89 e5                	mov    %esp,%ebp
801044e3:	57                   	push   %edi
801044e4:	8b 55 08             	mov    0x8(%ebp),%edx
801044e7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  if ((int)dst%4 == 0 && n%4 == 0){
801044ea:	89 d0                	mov    %edx,%eax
801044ec:	09 c8                	or     %ecx,%eax
801044ee:	a8 03                	test   $0x3,%al
801044f0:	75 1e                	jne    80104510 <memset+0x30>
    c &= 0xFF;
801044f2:	0f b6 45 0c          	movzbl 0xc(%ebp),%eax
    stosl(dst, (c<<24)|(c<<16)|(c<<8)|c, n/4);
801044f6:	c1 e9 02             	shr    $0x2,%ecx
  asm volatile("cld; rep stosl" :
801044f9:	89 d7                	mov    %edx,%edi
801044fb:	69 c0 01 01 01 01    	imul   $0x1010101,%eax,%eax
80104501:	fc                   	cld
80104502:	f3 ab                	rep stos %eax,%es:(%edi)
  } else
    stosb(dst, c, n);
  return dst;
}
80104504:	8b 7d fc             	mov    -0x4(%ebp),%edi
80104507:	89 d0                	mov    %edx,%eax
80104509:	c9                   	leave
8010450a:	c3                   	ret
8010450b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  asm volatile("cld; rep stosb" :
80104510:	8b 45 0c             	mov    0xc(%ebp),%eax
80104513:	89 d7                	mov    %edx,%edi
80104515:	fc                   	cld
80104516:	f3 aa                	rep stos %al,%es:(%edi)
80104518:	8b 7d fc             	mov    -0x4(%ebp),%edi
8010451b:	89 d0                	mov    %edx,%eax
8010451d:	c9                   	leave
8010451e:	c3                   	ret
8010451f:	90                   	nop

80104520 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
80104520:	55                   	push   %ebp
80104521:	89 e5                	mov    %esp,%ebp
80104523:	56                   	push   %esi
80104524:	8b 75 10             	mov    0x10(%ebp),%esi
80104527:	8b 45 08             	mov    0x8(%ebp),%eax
8010452a:	53                   	push   %ebx
8010452b:	8b 55 0c             	mov    0xc(%ebp),%edx
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while(n-- > 0){
8010452e:	85 f6                	test   %esi,%esi
80104530:	74 2e                	je     80104560 <memcmp+0x40>
80104532:	01 c6                	add    %eax,%esi
80104534:	eb 14                	jmp    8010454a <memcmp+0x2a>
80104536:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010453d:	00 
8010453e:	66 90                	xchg   %ax,%ax
    if(*s1 != *s2)
      return *s1 - *s2;
    s1++, s2++;
80104540:	83 c0 01             	add    $0x1,%eax
80104543:	83 c2 01             	add    $0x1,%edx
  while(n-- > 0){
80104546:	39 f0                	cmp    %esi,%eax
80104548:	74 16                	je     80104560 <memcmp+0x40>
    if(*s1 != *s2)
8010454a:	0f b6 08             	movzbl (%eax),%ecx
8010454d:	0f b6 1a             	movzbl (%edx),%ebx
80104550:	38 d9                	cmp    %bl,%cl
80104552:	74 ec                	je     80104540 <memcmp+0x20>
      return *s1 - *s2;
80104554:	0f b6 c1             	movzbl %cl,%eax
80104557:	29 d8                	sub    %ebx,%eax
  }

  return 0;
}
80104559:	5b                   	pop    %ebx
8010455a:	5e                   	pop    %esi
8010455b:	5d                   	pop    %ebp
8010455c:	c3                   	ret
8010455d:	8d 76 00             	lea    0x0(%esi),%esi
80104560:	5b                   	pop    %ebx
  return 0;
80104561:	31 c0                	xor    %eax,%eax
}
80104563:	5e                   	pop    %esi
80104564:	5d                   	pop    %ebp
80104565:	c3                   	ret
80104566:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010456d:	00 
8010456e:	66 90                	xchg   %ax,%ax

80104570 <memmove>:

void*
memmove(void *dst, const void *src, uint n)
{
80104570:	55                   	push   %ebp
80104571:	89 e5                	mov    %esp,%ebp
80104573:	57                   	push   %edi
80104574:	8b 55 08             	mov    0x8(%ebp),%edx
80104577:	8b 45 10             	mov    0x10(%ebp),%eax
8010457a:	56                   	push   %esi
8010457b:	8b 75 0c             	mov    0xc(%ebp),%esi
  const char *s;
  char *d;

  s = src;
  d = dst;
  if(s < d && s + n > d){
8010457e:	39 d6                	cmp    %edx,%esi
80104580:	73 26                	jae    801045a8 <memmove+0x38>
80104582:	8d 0c 06             	lea    (%esi,%eax,1),%ecx
80104585:	39 ca                	cmp    %ecx,%edx
80104587:	73 1f                	jae    801045a8 <memmove+0x38>
    s += n;
    d += n;
    while(n-- > 0)
80104589:	85 c0                	test   %eax,%eax
8010458b:	74 0f                	je     8010459c <memmove+0x2c>
8010458d:	83 e8 01             	sub    $0x1,%eax
      *--d = *--s;
80104590:	0f b6 0c 06          	movzbl (%esi,%eax,1),%ecx
80104594:	88 0c 02             	mov    %cl,(%edx,%eax,1)
    while(n-- > 0)
80104597:	83 e8 01             	sub    $0x1,%eax
8010459a:	73 f4                	jae    80104590 <memmove+0x20>
  } else
    while(n-- > 0)
      *d++ = *s++;

  return dst;
}
8010459c:	5e                   	pop    %esi
8010459d:	89 d0                	mov    %edx,%eax
8010459f:	5f                   	pop    %edi
801045a0:	5d                   	pop    %ebp
801045a1:	c3                   	ret
801045a2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    while(n-- > 0)
801045a8:	8d 0c 06             	lea    (%esi,%eax,1),%ecx
801045ab:	89 d7                	mov    %edx,%edi
801045ad:	85 c0                	test   %eax,%eax
801045af:	74 eb                	je     8010459c <memmove+0x2c>
801045b1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      *d++ = *s++;
801045b8:	a4                   	movsb  %ds:(%esi),%es:(%edi)
    while(n-- > 0)
801045b9:	39 ce                	cmp    %ecx,%esi
801045bb:	75 fb                	jne    801045b8 <memmove+0x48>
}
801045bd:	5e                   	pop    %esi
801045be:	89 d0                	mov    %edx,%eax
801045c0:	5f                   	pop    %edi
801045c1:	5d                   	pop    %ebp
801045c2:	c3                   	ret
801045c3:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801045ca:	00 
801045cb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801045d0 <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void*
memcpy(void *dst, const void *src, uint n)
{
  return memmove(dst, src, n);
801045d0:	eb 9e                	jmp    80104570 <memmove>
801045d2:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801045d9:	00 
801045da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801045e0 <strncmp>:
}

int
strncmp(const char *p, const char *q, uint n)
{
801045e0:	55                   	push   %ebp
801045e1:	89 e5                	mov    %esp,%ebp
801045e3:	53                   	push   %ebx
801045e4:	8b 55 10             	mov    0x10(%ebp),%edx
801045e7:	8b 45 08             	mov    0x8(%ebp),%eax
801045ea:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  while(n > 0 && *p && *p == *q)
801045ed:	85 d2                	test   %edx,%edx
801045ef:	75 16                	jne    80104607 <strncmp+0x27>
801045f1:	eb 2d                	jmp    80104620 <strncmp+0x40>
801045f3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
801045f8:	3a 19                	cmp    (%ecx),%bl
801045fa:	75 12                	jne    8010460e <strncmp+0x2e>
    n--, p++, q++;
801045fc:	83 c0 01             	add    $0x1,%eax
801045ff:	83 c1 01             	add    $0x1,%ecx
  while(n > 0 && *p && *p == *q)
80104602:	83 ea 01             	sub    $0x1,%edx
80104605:	74 19                	je     80104620 <strncmp+0x40>
80104607:	0f b6 18             	movzbl (%eax),%ebx
8010460a:	84 db                	test   %bl,%bl
8010460c:	75 ea                	jne    801045f8 <strncmp+0x18>
  if(n == 0)
    return 0;
  return (uchar)*p - (uchar)*q;
8010460e:	0f b6 00             	movzbl (%eax),%eax
80104611:	0f b6 11             	movzbl (%ecx),%edx
}
80104614:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104617:	c9                   	leave
  return (uchar)*p - (uchar)*q;
80104618:	29 d0                	sub    %edx,%eax
}
8010461a:	c3                   	ret
8010461b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80104620:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return 0;
80104623:	31 c0                	xor    %eax,%eax
}
80104625:	c9                   	leave
80104626:	c3                   	ret
80104627:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010462e:	00 
8010462f:	90                   	nop

80104630 <strncpy>:

char*
strncpy(char *s, const char *t, int n)
{
80104630:	55                   	push   %ebp
80104631:	89 e5                	mov    %esp,%ebp
80104633:	57                   	push   %edi
80104634:	56                   	push   %esi
80104635:	8b 75 08             	mov    0x8(%ebp),%esi
80104638:	53                   	push   %ebx
80104639:	8b 55 10             	mov    0x10(%ebp),%edx
  char *os;

  os = s;
  while(n-- > 0 && (*s++ = *t++) != 0)
8010463c:	89 f0                	mov    %esi,%eax
8010463e:	eb 15                	jmp    80104655 <strncpy+0x25>
80104640:	83 45 0c 01          	addl   $0x1,0xc(%ebp)
80104644:	8b 7d 0c             	mov    0xc(%ebp),%edi
80104647:	83 c0 01             	add    $0x1,%eax
8010464a:	0f b6 4f ff          	movzbl -0x1(%edi),%ecx
8010464e:	88 48 ff             	mov    %cl,-0x1(%eax)
80104651:	84 c9                	test   %cl,%cl
80104653:	74 13                	je     80104668 <strncpy+0x38>
80104655:	89 d3                	mov    %edx,%ebx
80104657:	83 ea 01             	sub    $0x1,%edx
8010465a:	85 db                	test   %ebx,%ebx
8010465c:	7f e2                	jg     80104640 <strncpy+0x10>
    ;
  while(n-- > 0)
    *s++ = 0;
  return os;
}
8010465e:	5b                   	pop    %ebx
8010465f:	89 f0                	mov    %esi,%eax
80104661:	5e                   	pop    %esi
80104662:	5f                   	pop    %edi
80104663:	5d                   	pop    %ebp
80104664:	c3                   	ret
80104665:	8d 76 00             	lea    0x0(%esi),%esi
  while(n-- > 0)
80104668:	8d 0c 18             	lea    (%eax,%ebx,1),%ecx
8010466b:	83 e9 01             	sub    $0x1,%ecx
8010466e:	85 d2                	test   %edx,%edx
80104670:	74 ec                	je     8010465e <strncpy+0x2e>
80104672:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    *s++ = 0;
80104678:	83 c0 01             	add    $0x1,%eax
8010467b:	89 ca                	mov    %ecx,%edx
8010467d:	c6 40 ff 00          	movb   $0x0,-0x1(%eax)
  while(n-- > 0)
80104681:	29 c2                	sub    %eax,%edx
80104683:	85 d2                	test   %edx,%edx
80104685:	7f f1                	jg     80104678 <strncpy+0x48>
}
80104687:	5b                   	pop    %ebx
80104688:	89 f0                	mov    %esi,%eax
8010468a:	5e                   	pop    %esi
8010468b:	5f                   	pop    %edi
8010468c:	5d                   	pop    %ebp
8010468d:	c3                   	ret
8010468e:	66 90                	xchg   %ax,%ax

80104690 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char*
safestrcpy(char *s, const char *t, int n)
{
80104690:	55                   	push   %ebp
80104691:	89 e5                	mov    %esp,%ebp
80104693:	56                   	push   %esi
80104694:	8b 55 10             	mov    0x10(%ebp),%edx
80104697:	8b 75 08             	mov    0x8(%ebp),%esi
8010469a:	53                   	push   %ebx
8010469b:	8b 45 0c             	mov    0xc(%ebp),%eax
  char *os;

  os = s;
  if(n <= 0)
8010469e:	85 d2                	test   %edx,%edx
801046a0:	7e 25                	jle    801046c7 <safestrcpy+0x37>
801046a2:	8d 5c 10 ff          	lea    -0x1(%eax,%edx,1),%ebx
801046a6:	89 f2                	mov    %esi,%edx
801046a8:	eb 16                	jmp    801046c0 <safestrcpy+0x30>
801046aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return os;
  while(--n > 0 && (*s++ = *t++) != 0)
801046b0:	0f b6 08             	movzbl (%eax),%ecx
801046b3:	83 c0 01             	add    $0x1,%eax
801046b6:	83 c2 01             	add    $0x1,%edx
801046b9:	88 4a ff             	mov    %cl,-0x1(%edx)
801046bc:	84 c9                	test   %cl,%cl
801046be:	74 04                	je     801046c4 <safestrcpy+0x34>
801046c0:	39 d8                	cmp    %ebx,%eax
801046c2:	75 ec                	jne    801046b0 <safestrcpy+0x20>
    ;
  *s = 0;
801046c4:	c6 02 00             	movb   $0x0,(%edx)
  return os;
}
801046c7:	89 f0                	mov    %esi,%eax
801046c9:	5b                   	pop    %ebx
801046ca:	5e                   	pop    %esi
801046cb:	5d                   	pop    %ebp
801046cc:	c3                   	ret
801046cd:	8d 76 00             	lea    0x0(%esi),%esi

801046d0 <strlen>:

int
strlen(const char *s)
{
801046d0:	55                   	push   %ebp
  int n;

  for(n = 0; s[n]; n++)
801046d1:	31 c0                	xor    %eax,%eax
{
801046d3:	89 e5                	mov    %esp,%ebp
801046d5:	8b 55 08             	mov    0x8(%ebp),%edx
  for(n = 0; s[n]; n++)
801046d8:	80 3a 00             	cmpb   $0x0,(%edx)
801046db:	74 0c                	je     801046e9 <strlen+0x19>
801046dd:	8d 76 00             	lea    0x0(%esi),%esi
801046e0:	83 c0 01             	add    $0x1,%eax
801046e3:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
801046e7:	75 f7                	jne    801046e0 <strlen+0x10>
    ;
  return n;
}
801046e9:	5d                   	pop    %ebp
801046ea:	c3                   	ret

801046eb <swtch>:
# Save current register context in old
# and then load register context from new.

.globl swtch
swtch:
  movl 4(%esp), %eax
801046eb:	8b 44 24 04          	mov    0x4(%esp),%eax
  movl 8(%esp), %edx
801046ef:	8b 54 24 08          	mov    0x8(%esp),%edx

  # Save old callee-save registers
  pushl %ebp
801046f3:	55                   	push   %ebp
  pushl %ebx
801046f4:	53                   	push   %ebx
  pushl %esi
801046f5:	56                   	push   %esi
  pushl %edi
801046f6:	57                   	push   %edi

  # Switch stacks
  movl %esp, (%eax)
801046f7:	89 20                	mov    %esp,(%eax)
  movl %edx, %esp
801046f9:	89 d4                	mov    %edx,%esp

  # Load new callee-save registers
  popl %edi
801046fb:	5f                   	pop    %edi
  popl %esi
801046fc:	5e                   	pop    %esi
  popl %ebx
801046fd:	5b                   	pop    %ebx
  popl %ebp
801046fe:	5d                   	pop    %ebp
  ret
801046ff:	c3                   	ret

80104700 <fetchint>:
// to a saved program counter, and then the first argument.

// Fetch the int at addr from the current process.
int
fetchint(uint addr, int *ip)
{
80104700:	55                   	push   %ebp
  if(addr >= proc->sz || addr+4 > proc->sz)
80104701:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
80104708:	8b 12                	mov    (%edx),%edx
{
8010470a:	89 e5                	mov    %esp,%ebp
8010470c:	8b 45 08             	mov    0x8(%ebp),%eax
  if(addr >= proc->sz || addr+4 > proc->sz)
8010470f:	39 d0                	cmp    %edx,%eax
80104711:	73 15                	jae    80104728 <fetchint+0x28>
80104713:	8d 48 04             	lea    0x4(%eax),%ecx
80104716:	39 ca                	cmp    %ecx,%edx
80104718:	72 0e                	jb     80104728 <fetchint+0x28>
    return -1;
  *ip = *(int*)(addr);
8010471a:	8b 10                	mov    (%eax),%edx
8010471c:	8b 45 0c             	mov    0xc(%ebp),%eax
8010471f:	89 10                	mov    %edx,(%eax)
  return 0;
80104721:	31 c0                	xor    %eax,%eax
}
80104723:	5d                   	pop    %ebp
80104724:	c3                   	ret
80104725:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
80104728:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
8010472d:	5d                   	pop    %ebp
8010472e:	c3                   	ret
8010472f:	90                   	nop

80104730 <fetchstr>:
// Fetch the nul-terminated string at addr from the current process.
// Doesn't actually copy the string - just sets *pp to point at it.
// Returns length of string, not including nul.
int
fetchstr(uint addr, char **pp)
{
80104730:	55                   	push   %ebp
  char *s, *ep;

  if(addr >= proc->sz)
80104731:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
{
80104737:	89 e5                	mov    %esp,%ebp
80104739:	8b 4d 08             	mov    0x8(%ebp),%ecx
  if(addr >= proc->sz)
8010473c:	3b 08                	cmp    (%eax),%ecx
8010473e:	73 30                	jae    80104770 <fetchstr+0x40>
    return -1;
  *pp = (char*)addr;
80104740:	8b 45 0c             	mov    0xc(%ebp),%eax
80104743:	89 08                	mov    %ecx,(%eax)
  ep = (char*)proc->sz;
80104745:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
8010474b:	8b 10                	mov    (%eax),%edx
  for(s = *pp; s < ep; s++)
8010474d:	39 d1                	cmp    %edx,%ecx
8010474f:	73 1f                	jae    80104770 <fetchstr+0x40>
80104751:	89 c8                	mov    %ecx,%eax
80104753:	eb 0a                	jmp    8010475f <fetchstr+0x2f>
80104755:	8d 76 00             	lea    0x0(%esi),%esi
80104758:	83 c0 01             	add    $0x1,%eax
8010475b:	39 d0                	cmp    %edx,%eax
8010475d:	73 11                	jae    80104770 <fetchstr+0x40>
    if(*s == 0)
8010475f:	80 38 00             	cmpb   $0x0,(%eax)
80104762:	75 f4                	jne    80104758 <fetchstr+0x28>
      return s - *pp;
80104764:	29 c8                	sub    %ecx,%eax
  return -1;
}
80104766:	5d                   	pop    %ebp
80104767:	c3                   	ret
80104768:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010476f:	00 
    return -1;
80104770:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80104775:	5d                   	pop    %ebp
80104776:	c3                   	ret
80104777:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010477e:	00 
8010477f:	90                   	nop

80104780 <argint>:

// Fetch the nth 32-bit system call argument.
int
argint(int n, int *ip)
{
80104780:	55                   	push   %ebp
  return fetchint(proc->tf->esp + 4 + 4*n, ip);
80104781:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
80104788:	8b 42 18             	mov    0x18(%edx),%eax
  if(addr >= proc->sz || addr+4 > proc->sz)
8010478b:	8b 12                	mov    (%edx),%edx
{
8010478d:	89 e5                	mov    %esp,%ebp
  return fetchint(proc->tf->esp + 4 + 4*n, ip);
8010478f:	8b 4d 08             	mov    0x8(%ebp),%ecx
80104792:	8b 40 44             	mov    0x44(%eax),%eax
80104795:	8d 04 88             	lea    (%eax,%ecx,4),%eax
80104798:	8d 48 04             	lea    0x4(%eax),%ecx
  if(addr >= proc->sz || addr+4 > proc->sz)
8010479b:	39 d1                	cmp    %edx,%ecx
8010479d:	73 19                	jae    801047b8 <argint+0x38>
8010479f:	8d 48 08             	lea    0x8(%eax),%ecx
801047a2:	39 ca                	cmp    %ecx,%edx
801047a4:	72 12                	jb     801047b8 <argint+0x38>
  *ip = *(int*)(addr);
801047a6:	8b 50 04             	mov    0x4(%eax),%edx
801047a9:	8b 45 0c             	mov    0xc(%ebp),%eax
801047ac:	89 10                	mov    %edx,(%eax)
  return 0;
801047ae:	31 c0                	xor    %eax,%eax
}
801047b0:	5d                   	pop    %ebp
801047b1:	c3                   	ret
801047b2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
801047b8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801047bd:	5d                   	pop    %ebp
801047be:	c3                   	ret
801047bf:	90                   	nop

801047c0 <argptr>:
// Fetch the nth word-sized system call argument as a pointer
// to a block of memory of size n bytes.  Check that the pointer
// lies within the process address space.
int
argptr(int n, char **pp, int size)
{
801047c0:	55                   	push   %ebp
  return fetchint(proc->tf->esp + 4 + 4*n, ip);
801047c1:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801047c7:	8b 50 18             	mov    0x18(%eax),%edx
  if(addr >= proc->sz || addr+4 > proc->sz)
801047ca:	8b 00                	mov    (%eax),%eax
{
801047cc:	89 e5                	mov    %esp,%ebp
  return fetchint(proc->tf->esp + 4 + 4*n, ip);
801047ce:	8b 4d 08             	mov    0x8(%ebp),%ecx
801047d1:	8b 52 44             	mov    0x44(%edx),%edx
801047d4:	8d 14 8a             	lea    (%edx,%ecx,4),%edx
801047d7:	8d 4a 04             	lea    0x4(%edx),%ecx
  if(addr >= proc->sz || addr+4 > proc->sz)
801047da:	39 c1                	cmp    %eax,%ecx
801047dc:	73 22                	jae    80104800 <argptr+0x40>
801047de:	8d 4a 08             	lea    0x8(%edx),%ecx
801047e1:	39 c8                	cmp    %ecx,%eax
801047e3:	72 1b                	jb     80104800 <argptr+0x40>
  *ip = *(int*)(addr);
801047e5:	8b 52 04             	mov    0x4(%edx),%edx
  int i;

  if(argint(n, &i) < 0)
    return -1;
  if((uint)i >= proc->sz || (uint)i+size > proc->sz)
801047e8:	39 c2                	cmp    %eax,%edx
801047ea:	73 14                	jae    80104800 <argptr+0x40>
801047ec:	8b 4d 10             	mov    0x10(%ebp),%ecx
801047ef:	01 d1                	add    %edx,%ecx
801047f1:	39 c8                	cmp    %ecx,%eax
801047f3:	72 0b                	jb     80104800 <argptr+0x40>
    return -1;
  *pp = (char*)i;
801047f5:	8b 45 0c             	mov    0xc(%ebp),%eax
801047f8:	89 10                	mov    %edx,(%eax)
  return 0;
801047fa:	31 c0                	xor    %eax,%eax
}
801047fc:	5d                   	pop    %ebp
801047fd:	c3                   	ret
801047fe:	66 90                	xchg   %ax,%ax
    return -1;
80104800:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80104805:	5d                   	pop    %ebp
80104806:	c3                   	ret
80104807:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010480e:	00 
8010480f:	90                   	nop

80104810 <argstr>:
// Check that the pointer is valid and the string is nul-terminated.
// (There is no shared writable memory, so the string can't change
// between this check and being used by the kernel.)
int
argstr(int n, char **pp)
{
80104810:	55                   	push   %ebp
  return fetchint(proc->tf->esp + 4 + 4*n, ip);
80104811:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80104817:	8b 50 18             	mov    0x18(%eax),%edx
  if(addr >= proc->sz || addr+4 > proc->sz)
8010481a:	8b 00                	mov    (%eax),%eax
{
8010481c:	89 e5                	mov    %esp,%ebp
  return fetchint(proc->tf->esp + 4 + 4*n, ip);
8010481e:	8b 4d 08             	mov    0x8(%ebp),%ecx
80104821:	8b 52 44             	mov    0x44(%edx),%edx
80104824:	8d 14 8a             	lea    (%edx,%ecx,4),%edx
80104827:	8d 4a 04             	lea    0x4(%edx),%ecx
  if(addr >= proc->sz || addr+4 > proc->sz)
8010482a:	39 c1                	cmp    %eax,%ecx
8010482c:	73 42                	jae    80104870 <argstr+0x60>
8010482e:	8d 4a 08             	lea    0x8(%edx),%ecx
80104831:	39 c8                	cmp    %ecx,%eax
80104833:	72 3b                	jb     80104870 <argstr+0x60>
  *ip = *(int*)(addr);
80104835:	8b 4a 04             	mov    0x4(%edx),%ecx
  if(addr >= proc->sz)
80104838:	39 c1                	cmp    %eax,%ecx
8010483a:	73 34                	jae    80104870 <argstr+0x60>
  *pp = (char*)addr;
8010483c:	8b 45 0c             	mov    0xc(%ebp),%eax
8010483f:	89 08                	mov    %ecx,(%eax)
  ep = (char*)proc->sz;
80104841:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80104847:	8b 10                	mov    (%eax),%edx
  for(s = *pp; s < ep; s++)
80104849:	39 d1                	cmp    %edx,%ecx
8010484b:	73 23                	jae    80104870 <argstr+0x60>
8010484d:	89 c8                	mov    %ecx,%eax
8010484f:	eb 0e                	jmp    8010485f <argstr+0x4f>
80104851:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80104858:	83 c0 01             	add    $0x1,%eax
8010485b:	39 d0                	cmp    %edx,%eax
8010485d:	73 11                	jae    80104870 <argstr+0x60>
    if(*s == 0)
8010485f:	80 38 00             	cmpb   $0x0,(%eax)
80104862:	75 f4                	jne    80104858 <argstr+0x48>
      return s - *pp;
80104864:	29 c8                	sub    %ecx,%eax
  int addr;
  if(argint(n, &addr) < 0)
    return -1;
  return fetchstr(addr, pp);
}
80104866:	5d                   	pop    %ebp
80104867:	c3                   	ret
80104868:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010486f:	00 
    return -1;
80104870:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80104875:	5d                   	pop    %ebp
80104876:	c3                   	ret
80104877:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010487e:	00 
8010487f:	90                   	nop

80104880 <syscall>:
[SYS_getprocs] sys_getprocs,
};

void
syscall(void)
{
80104880:	55                   	push   %ebp
80104881:	89 e5                	mov    %esp,%ebp
80104883:	83 ec 08             	sub    $0x8,%esp
  int num;

  num = proc->tf->eax;
80104886:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
8010488d:	8b 42 18             	mov    0x18(%edx),%eax
80104890:	8b 40 1c             	mov    0x1c(%eax),%eax
  if(num > 0 && num < NELEM(syscalls) && syscalls[num]) {
80104893:	8d 48 ff             	lea    -0x1(%eax),%ecx
80104896:	83 f9 15             	cmp    $0x15,%ecx
80104899:	77 25                	ja     801048c0 <syscall+0x40>
8010489b:	8b 0c 85 20 78 10 80 	mov    -0x7fef87e0(,%eax,4),%ecx
801048a2:	85 c9                	test   %ecx,%ecx
801048a4:	74 1a                	je     801048c0 <syscall+0x40>
    proc->tf->eax = syscalls[num]();
801048a6:	ff d1                	call   *%ecx
801048a8:	89 c2                	mov    %eax,%edx
801048aa:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801048b0:	8b 40 18             	mov    0x18(%eax),%eax
801048b3:	89 50 1c             	mov    %edx,0x1c(%eax)
  } else {
    cprintf("%d %s: unknown sys call %d\n",
            proc->pid, proc->name, num);
    proc->tf->eax = -1;
  }
}
801048b6:	c9                   	leave
801048b7:	c3                   	ret
801048b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801048bf:	00 
    cprintf("%d %s: unknown sys call %d\n",
801048c0:	50                   	push   %eax
            proc->pid, proc->name, num);
801048c1:	8d 42 6c             	lea    0x6c(%edx),%eax
    cprintf("%d %s: unknown sys call %d\n",
801048c4:	50                   	push   %eax
801048c5:	ff 72 10             	push   0x10(%edx)
801048c8:	68 ea 72 10 80       	push   $0x801072ea
801048cd:	e8 be bd ff ff       	call   80100690 <cprintf>
    proc->tf->eax = -1;
801048d2:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801048d8:	83 c4 10             	add    $0x10,%esp
801048db:	8b 40 18             	mov    0x18(%eax),%eax
801048de:	c7 40 1c ff ff ff ff 	movl   $0xffffffff,0x1c(%eax)
}
801048e5:	c9                   	leave
801048e6:	c3                   	ret
801048e7:	66 90                	xchg   %ax,%ax
801048e9:	66 90                	xchg   %ax,%ax
801048eb:	66 90                	xchg   %ax,%ax
801048ed:	66 90                	xchg   %ax,%ax
801048ef:	90                   	nop

801048f0 <create>:
  return -1;
}

static struct inode*
create(char *path, short type, short major, short minor)
{
801048f0:	55                   	push   %ebp
801048f1:	89 e5                	mov    %esp,%ebp
801048f3:	57                   	push   %edi
801048f4:	56                   	push   %esi
  uint off;
  struct inode *ip, *dp;
  char name[DIRSIZ];

  if((dp = nameiparent(path, name)) == 0)
801048f5:	8d 7d da             	lea    -0x26(%ebp),%edi
{
801048f8:	53                   	push   %ebx
801048f9:	83 ec 44             	sub    $0x44,%esp
801048fc:	89 4d c0             	mov    %ecx,-0x40(%ebp)
801048ff:	8b 4d 08             	mov    0x8(%ebp),%ecx
80104902:	89 55 c4             	mov    %edx,-0x3c(%ebp)
80104905:	89 4d bc             	mov    %ecx,-0x44(%ebp)
  if((dp = nameiparent(path, name)) == 0)
80104908:	57                   	push   %edi
80104909:	50                   	push   %eax
8010490a:	e8 e1 d6 ff ff       	call   80101ff0 <nameiparent>
8010490f:	83 c4 10             	add    $0x10,%esp
80104912:	85 c0                	test   %eax,%eax
80104914:	74 5e                	je     80104974 <create+0x84>
    return 0;
  ilock(dp);
80104916:	83 ec 0c             	sub    $0xc,%esp
80104919:	89 c3                	mov    %eax,%ebx
8010491b:	50                   	push   %eax
8010491c:	e8 2f ce ff ff       	call   80101750 <ilock>

  if((ip = dirlookup(dp, name, &off)) != 0){
80104921:	83 c4 0c             	add    $0xc,%esp
80104924:	8d 45 d4             	lea    -0x2c(%ebp),%eax
80104927:	50                   	push   %eax
80104928:	57                   	push   %edi
80104929:	53                   	push   %ebx
8010492a:	e8 71 d3 ff ff       	call   80101ca0 <dirlookup>
8010492f:	83 c4 10             	add    $0x10,%esp
80104932:	89 c6                	mov    %eax,%esi
80104934:	85 c0                	test   %eax,%eax
80104936:	74 48                	je     80104980 <create+0x90>
    iunlockput(dp);
80104938:	83 ec 0c             	sub    $0xc,%esp
8010493b:	53                   	push   %ebx
8010493c:	e8 cf d0 ff ff       	call   80101a10 <iunlockput>
    ilock(ip);
80104941:	89 34 24             	mov    %esi,(%esp)
80104944:	e8 07 ce ff ff       	call   80101750 <ilock>
    if(type == T_FILE && ip->type == T_FILE)
80104949:	83 c4 10             	add    $0x10,%esp
8010494c:	66 83 7d c4 02       	cmpw   $0x2,-0x3c(%ebp)
80104951:	75 15                	jne    80104968 <create+0x78>
80104953:	66 83 7e 10 02       	cmpw   $0x2,0x10(%esi)
80104958:	75 0e                	jne    80104968 <create+0x78>
    panic("create: dirlink");

  iunlockput(dp);

  return ip;
}
8010495a:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010495d:	89 f0                	mov    %esi,%eax
8010495f:	5b                   	pop    %ebx
80104960:	5e                   	pop    %esi
80104961:	5f                   	pop    %edi
80104962:	5d                   	pop    %ebp
80104963:	c3                   	ret
80104964:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    iunlockput(ip);
80104968:	83 ec 0c             	sub    $0xc,%esp
8010496b:	56                   	push   %esi
8010496c:	e8 9f d0 ff ff       	call   80101a10 <iunlockput>
    return 0;
80104971:	83 c4 10             	add    $0x10,%esp
}
80104974:	8d 65 f4             	lea    -0xc(%ebp),%esp
    return 0;
80104977:	31 f6                	xor    %esi,%esi
}
80104979:	5b                   	pop    %ebx
8010497a:	89 f0                	mov    %esi,%eax
8010497c:	5e                   	pop    %esi
8010497d:	5f                   	pop    %edi
8010497e:	5d                   	pop    %ebp
8010497f:	c3                   	ret
  if((ip = ialloc(dp->dev, type)) == 0)
80104980:	0f bf 45 c4          	movswl -0x3c(%ebp),%eax
80104984:	83 ec 08             	sub    $0x8,%esp
80104987:	50                   	push   %eax
80104988:	ff 33                	push   (%ebx)
8010498a:	e8 51 cc ff ff       	call   801015e0 <ialloc>
8010498f:	83 c4 10             	add    $0x10,%esp
80104992:	89 c6                	mov    %eax,%esi
80104994:	85 c0                	test   %eax,%eax
80104996:	0f 84 bc 00 00 00    	je     80104a58 <create+0x168>
  ilock(ip);
8010499c:	83 ec 0c             	sub    $0xc,%esp
8010499f:	50                   	push   %eax
801049a0:	e8 ab cd ff ff       	call   80101750 <ilock>
  ip->major = major;
801049a5:	0f b7 45 c0          	movzwl -0x40(%ebp),%eax
801049a9:	66 89 46 12          	mov    %ax,0x12(%esi)
  ip->minor = minor;
801049ad:	0f b7 45 bc          	movzwl -0x44(%ebp),%eax
801049b1:	66 89 46 14          	mov    %ax,0x14(%esi)
  ip->nlink = 1;
801049b5:	b8 01 00 00 00       	mov    $0x1,%eax
801049ba:	66 89 46 16          	mov    %ax,0x16(%esi)
  iupdate(ip);
801049be:	89 34 24             	mov    %esi,(%esp)
801049c1:	e8 da cc ff ff       	call   801016a0 <iupdate>
  if(type == T_DIR){  // Create . and .. entries.
801049c6:	83 c4 10             	add    $0x10,%esp
801049c9:	66 83 7d c4 01       	cmpw   $0x1,-0x3c(%ebp)
801049ce:	74 30                	je     80104a00 <create+0x110>
  if(dirlink(dp, name, ip->inum) < 0)
801049d0:	83 ec 04             	sub    $0x4,%esp
801049d3:	ff 76 04             	push   0x4(%esi)
801049d6:	57                   	push   %edi
801049d7:	53                   	push   %ebx
801049d8:	e8 33 d5 ff ff       	call   80101f10 <dirlink>
801049dd:	83 c4 10             	add    $0x10,%esp
801049e0:	85 c0                	test   %eax,%eax
801049e2:	78 67                	js     80104a4b <create+0x15b>
  iunlockput(dp);
801049e4:	83 ec 0c             	sub    $0xc,%esp
801049e7:	53                   	push   %ebx
801049e8:	e8 23 d0 ff ff       	call   80101a10 <iunlockput>
  return ip;
801049ed:	83 c4 10             	add    $0x10,%esp
}
801049f0:	8d 65 f4             	lea    -0xc(%ebp),%esp
801049f3:	89 f0                	mov    %esi,%eax
801049f5:	5b                   	pop    %ebx
801049f6:	5e                   	pop    %esi
801049f7:	5f                   	pop    %edi
801049f8:	5d                   	pop    %ebp
801049f9:	c3                   	ret
801049fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    iupdate(dp);
80104a00:	83 ec 0c             	sub    $0xc,%esp
    dp->nlink++;  // for ".."
80104a03:	66 83 43 16 01       	addw   $0x1,0x16(%ebx)
    iupdate(dp);
80104a08:	53                   	push   %ebx
80104a09:	e8 92 cc ff ff       	call   801016a0 <iupdate>
    if(dirlink(ip, ".", ip->inum) < 0 || dirlink(ip, "..", dp->inum) < 0)
80104a0e:	83 c4 0c             	add    $0xc,%esp
80104a11:	ff 76 04             	push   0x4(%esi)
80104a14:	68 22 73 10 80       	push   $0x80107322
80104a19:	56                   	push   %esi
80104a1a:	e8 f1 d4 ff ff       	call   80101f10 <dirlink>
80104a1f:	83 c4 10             	add    $0x10,%esp
80104a22:	85 c0                	test   %eax,%eax
80104a24:	78 18                	js     80104a3e <create+0x14e>
80104a26:	83 ec 04             	sub    $0x4,%esp
80104a29:	ff 73 04             	push   0x4(%ebx)
80104a2c:	68 21 73 10 80       	push   $0x80107321
80104a31:	56                   	push   %esi
80104a32:	e8 d9 d4 ff ff       	call   80101f10 <dirlink>
80104a37:	83 c4 10             	add    $0x10,%esp
80104a3a:	85 c0                	test   %eax,%eax
80104a3c:	79 92                	jns    801049d0 <create+0xe0>
      panic("create dots");
80104a3e:	83 ec 0c             	sub    $0xc,%esp
80104a41:	68 15 73 10 80       	push   $0x80107315
80104a46:	e8 15 b9 ff ff       	call   80100360 <panic>
    panic("create: dirlink");
80104a4b:	83 ec 0c             	sub    $0xc,%esp
80104a4e:	68 24 73 10 80       	push   $0x80107324
80104a53:	e8 08 b9 ff ff       	call   80100360 <panic>
    panic("create: ialloc");
80104a58:	83 ec 0c             	sub    $0xc,%esp
80104a5b:	68 06 73 10 80       	push   $0x80107306
80104a60:	e8 fb b8 ff ff       	call   80100360 <panic>
80104a65:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104a6c:	00 
80104a6d:	8d 76 00             	lea    0x0(%esi),%esi

80104a70 <sys_dup>:
{
80104a70:	55                   	push   %ebp
80104a71:	89 e5                	mov    %esp,%ebp
80104a73:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80104a74:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80104a77:	83 ec 1c             	sub    $0x1c,%esp
  if(argint(n, &fd) < 0)
80104a7a:	50                   	push   %eax
80104a7b:	6a 00                	push   $0x0
80104a7d:	e8 fe fc ff ff       	call   80104780 <argint>
80104a82:	83 c4 10             	add    $0x10,%esp
80104a85:	85 c0                	test   %eax,%eax
80104a87:	78 2f                	js     80104ab8 <sys_dup+0x48>
  if(fd < 0 || fd >= NOFILE || (f=proc->ofile[fd]) == 0)
80104a89:	8b 55 f4             	mov    -0xc(%ebp),%edx
80104a8c:	83 fa 0f             	cmp    $0xf,%edx
80104a8f:	77 27                	ja     80104ab8 <sys_dup+0x48>
80104a91:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80104a97:	8b 54 90 28          	mov    0x28(%eax,%edx,4),%edx
80104a9b:	85 d2                	test   %edx,%edx
80104a9d:	74 19                	je     80104ab8 <sys_dup+0x48>
  for(fd = 0; fd < NOFILE; fd++){
80104a9f:	31 db                	xor    %ebx,%ebx
80104aa1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if(proc->ofile[fd] == 0){
80104aa8:	8b 4c 98 28          	mov    0x28(%eax,%ebx,4),%ecx
80104aac:	85 c9                	test   %ecx,%ecx
80104aae:	74 18                	je     80104ac8 <sys_dup+0x58>
  for(fd = 0; fd < NOFILE; fd++){
80104ab0:	83 c3 01             	add    $0x1,%ebx
80104ab3:	83 fb 10             	cmp    $0x10,%ebx
80104ab6:	75 f0                	jne    80104aa8 <sys_dup+0x38>
    return -1;
80104ab8:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
}
80104abd:	89 d8                	mov    %ebx,%eax
80104abf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104ac2:	c9                   	leave
80104ac3:	c3                   	ret
80104ac4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  filedup(f);
80104ac8:	83 ec 0c             	sub    $0xc,%esp
      proc->ofile[fd] = f;
80104acb:	89 54 98 28          	mov    %edx,0x28(%eax,%ebx,4)
  filedup(f);
80104acf:	52                   	push   %edx
80104ad0:	e8 bb c3 ff ff       	call   80100e90 <filedup>
}
80104ad5:	89 d8                	mov    %ebx,%eax
  return fd;
80104ad7:	83 c4 10             	add    $0x10,%esp
}
80104ada:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80104add:	c9                   	leave
80104ade:	c3                   	ret
80104adf:	90                   	nop

80104ae0 <sys_read>:
{
80104ae0:	55                   	push   %ebp
80104ae1:	89 e5                	mov    %esp,%ebp
80104ae3:	56                   	push   %esi
80104ae4:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80104ae5:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
80104ae8:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
80104aeb:	53                   	push   %ebx
80104aec:	6a 00                	push   $0x0
80104aee:	e8 8d fc ff ff       	call   80104780 <argint>
80104af3:	83 c4 10             	add    $0x10,%esp
80104af6:	85 c0                	test   %eax,%eax
80104af8:	78 5e                	js     80104b58 <sys_read+0x78>
  if(fd < 0 || fd >= NOFILE || (f=proc->ofile[fd]) == 0)
80104afa:	8b 45 f4             	mov    -0xc(%ebp),%eax
80104afd:	83 f8 0f             	cmp    $0xf,%eax
80104b00:	77 56                	ja     80104b58 <sys_read+0x78>
80104b02:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
80104b09:	8b 74 82 28          	mov    0x28(%edx,%eax,4),%esi
80104b0d:	85 f6                	test   %esi,%esi
80104b0f:	74 47                	je     80104b58 <sys_read+0x78>
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argptr(1, &p, n) < 0)
80104b11:	83 ec 08             	sub    $0x8,%esp
80104b14:	8d 45 f0             	lea    -0x10(%ebp),%eax
80104b17:	50                   	push   %eax
80104b18:	6a 02                	push   $0x2
80104b1a:	e8 61 fc ff ff       	call   80104780 <argint>
80104b1f:	83 c4 10             	add    $0x10,%esp
80104b22:	85 c0                	test   %eax,%eax
80104b24:	78 32                	js     80104b58 <sys_read+0x78>
80104b26:	83 ec 04             	sub    $0x4,%esp
80104b29:	ff 75 f0             	push   -0x10(%ebp)
80104b2c:	53                   	push   %ebx
80104b2d:	6a 01                	push   $0x1
80104b2f:	e8 8c fc ff ff       	call   801047c0 <argptr>
80104b34:	83 c4 10             	add    $0x10,%esp
80104b37:	85 c0                	test   %eax,%eax
80104b39:	78 1d                	js     80104b58 <sys_read+0x78>
  return fileread(f, p, n);
80104b3b:	83 ec 04             	sub    $0x4,%esp
80104b3e:	ff 75 f0             	push   -0x10(%ebp)
80104b41:	ff 75 f4             	push   -0xc(%ebp)
80104b44:	56                   	push   %esi
80104b45:	e8 c6 c4 ff ff       	call   80101010 <fileread>
80104b4a:	83 c4 10             	add    $0x10,%esp
}
80104b4d:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104b50:	5b                   	pop    %ebx
80104b51:	5e                   	pop    %esi
80104b52:	5d                   	pop    %ebp
80104b53:	c3                   	ret
80104b54:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    return -1;
80104b58:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80104b5d:	eb ee                	jmp    80104b4d <sys_read+0x6d>
80104b5f:	90                   	nop

80104b60 <sys_write>:
{
80104b60:	55                   	push   %ebp
80104b61:	89 e5                	mov    %esp,%ebp
80104b63:	56                   	push   %esi
80104b64:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80104b65:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
80104b68:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
80104b6b:	53                   	push   %ebx
80104b6c:	6a 00                	push   $0x0
80104b6e:	e8 0d fc ff ff       	call   80104780 <argint>
80104b73:	83 c4 10             	add    $0x10,%esp
80104b76:	85 c0                	test   %eax,%eax
80104b78:	78 5e                	js     80104bd8 <sys_write+0x78>
  if(fd < 0 || fd >= NOFILE || (f=proc->ofile[fd]) == 0)
80104b7a:	8b 45 f4             	mov    -0xc(%ebp),%eax
80104b7d:	83 f8 0f             	cmp    $0xf,%eax
80104b80:	77 56                	ja     80104bd8 <sys_write+0x78>
80104b82:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
80104b89:	8b 74 82 28          	mov    0x28(%edx,%eax,4),%esi
80104b8d:	85 f6                	test   %esi,%esi
80104b8f:	74 47                	je     80104bd8 <sys_write+0x78>
  if(argfd(0, 0, &f) < 0 || argint(2, &n) < 0 || argptr(1, &p, n) < 0)
80104b91:	83 ec 08             	sub    $0x8,%esp
80104b94:	8d 45 f0             	lea    -0x10(%ebp),%eax
80104b97:	50                   	push   %eax
80104b98:	6a 02                	push   $0x2
80104b9a:	e8 e1 fb ff ff       	call   80104780 <argint>
80104b9f:	83 c4 10             	add    $0x10,%esp
80104ba2:	85 c0                	test   %eax,%eax
80104ba4:	78 32                	js     80104bd8 <sys_write+0x78>
80104ba6:	83 ec 04             	sub    $0x4,%esp
80104ba9:	ff 75 f0             	push   -0x10(%ebp)
80104bac:	53                   	push   %ebx
80104bad:	6a 01                	push   $0x1
80104baf:	e8 0c fc ff ff       	call   801047c0 <argptr>
80104bb4:	83 c4 10             	add    $0x10,%esp
80104bb7:	85 c0                	test   %eax,%eax
80104bb9:	78 1d                	js     80104bd8 <sys_write+0x78>
  return filewrite(f, p, n);
80104bbb:	83 ec 04             	sub    $0x4,%esp
80104bbe:	ff 75 f0             	push   -0x10(%ebp)
80104bc1:	ff 75 f4             	push   -0xc(%ebp)
80104bc4:	56                   	push   %esi
80104bc5:	e8 d6 c4 ff ff       	call   801010a0 <filewrite>
80104bca:	83 c4 10             	add    $0x10,%esp
}
80104bcd:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104bd0:	5b                   	pop    %ebx
80104bd1:	5e                   	pop    %esi
80104bd2:	5d                   	pop    %ebp
80104bd3:	c3                   	ret
80104bd4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    return -1;
80104bd8:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80104bdd:	eb ee                	jmp    80104bcd <sys_write+0x6d>
80104bdf:	90                   	nop

80104be0 <sys_close>:
{
80104be0:	55                   	push   %ebp
80104be1:	89 e5                	mov    %esp,%ebp
80104be3:	83 ec 20             	sub    $0x20,%esp
  if(argint(n, &fd) < 0)
80104be6:	8d 45 f4             	lea    -0xc(%ebp),%eax
80104be9:	50                   	push   %eax
80104bea:	6a 00                	push   $0x0
80104bec:	e8 8f fb ff ff       	call   80104780 <argint>
80104bf1:	83 c4 10             	add    $0x10,%esp
80104bf4:	85 c0                	test   %eax,%eax
80104bf6:	78 38                	js     80104c30 <sys_close+0x50>
  if(fd < 0 || fd >= NOFILE || (f=proc->ofile[fd]) == 0)
80104bf8:	8b 45 f4             	mov    -0xc(%ebp),%eax
80104bfb:	83 f8 0f             	cmp    $0xf,%eax
80104bfe:	77 30                	ja     80104c30 <sys_close+0x50>
80104c00:	65 8b 0d 04 00 00 00 	mov    %gs:0x4,%ecx
80104c07:	83 c0 08             	add    $0x8,%eax
80104c0a:	8b 54 81 08          	mov    0x8(%ecx,%eax,4),%edx
80104c0e:	85 d2                	test   %edx,%edx
80104c10:	74 1e                	je     80104c30 <sys_close+0x50>
  fileclose(f);
80104c12:	83 ec 0c             	sub    $0xc,%esp
  proc->ofile[fd] = 0;
80104c15:	c7 44 81 08 00 00 00 	movl   $0x0,0x8(%ecx,%eax,4)
80104c1c:	00 
  fileclose(f);
80104c1d:	52                   	push   %edx
80104c1e:	e8 bd c2 ff ff       	call   80100ee0 <fileclose>
  return 0;
80104c23:	83 c4 10             	add    $0x10,%esp
80104c26:	31 c0                	xor    %eax,%eax
}
80104c28:	c9                   	leave
80104c29:	c3                   	ret
80104c2a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80104c30:	c9                   	leave
    return -1;
80104c31:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80104c36:	c3                   	ret
80104c37:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104c3e:	00 
80104c3f:	90                   	nop

80104c40 <sys_fstat>:
{
80104c40:	55                   	push   %ebp
80104c41:	89 e5                	mov    %esp,%ebp
80104c43:	56                   	push   %esi
80104c44:	53                   	push   %ebx
  if(argint(n, &fd) < 0)
80104c45:	8d 5d f4             	lea    -0xc(%ebp),%ebx
{
80104c48:	83 ec 18             	sub    $0x18,%esp
  if(argint(n, &fd) < 0)
80104c4b:	53                   	push   %ebx
80104c4c:	6a 00                	push   $0x0
80104c4e:	e8 2d fb ff ff       	call   80104780 <argint>
80104c53:	83 c4 10             	add    $0x10,%esp
80104c56:	85 c0                	test   %eax,%eax
80104c58:	78 46                	js     80104ca0 <sys_fstat+0x60>
  if(fd < 0 || fd >= NOFILE || (f=proc->ofile[fd]) == 0)
80104c5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
80104c5d:	83 f8 0f             	cmp    $0xf,%eax
80104c60:	77 3e                	ja     80104ca0 <sys_fstat+0x60>
80104c62:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
80104c69:	8b 74 82 28          	mov    0x28(%edx,%eax,4),%esi
80104c6d:	85 f6                	test   %esi,%esi
80104c6f:	74 2f                	je     80104ca0 <sys_fstat+0x60>
  if(argfd(0, 0, &f) < 0 || argptr(1, (void*)&st, sizeof(*st)) < 0)
80104c71:	83 ec 04             	sub    $0x4,%esp
80104c74:	6a 14                	push   $0x14
80104c76:	53                   	push   %ebx
80104c77:	6a 01                	push   $0x1
80104c79:	e8 42 fb ff ff       	call   801047c0 <argptr>
80104c7e:	83 c4 10             	add    $0x10,%esp
80104c81:	85 c0                	test   %eax,%eax
80104c83:	78 1b                	js     80104ca0 <sys_fstat+0x60>
  return filestat(f, st);
80104c85:	83 ec 08             	sub    $0x8,%esp
80104c88:	ff 75 f4             	push   -0xc(%ebp)
80104c8b:	56                   	push   %esi
80104c8c:	e8 2f c3 ff ff       	call   80100fc0 <filestat>
80104c91:	83 c4 10             	add    $0x10,%esp
}
80104c94:	8d 65 f8             	lea    -0x8(%ebp),%esp
80104c97:	5b                   	pop    %ebx
80104c98:	5e                   	pop    %esi
80104c99:	5d                   	pop    %ebp
80104c9a:	c3                   	ret
80104c9b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    return -1;
80104ca0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80104ca5:	eb ed                	jmp    80104c94 <sys_fstat+0x54>
80104ca7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104cae:	00 
80104caf:	90                   	nop

80104cb0 <sys_link>:
{
80104cb0:	55                   	push   %ebp
80104cb1:	89 e5                	mov    %esp,%ebp
80104cb3:	57                   	push   %edi
80104cb4:	56                   	push   %esi
  if(argstr(0, &old) < 0 || argstr(1, &new) < 0)
80104cb5:	8d 45 d4             	lea    -0x2c(%ebp),%eax
{
80104cb8:	53                   	push   %ebx
80104cb9:	83 ec 34             	sub    $0x34,%esp
  if(argstr(0, &old) < 0 || argstr(1, &new) < 0)
80104cbc:	50                   	push   %eax
80104cbd:	6a 00                	push   $0x0
80104cbf:	e8 4c fb ff ff       	call   80104810 <argstr>
80104cc4:	83 c4 10             	add    $0x10,%esp
80104cc7:	85 c0                	test   %eax,%eax
80104cc9:	0f 88 fb 00 00 00    	js     80104dca <sys_link+0x11a>
80104ccf:	83 ec 08             	sub    $0x8,%esp
80104cd2:	8d 45 d0             	lea    -0x30(%ebp),%eax
80104cd5:	50                   	push   %eax
80104cd6:	6a 01                	push   $0x1
80104cd8:	e8 33 fb ff ff       	call   80104810 <argstr>
80104cdd:	83 c4 10             	add    $0x10,%esp
80104ce0:	85 c0                	test   %eax,%eax
80104ce2:	0f 88 e2 00 00 00    	js     80104dca <sys_link+0x11a>
  begin_op();
80104ce8:	e8 53 e0 ff ff       	call   80102d40 <begin_op>
  if((ip = namei(old)) == 0){
80104ced:	83 ec 0c             	sub    $0xc,%esp
80104cf0:	ff 75 d4             	push   -0x2c(%ebp)
80104cf3:	e8 d8 d2 ff ff       	call   80101fd0 <namei>
80104cf8:	83 c4 10             	add    $0x10,%esp
80104cfb:	89 c3                	mov    %eax,%ebx
80104cfd:	85 c0                	test   %eax,%eax
80104cff:	0f 84 df 00 00 00    	je     80104de4 <sys_link+0x134>
  ilock(ip);
80104d05:	83 ec 0c             	sub    $0xc,%esp
80104d08:	50                   	push   %eax
80104d09:	e8 42 ca ff ff       	call   80101750 <ilock>
  if(ip->type == T_DIR){
80104d0e:	83 c4 10             	add    $0x10,%esp
80104d11:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
80104d16:	0f 84 b5 00 00 00    	je     80104dd1 <sys_link+0x121>
  iupdate(ip);
80104d1c:	83 ec 0c             	sub    $0xc,%esp
  ip->nlink++;
80104d1f:	66 83 43 16 01       	addw   $0x1,0x16(%ebx)
  if((dp = nameiparent(new, name)) == 0)
80104d24:	8d 7d da             	lea    -0x26(%ebp),%edi
  iupdate(ip);
80104d27:	53                   	push   %ebx
80104d28:	e8 73 c9 ff ff       	call   801016a0 <iupdate>
  iunlock(ip);
80104d2d:	89 1c 24             	mov    %ebx,(%esp)
80104d30:	e8 2b cb ff ff       	call   80101860 <iunlock>
  if((dp = nameiparent(new, name)) == 0)
80104d35:	58                   	pop    %eax
80104d36:	5a                   	pop    %edx
80104d37:	57                   	push   %edi
80104d38:	ff 75 d0             	push   -0x30(%ebp)
80104d3b:	e8 b0 d2 ff ff       	call   80101ff0 <nameiparent>
80104d40:	83 c4 10             	add    $0x10,%esp
80104d43:	89 c6                	mov    %eax,%esi
80104d45:	85 c0                	test   %eax,%eax
80104d47:	74 5b                	je     80104da4 <sys_link+0xf4>
  ilock(dp);
80104d49:	83 ec 0c             	sub    $0xc,%esp
80104d4c:	50                   	push   %eax
80104d4d:	e8 fe c9 ff ff       	call   80101750 <ilock>
  if(dp->dev != ip->dev || dirlink(dp, name, ip->inum) < 0){
80104d52:	8b 03                	mov    (%ebx),%eax
80104d54:	83 c4 10             	add    $0x10,%esp
80104d57:	39 06                	cmp    %eax,(%esi)
80104d59:	75 3d                	jne    80104d98 <sys_link+0xe8>
80104d5b:	83 ec 04             	sub    $0x4,%esp
80104d5e:	ff 73 04             	push   0x4(%ebx)
80104d61:	57                   	push   %edi
80104d62:	56                   	push   %esi
80104d63:	e8 a8 d1 ff ff       	call   80101f10 <dirlink>
80104d68:	83 c4 10             	add    $0x10,%esp
80104d6b:	85 c0                	test   %eax,%eax
80104d6d:	78 29                	js     80104d98 <sys_link+0xe8>
  iunlockput(dp);
80104d6f:	83 ec 0c             	sub    $0xc,%esp
80104d72:	56                   	push   %esi
80104d73:	e8 98 cc ff ff       	call   80101a10 <iunlockput>
  iput(ip);
80104d78:	89 1c 24             	mov    %ebx,(%esp)
80104d7b:	e8 40 cb ff ff       	call   801018c0 <iput>
  end_op();
80104d80:	e8 2b e0 ff ff       	call   80102db0 <end_op>
  return 0;
80104d85:	83 c4 10             	add    $0x10,%esp
80104d88:	31 c0                	xor    %eax,%eax
}
80104d8a:	8d 65 f4             	lea    -0xc(%ebp),%esp
80104d8d:	5b                   	pop    %ebx
80104d8e:	5e                   	pop    %esi
80104d8f:	5f                   	pop    %edi
80104d90:	5d                   	pop    %ebp
80104d91:	c3                   	ret
80104d92:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    iunlockput(dp);
80104d98:	83 ec 0c             	sub    $0xc,%esp
80104d9b:	56                   	push   %esi
80104d9c:	e8 6f cc ff ff       	call   80101a10 <iunlockput>
    goto bad;
80104da1:	83 c4 10             	add    $0x10,%esp
  ilock(ip);
80104da4:	83 ec 0c             	sub    $0xc,%esp
80104da7:	53                   	push   %ebx
80104da8:	e8 a3 c9 ff ff       	call   80101750 <ilock>
  ip->nlink--;
80104dad:	66 83 6b 16 01       	subw   $0x1,0x16(%ebx)
  iupdate(ip);
80104db2:	89 1c 24             	mov    %ebx,(%esp)
80104db5:	e8 e6 c8 ff ff       	call   801016a0 <iupdate>
  iunlockput(ip);
80104dba:	89 1c 24             	mov    %ebx,(%esp)
80104dbd:	e8 4e cc ff ff       	call   80101a10 <iunlockput>
  end_op();
80104dc2:	e8 e9 df ff ff       	call   80102db0 <end_op>
  return -1;
80104dc7:	83 c4 10             	add    $0x10,%esp
    return -1;
80104dca:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80104dcf:	eb b9                	jmp    80104d8a <sys_link+0xda>
    iunlockput(ip);
80104dd1:	83 ec 0c             	sub    $0xc,%esp
80104dd4:	53                   	push   %ebx
80104dd5:	e8 36 cc ff ff       	call   80101a10 <iunlockput>
    end_op();
80104dda:	e8 d1 df ff ff       	call   80102db0 <end_op>
    return -1;
80104ddf:	83 c4 10             	add    $0x10,%esp
80104de2:	eb e6                	jmp    80104dca <sys_link+0x11a>
    end_op();
80104de4:	e8 c7 df ff ff       	call   80102db0 <end_op>
    return -1;
80104de9:	eb df                	jmp    80104dca <sys_link+0x11a>
80104deb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80104df0 <sys_unlink>:
{
80104df0:	55                   	push   %ebp
80104df1:	89 e5                	mov    %esp,%ebp
80104df3:	57                   	push   %edi
80104df4:	56                   	push   %esi
  if(argstr(0, &path) < 0)
80104df5:	8d 45 c0             	lea    -0x40(%ebp),%eax
{
80104df8:	53                   	push   %ebx
80104df9:	83 ec 54             	sub    $0x54,%esp
  if(argstr(0, &path) < 0)
80104dfc:	50                   	push   %eax
80104dfd:	6a 00                	push   $0x0
80104dff:	e8 0c fa ff ff       	call   80104810 <argstr>
80104e04:	83 c4 10             	add    $0x10,%esp
80104e07:	85 c0                	test   %eax,%eax
80104e09:	0f 88 54 01 00 00    	js     80104f63 <sys_unlink+0x173>
  begin_op();
80104e0f:	e8 2c df ff ff       	call   80102d40 <begin_op>
  if((dp = nameiparent(path, name)) == 0){
80104e14:	8d 5d ca             	lea    -0x36(%ebp),%ebx
80104e17:	83 ec 08             	sub    $0x8,%esp
80104e1a:	53                   	push   %ebx
80104e1b:	ff 75 c0             	push   -0x40(%ebp)
80104e1e:	e8 cd d1 ff ff       	call   80101ff0 <nameiparent>
80104e23:	83 c4 10             	add    $0x10,%esp
80104e26:	89 45 b4             	mov    %eax,-0x4c(%ebp)
80104e29:	85 c0                	test   %eax,%eax
80104e2b:	0f 84 58 01 00 00    	je     80104f89 <sys_unlink+0x199>
  ilock(dp);
80104e31:	8b 7d b4             	mov    -0x4c(%ebp),%edi
80104e34:	83 ec 0c             	sub    $0xc,%esp
80104e37:	57                   	push   %edi
80104e38:	e8 13 c9 ff ff       	call   80101750 <ilock>
  if(namecmp(name, ".") == 0 || namecmp(name, "..") == 0)
80104e3d:	58                   	pop    %eax
80104e3e:	5a                   	pop    %edx
80104e3f:	68 22 73 10 80       	push   $0x80107322
80104e44:	53                   	push   %ebx
80104e45:	e8 36 ce ff ff       	call   80101c80 <namecmp>
80104e4a:	83 c4 10             	add    $0x10,%esp
80104e4d:	85 c0                	test   %eax,%eax
80104e4f:	0f 84 fb 00 00 00    	je     80104f50 <sys_unlink+0x160>
80104e55:	83 ec 08             	sub    $0x8,%esp
80104e58:	68 21 73 10 80       	push   $0x80107321
80104e5d:	53                   	push   %ebx
80104e5e:	e8 1d ce ff ff       	call   80101c80 <namecmp>
80104e63:	83 c4 10             	add    $0x10,%esp
80104e66:	85 c0                	test   %eax,%eax
80104e68:	0f 84 e2 00 00 00    	je     80104f50 <sys_unlink+0x160>
  if((ip = dirlookup(dp, name, &off)) == 0)
80104e6e:	83 ec 04             	sub    $0x4,%esp
80104e71:	8d 45 c4             	lea    -0x3c(%ebp),%eax
80104e74:	50                   	push   %eax
80104e75:	53                   	push   %ebx
80104e76:	57                   	push   %edi
80104e77:	e8 24 ce ff ff       	call   80101ca0 <dirlookup>
80104e7c:	83 c4 10             	add    $0x10,%esp
80104e7f:	89 c3                	mov    %eax,%ebx
80104e81:	85 c0                	test   %eax,%eax
80104e83:	0f 84 c7 00 00 00    	je     80104f50 <sys_unlink+0x160>
  ilock(ip);
80104e89:	83 ec 0c             	sub    $0xc,%esp
80104e8c:	50                   	push   %eax
80104e8d:	e8 be c8 ff ff       	call   80101750 <ilock>
  if(ip->nlink < 1)
80104e92:	83 c4 10             	add    $0x10,%esp
80104e95:	66 83 7b 16 00       	cmpw   $0x0,0x16(%ebx)
80104e9a:	0f 8e 0a 01 00 00    	jle    80104faa <sys_unlink+0x1ba>
  if(ip->type == T_DIR && !isdirempty(ip)){
80104ea0:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
80104ea5:	8d 7d d8             	lea    -0x28(%ebp),%edi
80104ea8:	74 66                	je     80104f10 <sys_unlink+0x120>
  memset(&de, 0, sizeof(de));
80104eaa:	83 ec 04             	sub    $0x4,%esp
80104ead:	6a 10                	push   $0x10
80104eaf:	6a 00                	push   $0x0
80104eb1:	57                   	push   %edi
80104eb2:	e8 29 f6 ff ff       	call   801044e0 <memset>
  if(writei(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80104eb7:	6a 10                	push   $0x10
80104eb9:	ff 75 c4             	push   -0x3c(%ebp)
80104ebc:	57                   	push   %edi
80104ebd:	ff 75 b4             	push   -0x4c(%ebp)
80104ec0:	e8 9b cc ff ff       	call   80101b60 <writei>
80104ec5:	83 c4 20             	add    $0x20,%esp
80104ec8:	83 f8 10             	cmp    $0x10,%eax
80104ecb:	0f 85 cc 00 00 00    	jne    80104f9d <sys_unlink+0x1ad>
  if(ip->type == T_DIR){
80104ed1:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
80104ed6:	0f 84 94 00 00 00    	je     80104f70 <sys_unlink+0x180>
  iunlockput(dp);
80104edc:	83 ec 0c             	sub    $0xc,%esp
80104edf:	ff 75 b4             	push   -0x4c(%ebp)
80104ee2:	e8 29 cb ff ff       	call   80101a10 <iunlockput>
  ip->nlink--;
80104ee7:	66 83 6b 16 01       	subw   $0x1,0x16(%ebx)
  iupdate(ip);
80104eec:	89 1c 24             	mov    %ebx,(%esp)
80104eef:	e8 ac c7 ff ff       	call   801016a0 <iupdate>
  iunlockput(ip);
80104ef4:	89 1c 24             	mov    %ebx,(%esp)
80104ef7:	e8 14 cb ff ff       	call   80101a10 <iunlockput>
  end_op();
80104efc:	e8 af de ff ff       	call   80102db0 <end_op>
  return 0;
80104f01:	83 c4 10             	add    $0x10,%esp
80104f04:	31 c0                	xor    %eax,%eax
}
80104f06:	8d 65 f4             	lea    -0xc(%ebp),%esp
80104f09:	5b                   	pop    %ebx
80104f0a:	5e                   	pop    %esi
80104f0b:	5f                   	pop    %edi
80104f0c:	5d                   	pop    %ebp
80104f0d:	c3                   	ret
80104f0e:	66 90                	xchg   %ax,%ax
  for(off=2*sizeof(de); off<dp->size; off+=sizeof(de)){
80104f10:	83 7b 18 20          	cmpl   $0x20,0x18(%ebx)
80104f14:	76 94                	jbe    80104eaa <sys_unlink+0xba>
80104f16:	be 20 00 00 00       	mov    $0x20,%esi
80104f1b:	eb 0b                	jmp    80104f28 <sys_unlink+0x138>
80104f1d:	8d 76 00             	lea    0x0(%esi),%esi
80104f20:	83 c6 10             	add    $0x10,%esi
80104f23:	3b 73 18             	cmp    0x18(%ebx),%esi
80104f26:	73 82                	jae    80104eaa <sys_unlink+0xba>
    if(readi(dp, (char*)&de, off, sizeof(de)) != sizeof(de))
80104f28:	6a 10                	push   $0x10
80104f2a:	56                   	push   %esi
80104f2b:	57                   	push   %edi
80104f2c:	53                   	push   %ebx
80104f2d:	e8 2e cb ff ff       	call   80101a60 <readi>
80104f32:	83 c4 10             	add    $0x10,%esp
80104f35:	83 f8 10             	cmp    $0x10,%eax
80104f38:	75 56                	jne    80104f90 <sys_unlink+0x1a0>
    if(de.inum != 0)
80104f3a:	66 83 7d d8 00       	cmpw   $0x0,-0x28(%ebp)
80104f3f:	74 df                	je     80104f20 <sys_unlink+0x130>
    iunlockput(ip);
80104f41:	83 ec 0c             	sub    $0xc,%esp
80104f44:	53                   	push   %ebx
80104f45:	e8 c6 ca ff ff       	call   80101a10 <iunlockput>
    goto bad;
80104f4a:	83 c4 10             	add    $0x10,%esp
80104f4d:	8d 76 00             	lea    0x0(%esi),%esi
  iunlockput(dp);
80104f50:	83 ec 0c             	sub    $0xc,%esp
80104f53:	ff 75 b4             	push   -0x4c(%ebp)
80104f56:	e8 b5 ca ff ff       	call   80101a10 <iunlockput>
  end_op();
80104f5b:	e8 50 de ff ff       	call   80102db0 <end_op>
  return -1;
80104f60:	83 c4 10             	add    $0x10,%esp
    return -1;
80104f63:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80104f68:	eb 9c                	jmp    80104f06 <sys_unlink+0x116>
80104f6a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    dp->nlink--;
80104f70:	8b 45 b4             	mov    -0x4c(%ebp),%eax
    iupdate(dp);
80104f73:	83 ec 0c             	sub    $0xc,%esp
    dp->nlink--;
80104f76:	66 83 68 16 01       	subw   $0x1,0x16(%eax)
    iupdate(dp);
80104f7b:	50                   	push   %eax
80104f7c:	e8 1f c7 ff ff       	call   801016a0 <iupdate>
80104f81:	83 c4 10             	add    $0x10,%esp
80104f84:	e9 53 ff ff ff       	jmp    80104edc <sys_unlink+0xec>
    end_op();
80104f89:	e8 22 de ff ff       	call   80102db0 <end_op>
    return -1;
80104f8e:	eb d3                	jmp    80104f63 <sys_unlink+0x173>
      panic("isdirempty: readi");
80104f90:	83 ec 0c             	sub    $0xc,%esp
80104f93:	68 46 73 10 80       	push   $0x80107346
80104f98:	e8 c3 b3 ff ff       	call   80100360 <panic>
    panic("unlink: writei");
80104f9d:	83 ec 0c             	sub    $0xc,%esp
80104fa0:	68 58 73 10 80       	push   $0x80107358
80104fa5:	e8 b6 b3 ff ff       	call   80100360 <panic>
    panic("unlink: nlink < 1");
80104faa:	83 ec 0c             	sub    $0xc,%esp
80104fad:	68 34 73 10 80       	push   $0x80107334
80104fb2:	e8 a9 b3 ff ff       	call   80100360 <panic>
80104fb7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80104fbe:	00 
80104fbf:	90                   	nop

80104fc0 <sys_open>:

int
sys_open(void)
{
80104fc0:	55                   	push   %ebp
80104fc1:	89 e5                	mov    %esp,%ebp
80104fc3:	57                   	push   %edi
80104fc4:	56                   	push   %esi
  char *path;
  int fd, omode;
  struct file *f;
  struct inode *ip;

  if(argstr(0, &path) < 0 || argint(1, &omode) < 0)
80104fc5:	8d 45 e0             	lea    -0x20(%ebp),%eax
{
80104fc8:	53                   	push   %ebx
80104fc9:	83 ec 24             	sub    $0x24,%esp
  if(argstr(0, &path) < 0 || argint(1, &omode) < 0)
80104fcc:	50                   	push   %eax
80104fcd:	6a 00                	push   $0x0
80104fcf:	e8 3c f8 ff ff       	call   80104810 <argstr>
80104fd4:	83 c4 10             	add    $0x10,%esp
80104fd7:	85 c0                	test   %eax,%eax
80104fd9:	0f 88 96 00 00 00    	js     80105075 <sys_open+0xb5>
80104fdf:	83 ec 08             	sub    $0x8,%esp
80104fe2:	8d 45 e4             	lea    -0x1c(%ebp),%eax
80104fe5:	50                   	push   %eax
80104fe6:	6a 01                	push   $0x1
80104fe8:	e8 93 f7 ff ff       	call   80104780 <argint>
80104fed:	83 c4 10             	add    $0x10,%esp
80104ff0:	85 c0                	test   %eax,%eax
80104ff2:	0f 88 7d 00 00 00    	js     80105075 <sys_open+0xb5>
    return -1;

  begin_op();
80104ff8:	e8 43 dd ff ff       	call   80102d40 <begin_op>

  if(omode & O_CREATE){
80104ffd:	f6 45 e5 02          	testb  $0x2,-0x1b(%ebp)
80105001:	75 7d                	jne    80105080 <sys_open+0xc0>
    if(ip == 0){
      end_op();
      return -1;
    }
  } else {
    if((ip = namei(path)) == 0){
80105003:	83 ec 0c             	sub    $0xc,%esp
80105006:	ff 75 e0             	push   -0x20(%ebp)
80105009:	e8 c2 cf ff ff       	call   80101fd0 <namei>
8010500e:	83 c4 10             	add    $0x10,%esp
80105011:	89 c6                	mov    %eax,%esi
80105013:	85 c0                	test   %eax,%eax
80105015:	0f 84 82 00 00 00    	je     8010509d <sys_open+0xdd>
      end_op();
      return -1;
    }
    ilock(ip);
8010501b:	83 ec 0c             	sub    $0xc,%esp
8010501e:	50                   	push   %eax
8010501f:	e8 2c c7 ff ff       	call   80101750 <ilock>
    if(ip->type == T_DIR && omode != O_RDONLY){
80105024:	83 c4 10             	add    $0x10,%esp
80105027:	66 83 7e 10 01       	cmpw   $0x1,0x10(%esi)
8010502c:	0f 84 be 00 00 00    	je     801050f0 <sys_open+0x130>
      end_op();
      return -1;
    }
  }

  if((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0){
80105032:	e8 e9 bd ff ff       	call   80100e20 <filealloc>
80105037:	89 c7                	mov    %eax,%edi
80105039:	85 c0                	test   %eax,%eax
8010503b:	74 27                	je     80105064 <sys_open+0xa4>
    if(proc->ofile[fd] == 0){
8010503d:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
  for(fd = 0; fd < NOFILE; fd++){
80105043:	31 db                	xor    %ebx,%ebx
80105045:	8d 76 00             	lea    0x0(%esi),%esi
    if(proc->ofile[fd] == 0){
80105048:	8b 54 98 28          	mov    0x28(%eax,%ebx,4),%edx
8010504c:	85 d2                	test   %edx,%edx
8010504e:	74 58                	je     801050a8 <sys_open+0xe8>
  for(fd = 0; fd < NOFILE; fd++){
80105050:	83 c3 01             	add    $0x1,%ebx
80105053:	83 fb 10             	cmp    $0x10,%ebx
80105056:	75 f0                	jne    80105048 <sys_open+0x88>
    if(f)
      fileclose(f);
80105058:	83 ec 0c             	sub    $0xc,%esp
8010505b:	57                   	push   %edi
8010505c:	e8 7f be ff ff       	call   80100ee0 <fileclose>
80105061:	83 c4 10             	add    $0x10,%esp
    iunlockput(ip);
80105064:	83 ec 0c             	sub    $0xc,%esp
80105067:	56                   	push   %esi
80105068:	e8 a3 c9 ff ff       	call   80101a10 <iunlockput>
    end_op();
8010506d:	e8 3e dd ff ff       	call   80102db0 <end_op>
    return -1;
80105072:	83 c4 10             	add    $0x10,%esp
    return -1;
80105075:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
8010507a:	eb 65                	jmp    801050e1 <sys_open+0x121>
8010507c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    ip = create(path, T_FILE, 0, 0);
80105080:	83 ec 0c             	sub    $0xc,%esp
80105083:	31 c9                	xor    %ecx,%ecx
80105085:	ba 02 00 00 00       	mov    $0x2,%edx
8010508a:	6a 00                	push   $0x0
8010508c:	8b 45 e0             	mov    -0x20(%ebp),%eax
8010508f:	e8 5c f8 ff ff       	call   801048f0 <create>
    if(ip == 0){
80105094:	83 c4 10             	add    $0x10,%esp
    ip = create(path, T_FILE, 0, 0);
80105097:	89 c6                	mov    %eax,%esi
    if(ip == 0){
80105099:	85 c0                	test   %eax,%eax
8010509b:	75 95                	jne    80105032 <sys_open+0x72>
      end_op();
8010509d:	e8 0e dd ff ff       	call   80102db0 <end_op>
      return -1;
801050a2:	eb d1                	jmp    80105075 <sys_open+0xb5>
801050a4:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  }
  iunlock(ip);
801050a8:	83 ec 0c             	sub    $0xc,%esp
      proc->ofile[fd] = f;
801050ab:	89 7c 98 28          	mov    %edi,0x28(%eax,%ebx,4)
  iunlock(ip);
801050af:	56                   	push   %esi
801050b0:	e8 ab c7 ff ff       	call   80101860 <iunlock>
  end_op();
801050b5:	e8 f6 dc ff ff       	call   80102db0 <end_op>

  f->type = FD_INODE;
801050ba:	c7 07 02 00 00 00    	movl   $0x2,(%edi)
  f->ip = ip;
  f->off = 0;
  f->readable = !(omode & O_WRONLY);
801050c0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
801050c3:	83 c4 10             	add    $0x10,%esp
  f->ip = ip;
801050c6:	89 77 10             	mov    %esi,0x10(%edi)
  f->readable = !(omode & O_WRONLY);
801050c9:	89 d0                	mov    %edx,%eax
  f->off = 0;
801050cb:	c7 47 14 00 00 00 00 	movl   $0x0,0x14(%edi)
  f->readable = !(omode & O_WRONLY);
801050d2:	f7 d0                	not    %eax
801050d4:	83 e0 01             	and    $0x1,%eax
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
801050d7:	83 e2 03             	and    $0x3,%edx
  f->readable = !(omode & O_WRONLY);
801050da:	88 47 08             	mov    %al,0x8(%edi)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
801050dd:	0f 95 47 09          	setne  0x9(%edi)
  return fd;
}
801050e1:	8d 65 f4             	lea    -0xc(%ebp),%esp
801050e4:	89 d8                	mov    %ebx,%eax
801050e6:	5b                   	pop    %ebx
801050e7:	5e                   	pop    %esi
801050e8:	5f                   	pop    %edi
801050e9:	5d                   	pop    %ebp
801050ea:	c3                   	ret
801050eb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(ip->type == T_DIR && omode != O_RDONLY){
801050f0:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
801050f3:	85 c9                	test   %ecx,%ecx
801050f5:	0f 84 37 ff ff ff    	je     80105032 <sys_open+0x72>
801050fb:	e9 64 ff ff ff       	jmp    80105064 <sys_open+0xa4>

80105100 <sys_mkdir>:

int
sys_mkdir(void)
{
80105100:	55                   	push   %ebp
80105101:	89 e5                	mov    %esp,%ebp
80105103:	83 ec 18             	sub    $0x18,%esp
  char *path;
  struct inode *ip;

  begin_op();
80105106:	e8 35 dc ff ff       	call   80102d40 <begin_op>
  if(argstr(0, &path) < 0 || (ip = create(path, T_DIR, 0, 0)) == 0){
8010510b:	83 ec 08             	sub    $0x8,%esp
8010510e:	8d 45 f4             	lea    -0xc(%ebp),%eax
80105111:	50                   	push   %eax
80105112:	6a 00                	push   $0x0
80105114:	e8 f7 f6 ff ff       	call   80104810 <argstr>
80105119:	83 c4 10             	add    $0x10,%esp
8010511c:	85 c0                	test   %eax,%eax
8010511e:	78 30                	js     80105150 <sys_mkdir+0x50>
80105120:	83 ec 0c             	sub    $0xc,%esp
80105123:	8b 45 f4             	mov    -0xc(%ebp),%eax
80105126:	31 c9                	xor    %ecx,%ecx
80105128:	ba 01 00 00 00       	mov    $0x1,%edx
8010512d:	6a 00                	push   $0x0
8010512f:	e8 bc f7 ff ff       	call   801048f0 <create>
80105134:	83 c4 10             	add    $0x10,%esp
80105137:	85 c0                	test   %eax,%eax
80105139:	74 15                	je     80105150 <sys_mkdir+0x50>
    end_op();
    return -1;
  }
  iunlockput(ip);
8010513b:	83 ec 0c             	sub    $0xc,%esp
8010513e:	50                   	push   %eax
8010513f:	e8 cc c8 ff ff       	call   80101a10 <iunlockput>
  end_op();
80105144:	e8 67 dc ff ff       	call   80102db0 <end_op>
  return 0;
80105149:	83 c4 10             	add    $0x10,%esp
8010514c:	31 c0                	xor    %eax,%eax
}
8010514e:	c9                   	leave
8010514f:	c3                   	ret
    end_op();
80105150:	e8 5b dc ff ff       	call   80102db0 <end_op>
    return -1;
80105155:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
8010515a:	c9                   	leave
8010515b:	c3                   	ret
8010515c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80105160 <sys_mknod>:

int
sys_mknod(void)
{
80105160:	55                   	push   %ebp
80105161:	89 e5                	mov    %esp,%ebp
80105163:	83 ec 18             	sub    $0x18,%esp
  struct inode *ip;
  char *path;
  int major, minor;

  begin_op();
80105166:	e8 d5 db ff ff       	call   80102d40 <begin_op>
  if((argstr(0, &path)) < 0 ||
8010516b:	83 ec 08             	sub    $0x8,%esp
8010516e:	8d 45 ec             	lea    -0x14(%ebp),%eax
80105171:	50                   	push   %eax
80105172:	6a 00                	push   $0x0
80105174:	e8 97 f6 ff ff       	call   80104810 <argstr>
80105179:	83 c4 10             	add    $0x10,%esp
8010517c:	85 c0                	test   %eax,%eax
8010517e:	78 60                	js     801051e0 <sys_mknod+0x80>
     argint(1, &major) < 0 ||
80105180:	83 ec 08             	sub    $0x8,%esp
80105183:	8d 45 f0             	lea    -0x10(%ebp),%eax
80105186:	50                   	push   %eax
80105187:	6a 01                	push   $0x1
80105189:	e8 f2 f5 ff ff       	call   80104780 <argint>
  if((argstr(0, &path)) < 0 ||
8010518e:	83 c4 10             	add    $0x10,%esp
80105191:	85 c0                	test   %eax,%eax
80105193:	78 4b                	js     801051e0 <sys_mknod+0x80>
     argint(2, &minor) < 0 ||
80105195:	83 ec 08             	sub    $0x8,%esp
80105198:	8d 45 f4             	lea    -0xc(%ebp),%eax
8010519b:	50                   	push   %eax
8010519c:	6a 02                	push   $0x2
8010519e:	e8 dd f5 ff ff       	call   80104780 <argint>
     argint(1, &major) < 0 ||
801051a3:	83 c4 10             	add    $0x10,%esp
801051a6:	85 c0                	test   %eax,%eax
801051a8:	78 36                	js     801051e0 <sys_mknod+0x80>
     (ip = create(path, T_DEV, major, minor)) == 0){
801051aa:	0f bf 45 f4          	movswl -0xc(%ebp),%eax
801051ae:	83 ec 0c             	sub    $0xc,%esp
801051b1:	0f bf 4d f0          	movswl -0x10(%ebp),%ecx
801051b5:	ba 03 00 00 00       	mov    $0x3,%edx
801051ba:	50                   	push   %eax
801051bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
801051be:	e8 2d f7 ff ff       	call   801048f0 <create>
     argint(2, &minor) < 0 ||
801051c3:	83 c4 10             	add    $0x10,%esp
801051c6:	85 c0                	test   %eax,%eax
801051c8:	74 16                	je     801051e0 <sys_mknod+0x80>
    end_op();
    return -1;
  }
  iunlockput(ip);
801051ca:	83 ec 0c             	sub    $0xc,%esp
801051cd:	50                   	push   %eax
801051ce:	e8 3d c8 ff ff       	call   80101a10 <iunlockput>
  end_op();
801051d3:	e8 d8 db ff ff       	call   80102db0 <end_op>
  return 0;
801051d8:	83 c4 10             	add    $0x10,%esp
801051db:	31 c0                	xor    %eax,%eax
}
801051dd:	c9                   	leave
801051de:	c3                   	ret
801051df:	90                   	nop
    end_op();
801051e0:	e8 cb db ff ff       	call   80102db0 <end_op>
    return -1;
801051e5:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801051ea:	c9                   	leave
801051eb:	c3                   	ret
801051ec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

801051f0 <sys_chdir>:

int
sys_chdir(void)
{
801051f0:	55                   	push   %ebp
801051f1:	89 e5                	mov    %esp,%ebp
801051f3:	53                   	push   %ebx
801051f4:	83 ec 14             	sub    $0x14,%esp
  char *path;
  struct inode *ip;

  begin_op();
801051f7:	e8 44 db ff ff       	call   80102d40 <begin_op>
  if(argstr(0, &path) < 0 || (ip = namei(path)) == 0){
801051fc:	83 ec 08             	sub    $0x8,%esp
801051ff:	8d 45 f4             	lea    -0xc(%ebp),%eax
80105202:	50                   	push   %eax
80105203:	6a 00                	push   $0x0
80105205:	e8 06 f6 ff ff       	call   80104810 <argstr>
8010520a:	83 c4 10             	add    $0x10,%esp
8010520d:	85 c0                	test   %eax,%eax
8010520f:	78 7f                	js     80105290 <sys_chdir+0xa0>
80105211:	83 ec 0c             	sub    $0xc,%esp
80105214:	ff 75 f4             	push   -0xc(%ebp)
80105217:	e8 b4 cd ff ff       	call   80101fd0 <namei>
8010521c:	83 c4 10             	add    $0x10,%esp
8010521f:	89 c3                	mov    %eax,%ebx
80105221:	85 c0                	test   %eax,%eax
80105223:	74 6b                	je     80105290 <sys_chdir+0xa0>
    end_op();
    return -1;
  }
  ilock(ip);
80105225:	83 ec 0c             	sub    $0xc,%esp
80105228:	50                   	push   %eax
80105229:	e8 22 c5 ff ff       	call   80101750 <ilock>
  if(ip->type != T_DIR){
8010522e:	83 c4 10             	add    $0x10,%esp
80105231:	66 83 7b 10 01       	cmpw   $0x1,0x10(%ebx)
80105236:	75 38                	jne    80105270 <sys_chdir+0x80>
    iunlockput(ip);
    end_op();
    return -1;
  }
  iunlock(ip);
80105238:	83 ec 0c             	sub    $0xc,%esp
8010523b:	53                   	push   %ebx
8010523c:	e8 1f c6 ff ff       	call   80101860 <iunlock>
  iput(proc->cwd);
80105241:	58                   	pop    %eax
80105242:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80105248:	ff 70 68             	push   0x68(%eax)
8010524b:	e8 70 c6 ff ff       	call   801018c0 <iput>
  end_op();
80105250:	e8 5b db ff ff       	call   80102db0 <end_op>
  proc->cwd = ip;
80105255:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
  return 0;
8010525b:	83 c4 10             	add    $0x10,%esp
  proc->cwd = ip;
8010525e:	89 58 68             	mov    %ebx,0x68(%eax)
  return 0;
80105261:	31 c0                	xor    %eax,%eax
}
80105263:	8b 5d fc             	mov    -0x4(%ebp),%ebx
80105266:	c9                   	leave
80105267:	c3                   	ret
80105268:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010526f:	00 
    iunlockput(ip);
80105270:	83 ec 0c             	sub    $0xc,%esp
80105273:	53                   	push   %ebx
80105274:	e8 97 c7 ff ff       	call   80101a10 <iunlockput>
    end_op();
80105279:	e8 32 db ff ff       	call   80102db0 <end_op>
    return -1;
8010527e:	83 c4 10             	add    $0x10,%esp
    return -1;
80105281:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105286:	eb db                	jmp    80105263 <sys_chdir+0x73>
80105288:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010528f:	00 
    end_op();
80105290:	e8 1b db ff ff       	call   80102db0 <end_op>
    return -1;
80105295:	eb ea                	jmp    80105281 <sys_chdir+0x91>
80105297:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010529e:	00 
8010529f:	90                   	nop

801052a0 <sys_exec>:

int
sys_exec(void)
{
801052a0:	55                   	push   %ebp
801052a1:	89 e5                	mov    %esp,%ebp
801052a3:	57                   	push   %edi
801052a4:	56                   	push   %esi
  char *path, *argv[MAXARG];
  int i;
  uint uargv, uarg;

  if(argstr(0, &path) < 0 || argint(1, (int*)&uargv) < 0){
801052a5:	8d 85 5c ff ff ff    	lea    -0xa4(%ebp),%eax
{
801052ab:	53                   	push   %ebx
801052ac:	81 ec a4 00 00 00    	sub    $0xa4,%esp
  if(argstr(0, &path) < 0 || argint(1, (int*)&uargv) < 0){
801052b2:	50                   	push   %eax
801052b3:	6a 00                	push   $0x0
801052b5:	e8 56 f5 ff ff       	call   80104810 <argstr>
801052ba:	83 c4 10             	add    $0x10,%esp
801052bd:	85 c0                	test   %eax,%eax
801052bf:	0f 88 87 00 00 00    	js     8010534c <sys_exec+0xac>
801052c5:	83 ec 08             	sub    $0x8,%esp
801052c8:	8d 85 60 ff ff ff    	lea    -0xa0(%ebp),%eax
801052ce:	50                   	push   %eax
801052cf:	6a 01                	push   $0x1
801052d1:	e8 aa f4 ff ff       	call   80104780 <argint>
801052d6:	83 c4 10             	add    $0x10,%esp
801052d9:	85 c0                	test   %eax,%eax
801052db:	78 6f                	js     8010534c <sys_exec+0xac>
    return -1;
  }
  memset(argv, 0, sizeof(argv));
801052dd:	83 ec 04             	sub    $0x4,%esp
801052e0:	8d b5 68 ff ff ff    	lea    -0x98(%ebp),%esi
  for(i=0;; i++){
801052e6:	31 db                	xor    %ebx,%ebx
  memset(argv, 0, sizeof(argv));
801052e8:	68 80 00 00 00       	push   $0x80
801052ed:	6a 00                	push   $0x0
801052ef:	56                   	push   %esi
801052f0:	e8 eb f1 ff ff       	call   801044e0 <memset>
801052f5:	83 c4 10             	add    $0x10,%esp
801052f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801052ff:	00 
    if(i >= NELEM(argv))
      return -1;
    if(fetchint(uargv+4*i, (int*)&uarg) < 0)
80105300:	83 ec 08             	sub    $0x8,%esp
80105303:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
80105309:	8d 3c 9d 00 00 00 00 	lea    0x0(,%ebx,4),%edi
80105310:	50                   	push   %eax
80105311:	8b 85 60 ff ff ff    	mov    -0xa0(%ebp),%eax
80105317:	01 f8                	add    %edi,%eax
80105319:	50                   	push   %eax
8010531a:	e8 e1 f3 ff ff       	call   80104700 <fetchint>
8010531f:	83 c4 10             	add    $0x10,%esp
80105322:	85 c0                	test   %eax,%eax
80105324:	78 26                	js     8010534c <sys_exec+0xac>
      return -1;
    if(uarg == 0){
80105326:	8b 85 64 ff ff ff    	mov    -0x9c(%ebp),%eax
8010532c:	85 c0                	test   %eax,%eax
8010532e:	74 30                	je     80105360 <sys_exec+0xc0>
      argv[i] = 0;
      break;
    }
    if(fetchstr(uarg, &argv[i]) < 0)
80105330:	83 ec 08             	sub    $0x8,%esp
80105333:	8d 14 3e             	lea    (%esi,%edi,1),%edx
80105336:	52                   	push   %edx
80105337:	50                   	push   %eax
80105338:	e8 f3 f3 ff ff       	call   80104730 <fetchstr>
8010533d:	83 c4 10             	add    $0x10,%esp
80105340:	85 c0                	test   %eax,%eax
80105342:	78 08                	js     8010534c <sys_exec+0xac>
  for(i=0;; i++){
80105344:	83 c3 01             	add    $0x1,%ebx
    if(i >= NELEM(argv))
80105347:	83 fb 20             	cmp    $0x20,%ebx
8010534a:	75 b4                	jne    80105300 <sys_exec+0x60>
      return -1;
  }
  return exec(path, argv);
}
8010534c:	8d 65 f4             	lea    -0xc(%ebp),%esp
    return -1;
8010534f:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105354:	5b                   	pop    %ebx
80105355:	5e                   	pop    %esi
80105356:	5f                   	pop    %edi
80105357:	5d                   	pop    %ebp
80105358:	c3                   	ret
80105359:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      argv[i] = 0;
80105360:	c7 84 9d 68 ff ff ff 	movl   $0x0,-0x98(%ebp,%ebx,4)
80105367:	00 00 00 00 
  return exec(path, argv);
8010536b:	83 ec 08             	sub    $0x8,%esp
8010536e:	56                   	push   %esi
8010536f:	ff b5 5c ff ff ff    	push   -0xa4(%ebp)
80105375:	e8 16 b7 ff ff       	call   80100a90 <exec>
8010537a:	83 c4 10             	add    $0x10,%esp
}
8010537d:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105380:	5b                   	pop    %ebx
80105381:	5e                   	pop    %esi
80105382:	5f                   	pop    %edi
80105383:	5d                   	pop    %ebp
80105384:	c3                   	ret
80105385:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010538c:	00 
8010538d:	8d 76 00             	lea    0x0(%esi),%esi

80105390 <sys_pipe>:

int
sys_pipe(void)
{
80105390:	55                   	push   %ebp
80105391:	89 e5                	mov    %esp,%ebp
80105393:	57                   	push   %edi
80105394:	56                   	push   %esi
  int *fd;
  struct file *rf, *wf;
  int fd0, fd1;

  if(argptr(0, (void*)&fd, 2*sizeof(fd[0])) < 0)
80105395:	8d 45 dc             	lea    -0x24(%ebp),%eax
{
80105398:	53                   	push   %ebx
80105399:	83 ec 20             	sub    $0x20,%esp
  if(argptr(0, (void*)&fd, 2*sizeof(fd[0])) < 0)
8010539c:	6a 08                	push   $0x8
8010539e:	50                   	push   %eax
8010539f:	6a 00                	push   $0x0
801053a1:	e8 1a f4 ff ff       	call   801047c0 <argptr>
801053a6:	83 c4 10             	add    $0x10,%esp
801053a9:	85 c0                	test   %eax,%eax
801053ab:	78 7f                	js     8010542c <sys_pipe+0x9c>
    return -1;
  if(pipealloc(&rf, &wf) < 0)
801053ad:	83 ec 08             	sub    $0x8,%esp
801053b0:	8d 45 e4             	lea    -0x1c(%ebp),%eax
801053b3:	50                   	push   %eax
801053b4:	8d 45 e0             	lea    -0x20(%ebp),%eax
801053b7:	50                   	push   %eax
801053b8:	e8 33 e1 ff ff       	call   801034f0 <pipealloc>
801053bd:	83 c4 10             	add    $0x10,%esp
801053c0:	85 c0                	test   %eax,%eax
801053c2:	78 68                	js     8010542c <sys_pipe+0x9c>
    if(proc->ofile[fd] == 0){
801053c4:	65 8b 0d 04 00 00 00 	mov    %gs:0x4,%ecx
  for(fd = 0; fd < NOFILE; fd++){
801053cb:	31 c0                	xor    %eax,%eax
    return -1;
  fd0 = -1;
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
801053cd:	8b 75 e0             	mov    -0x20(%ebp),%esi
    if(proc->ofile[fd] == 0){
801053d0:	8b 54 81 28          	mov    0x28(%ecx,%eax,4),%edx
801053d4:	85 d2                	test   %edx,%edx
801053d6:	74 18                	je     801053f0 <sys_pipe+0x60>
801053d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801053df:	00 
  for(fd = 0; fd < NOFILE; fd++){
801053e0:	83 c0 01             	add    $0x1,%eax
801053e3:	83 f8 10             	cmp    $0x10,%eax
801053e6:	74 2f                	je     80105417 <sys_pipe+0x87>
    if(proc->ofile[fd] == 0){
801053e8:	8b 54 81 28          	mov    0x28(%ecx,%eax,4),%edx
801053ec:	85 d2                	test   %edx,%edx
801053ee:	75 f0                	jne    801053e0 <sys_pipe+0x50>
      proc->ofile[fd] = f;
801053f0:	8d 58 08             	lea    0x8(%eax),%ebx
  if((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0){
801053f3:	8b 7d e4             	mov    -0x1c(%ebp),%edi
  for(fd = 0; fd < NOFILE; fd++){
801053f6:	31 d2                	xor    %edx,%edx
      proc->ofile[fd] = f;
801053f8:	89 74 99 08          	mov    %esi,0x8(%ecx,%ebx,4)
  for(fd = 0; fd < NOFILE; fd++){
801053fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(proc->ofile[fd] == 0){
80105400:	83 7c 91 28 00       	cmpl   $0x0,0x28(%ecx,%edx,4)
80105405:	74 31                	je     80105438 <sys_pipe+0xa8>
  for(fd = 0; fd < NOFILE; fd++){
80105407:	83 c2 01             	add    $0x1,%edx
8010540a:	83 fa 10             	cmp    $0x10,%edx
8010540d:	75 f1                	jne    80105400 <sys_pipe+0x70>
    if(fd0 >= 0)
      proc->ofile[fd0] = 0;
8010540f:	c7 44 99 08 00 00 00 	movl   $0x0,0x8(%ecx,%ebx,4)
80105416:	00 
    fileclose(rf);
80105417:	83 ec 0c             	sub    $0xc,%esp
8010541a:	56                   	push   %esi
8010541b:	e8 c0 ba ff ff       	call   80100ee0 <fileclose>
    fileclose(wf);
80105420:	58                   	pop    %eax
80105421:	ff 75 e4             	push   -0x1c(%ebp)
80105424:	e8 b7 ba ff ff       	call   80100ee0 <fileclose>
    return -1;
80105429:	83 c4 10             	add    $0x10,%esp
    return -1;
8010542c:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
80105431:	eb 16                	jmp    80105449 <sys_pipe+0xb9>
80105433:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      proc->ofile[fd] = f;
80105438:	89 7c 91 28          	mov    %edi,0x28(%ecx,%edx,4)
  }
  fd[0] = fd0;
8010543c:	8b 4d dc             	mov    -0x24(%ebp),%ecx
8010543f:	89 01                	mov    %eax,(%ecx)
  fd[1] = fd1;
80105441:	8b 45 dc             	mov    -0x24(%ebp),%eax
80105444:	89 50 04             	mov    %edx,0x4(%eax)
  return 0;
80105447:	31 c0                	xor    %eax,%eax
}
80105449:	8d 65 f4             	lea    -0xc(%ebp),%esp
8010544c:	5b                   	pop    %ebx
8010544d:	5e                   	pop    %esi
8010544e:	5f                   	pop    %edi
8010544f:	5d                   	pop    %ebp
80105450:	c3                   	ret
80105451:	66 90                	xchg   %ax,%ax
80105453:	66 90                	xchg   %ax,%ax
80105455:	66 90                	xchg   %ax,%ax
80105457:	66 90                	xchg   %ax,%ax
80105459:	66 90                	xchg   %ax,%ax
8010545b:	66 90                	xchg   %ax,%ax
8010545d:	66 90                	xchg   %ax,%ax
8010545f:	90                   	nop

80105460 <sys_fork>:
} ptable;

int
sys_fork(void)
{
  return fork();
80105460:	e9 8b e6 ff ff       	jmp    80103af0 <fork>
80105465:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010546c:	00 
8010546d:	8d 76 00             	lea    0x0(%esi),%esi

80105470 <sys_exit>:
}

int
sys_exit(void)
{
80105470:	55                   	push   %ebp
80105471:	89 e5                	mov    %esp,%ebp
80105473:	83 ec 08             	sub    $0x8,%esp
  exit();
80105476:	e8 e5 e8 ff ff       	call   80103d60 <exit>
  return 0;  // not reached
}
8010547b:	31 c0                	xor    %eax,%eax
8010547d:	c9                   	leave
8010547e:	c3                   	ret
8010547f:	90                   	nop

80105480 <sys_wait>:

int
sys_wait(void)
{
  return wait();
80105480:	e9 2b ea ff ff       	jmp    80103eb0 <wait>
80105485:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010548c:	00 
8010548d:	8d 76 00             	lea    0x0(%esi),%esi

80105490 <sys_kill>:
}

int
sys_kill(void)
{
80105490:	55                   	push   %ebp
80105491:	89 e5                	mov    %esp,%ebp
80105493:	83 ec 20             	sub    $0x20,%esp
  int pid;

  if(argint(0, &pid) < 0)
80105496:	8d 45 f4             	lea    -0xc(%ebp),%eax
80105499:	50                   	push   %eax
8010549a:	6a 00                	push   $0x0
8010549c:	e8 df f2 ff ff       	call   80104780 <argint>
801054a1:	83 c4 10             	add    $0x10,%esp
801054a4:	85 c0                	test   %eax,%eax
801054a6:	78 18                	js     801054c0 <sys_kill+0x30>
    return -1;
  return kill(pid);
801054a8:	83 ec 0c             	sub    $0xc,%esp
801054ab:	ff 75 f4             	push   -0xc(%ebp)
801054ae:	e8 4d ec ff ff       	call   80104100 <kill>
801054b3:	83 c4 10             	add    $0x10,%esp
}
801054b6:	c9                   	leave
801054b7:	c3                   	ret
801054b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801054bf:	00 
801054c0:	c9                   	leave
    return -1;
801054c1:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
801054c6:	c3                   	ret
801054c7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801054ce:	00 
801054cf:	90                   	nop

801054d0 <sys_getpid>:

int
sys_getpid(void)
{
  return proc->pid;
801054d0:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801054d6:	8b 40 10             	mov    0x10(%eax),%eax
}
801054d9:	c3                   	ret
801054da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

801054e0 <sys_getprocs>:

int
sys_getprocs(void){
801054e0:	55                   	push   %ebp
801054e1:	89 e5                	mov    %esp,%ebp
801054e3:	56                   	push   %esi
801054e4:	53                   	push   %ebx
  int max;
  struct uproc *p;
  int i=0;

  // if argint has trouble, return error -1
  if(argint(0,&max) < 0)
801054e5:	8d 45 f0             	lea    -0x10(%ebp),%eax
sys_getprocs(void){
801054e8:	83 ec 18             	sub    $0x18,%esp
  if(argint(0,&max) < 0)
801054eb:	50                   	push   %eax
801054ec:	6a 00                	push   $0x0
801054ee:	e8 8d f2 ff ff       	call   80104780 <argint>
801054f3:	83 c4 10             	add    $0x10,%esp
801054f6:	85 c0                	test   %eax,%eax
801054f8:	0f 88 88 00 00 00    	js     80105586 <sys_getprocs+0xa6>
    return -1;

  // if argptr for allocating struct size has trouble, return -1
  if(argptr(1,(char**)&p, max*sizeof(struct uproc)) < 0)
801054fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
80105501:	83 ec 04             	sub    $0x4,%esp
80105504:	8d 04 40             	lea    (%eax,%eax,2),%eax
80105507:	c1 e0 03             	shl    $0x3,%eax
8010550a:	50                   	push   %eax
8010550b:	8d 45 f4             	lea    -0xc(%ebp),%eax
8010550e:	50                   	push   %eax
8010550f:	6a 01                	push   $0x1
80105511:	e8 aa f2 ff ff       	call   801047c0 <argptr>
80105516:	83 c4 10             	add    $0x10,%esp
80105519:	85 c0                	test   %eax,%eax
8010551b:	78 69                	js     80105586 <sys_getprocs+0xa6>
8010551d:	bb 80 19 11 80       	mov    $0x80111980,%ebx
  int i=0;
80105522:	31 f6                	xor    %esi,%esi
80105524:	eb 15                	jmp    8010553b <sys_getprocs+0x5b>
80105526:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010552d:	00 
8010552e:	66 90                	xchg   %ax,%ax

  // create pointer to ptable processes
  struct proc *ptr = ptable.proc;

  // loop through ptable
  for(; ptr < &ptable.proc[NPROC]; ptr++)
80105530:	83 c3 7c             	add    $0x7c,%ebx
80105533:	81 fb 80 38 11 80    	cmp    $0x80113880,%ebx
80105539:	74 42                	je     8010557d <sys_getprocs+0x9d>
  {
    if(!(ptr->state == UNUSED))
8010553b:	8b 43 a0             	mov    -0x60(%ebx),%eax
8010553e:	85 c0                	test   %eax,%eax
80105540:	74 ee                	je     80105530 <sys_getprocs+0x50>
    {
      // if the process in ptable is not UNUSED, assign pid, parent pid, and name to uproc
      p[i].pid = ptr->pid;
80105542:	8b 4b a4             	mov    -0x5c(%ebx),%ecx
80105545:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105548:	8d 04 76             	lea    (%esi,%esi,2),%eax
      p[i].ppid = ptr->parent->pid;
      strncpy(p[i].name, ptr->name, 16);
8010554b:	83 ec 04             	sub    $0x4,%esp
      // add 1 to the process counter
      i++;
8010554e:	83 c6 01             	add    $0x1,%esi
      p[i].pid = ptr->pid;
80105551:	89 0c c2             	mov    %ecx,(%edx,%eax,8)
      p[i].ppid = ptr->parent->pid;
80105554:	8b 55 f4             	mov    -0xc(%ebp),%edx
80105557:	8d 04 c2             	lea    (%edx,%eax,8),%eax
8010555a:	8b 53 a8             	mov    -0x58(%ebx),%edx
      strncpy(p[i].name, ptr->name, 16);
8010555d:	83 c0 08             	add    $0x8,%eax
      p[i].ppid = ptr->parent->pid;
80105560:	8b 52 10             	mov    0x10(%edx),%edx
80105563:	89 50 fc             	mov    %edx,-0x4(%eax)
      strncpy(p[i].name, ptr->name, 16);
80105566:	6a 10                	push   $0x10
80105568:	53                   	push   %ebx
  for(; ptr < &ptable.proc[NPROC]; ptr++)
80105569:	83 c3 7c             	add    $0x7c,%ebx
      strncpy(p[i].name, ptr->name, 16);
8010556c:	50                   	push   %eax
8010556d:	e8 be f0 ff ff       	call   80104630 <strncpy>
      i++;
80105572:	83 c4 10             	add    $0x10,%esp
  for(; ptr < &ptable.proc[NPROC]; ptr++)
80105575:	81 fb 80 38 11 80    	cmp    $0x80113880,%ebx
8010557b:	75 be                	jne    8010553b <sys_getprocs+0x5b>
    }
  }
  
  // return the number of processes that are not UNUSED
  return i;
}
8010557d:	8d 65 f8             	lea    -0x8(%ebp),%esp
80105580:	89 f0                	mov    %esi,%eax
80105582:	5b                   	pop    %ebx
80105583:	5e                   	pop    %esi
80105584:	5d                   	pop    %ebp
80105585:	c3                   	ret
    return -1;
80105586:	be ff ff ff ff       	mov    $0xffffffff,%esi
8010558b:	eb f0                	jmp    8010557d <sys_getprocs+0x9d>
8010558d:	8d 76 00             	lea    0x0(%esi),%esi

80105590 <sys_sbrk>:

int
sys_sbrk(void)
{
80105590:	55                   	push   %ebp
80105591:	89 e5                	mov    %esp,%ebp
80105593:	53                   	push   %ebx
  int addr;
  int n;

  if(argint(0, &n) < 0)
80105594:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
80105597:	83 ec 1c             	sub    $0x1c,%esp
  if(argint(0, &n) < 0)
8010559a:	50                   	push   %eax
8010559b:	6a 00                	push   $0x0
8010559d:	e8 de f1 ff ff       	call   80104780 <argint>
801055a2:	83 c4 10             	add    $0x10,%esp
801055a5:	85 c0                	test   %eax,%eax
801055a7:	78 27                	js     801055d0 <sys_sbrk+0x40>
    return -1;
  addr = proc->sz;
801055a9:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
  if(growproc(n) < 0)
801055af:	83 ec 0c             	sub    $0xc,%esp
  addr = proc->sz;
801055b2:	8b 18                	mov    (%eax),%ebx
  if(growproc(n) < 0)
801055b4:	ff 75 f4             	push   -0xc(%ebp)
801055b7:	e8 c4 e4 ff ff       	call   80103a80 <growproc>
801055bc:	83 c4 10             	add    $0x10,%esp
801055bf:	85 c0                	test   %eax,%eax
801055c1:	78 0d                	js     801055d0 <sys_sbrk+0x40>
    return -1;
  return addr;
}
801055c3:	89 d8                	mov    %ebx,%eax
801055c5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801055c8:	c9                   	leave
801055c9:	c3                   	ret
801055ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    return -1;
801055d0:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
801055d5:	eb ec                	jmp    801055c3 <sys_sbrk+0x33>
801055d7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801055de:	00 
801055df:	90                   	nop

801055e0 <sys_sleep>:

int
sys_sleep(void)
{
801055e0:	55                   	push   %ebp
801055e1:	89 e5                	mov    %esp,%ebp
801055e3:	53                   	push   %ebx
  int n;
  uint ticks0;

  if(argint(0, &n) < 0)
801055e4:	8d 45 f4             	lea    -0xc(%ebp),%eax
{
801055e7:	83 ec 1c             	sub    $0x1c,%esp
  if(argint(0, &n) < 0)
801055ea:	50                   	push   %eax
801055eb:	6a 00                	push   $0x0
801055ed:	e8 8e f1 ff ff       	call   80104780 <argint>
801055f2:	83 c4 10             	add    $0x10,%esp
801055f5:	85 c0                	test   %eax,%eax
801055f7:	78 65                	js     8010565e <sys_sleep+0x7e>
    return -1;
  acquire(&tickslock);
801055f9:	83 ec 0c             	sub    $0xc,%esp
801055fc:	68 20 38 11 80       	push   $0x80113820
80105601:	e8 5a ec ff ff       	call   80104260 <acquire>
  ticks0 = ticks;
  while(ticks - ticks0 < n){
80105606:	8b 55 f4             	mov    -0xc(%ebp),%edx
  ticks0 = ticks;
80105609:	8b 1d 60 40 11 80    	mov    0x80114060,%ebx
  while(ticks - ticks0 < n){
8010560f:	83 c4 10             	add    $0x10,%esp
80105612:	85 d2                	test   %edx,%edx
80105614:	75 2b                	jne    80105641 <sys_sleep+0x61>
80105616:	eb 58                	jmp    80105670 <sys_sleep+0x90>
80105618:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010561f:	00 
    if(proc->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
80105620:	83 ec 08             	sub    $0x8,%esp
80105623:	68 20 38 11 80       	push   $0x80113820
80105628:	68 60 40 11 80       	push   $0x80114060
8010562d:	e8 ae e9 ff ff       	call   80103fe0 <sleep>
  while(ticks - ticks0 < n){
80105632:	a1 60 40 11 80       	mov    0x80114060,%eax
80105637:	83 c4 10             	add    $0x10,%esp
8010563a:	29 d8                	sub    %ebx,%eax
8010563c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
8010563f:	73 2f                	jae    80105670 <sys_sleep+0x90>
    if(proc->killed){
80105641:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80105647:	8b 40 24             	mov    0x24(%eax),%eax
8010564a:	85 c0                	test   %eax,%eax
8010564c:	74 d2                	je     80105620 <sys_sleep+0x40>
      release(&tickslock);
8010564e:	83 ec 0c             	sub    $0xc,%esp
80105651:	68 20 38 11 80       	push   $0x80113820
80105656:	e8 35 ee ff ff       	call   80104490 <release>
      return -1;
8010565b:	83 c4 10             	add    $0x10,%esp
  }
  release(&tickslock);
  return 0;
}
8010565e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    return -1;
80105661:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105666:	c9                   	leave
80105667:	c3                   	ret
80105668:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010566f:	00 
  release(&tickslock);
80105670:	83 ec 0c             	sub    $0xc,%esp
80105673:	68 20 38 11 80       	push   $0x80113820
80105678:	e8 13 ee ff ff       	call   80104490 <release>
}
8010567d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  return 0;
80105680:	83 c4 10             	add    $0x10,%esp
80105683:	31 c0                	xor    %eax,%eax
}
80105685:	c9                   	leave
80105686:	c3                   	ret
80105687:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010568e:	00 
8010568f:	90                   	nop

80105690 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
int
sys_uptime(void)
{
80105690:	55                   	push   %ebp
80105691:	89 e5                	mov    %esp,%ebp
80105693:	53                   	push   %ebx
80105694:	83 ec 10             	sub    $0x10,%esp
  uint xticks;

  acquire(&tickslock);
80105697:	68 20 38 11 80       	push   $0x80113820
8010569c:	e8 bf eb ff ff       	call   80104260 <acquire>
  xticks = ticks;
801056a1:	8b 1d 60 40 11 80    	mov    0x80114060,%ebx
  release(&tickslock);
801056a7:	c7 04 24 20 38 11 80 	movl   $0x80113820,(%esp)
801056ae:	e8 dd ed ff ff       	call   80104490 <release>
  return xticks;
}
801056b3:	89 d8                	mov    %ebx,%eax
801056b5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801056b8:	c9                   	leave
801056b9:	c3                   	ret
801056ba:	66 90                	xchg   %ax,%ax
801056bc:	66 90                	xchg   %ax,%ax
801056be:	66 90                	xchg   %ax,%ax

801056c0 <timerinit>:
#define TIMER_RATEGEN   0x04    // mode 2, rate generator
#define TIMER_16BIT     0x30    // r/w counter 16 bits, LSB first

void
timerinit(void)
{
801056c0:	55                   	push   %ebp
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
801056c1:	b8 34 00 00 00       	mov    $0x34,%eax
801056c6:	ba 43 00 00 00       	mov    $0x43,%edx
801056cb:	89 e5                	mov    %esp,%ebp
801056cd:	83 ec 14             	sub    $0x14,%esp
801056d0:	ee                   	out    %al,(%dx)
801056d1:	ba 40 00 00 00       	mov    $0x40,%edx
801056d6:	b8 9c ff ff ff       	mov    $0xffffff9c,%eax
801056db:	ee                   	out    %al,(%dx)
801056dc:	b8 2e 00 00 00       	mov    $0x2e,%eax
801056e1:	ee                   	out    %al,(%dx)
  // Interrupt 100 times/sec.
  outb(TIMER_MODE, TIMER_SEL0 | TIMER_RATEGEN | TIMER_16BIT);
  outb(IO_TIMER1, TIMER_DIV(100) % 256);
  outb(IO_TIMER1, TIMER_DIV(100) / 256);
  picenable(IRQ_TIMER);
801056e2:	6a 00                	push   $0x0
801056e4:	e8 37 dd ff ff       	call   80103420 <picenable>
}
801056e9:	83 c4 10             	add    $0x10,%esp
801056ec:	c9                   	leave
801056ed:	c3                   	ret

801056ee <alltraps>:

  # vectors.S sends all traps here.
.globl alltraps
alltraps:
  # Build trap frame.
  pushl %ds
801056ee:	1e                   	push   %ds
  pushl %es
801056ef:	06                   	push   %es
  pushl %fs
801056f0:	0f a0                	push   %fs
  pushl %gs
801056f2:	0f a8                	push   %gs
  pushal
801056f4:	60                   	pusha
  
  # Set up data and per-cpu segments.
  movw $(SEG_KDATA<<3), %ax
801056f5:	66 b8 10 00          	mov    $0x10,%ax
  movw %ax, %ds
801056f9:	8e d8                	mov    %eax,%ds
  movw %ax, %es
801056fb:	8e c0                	mov    %eax,%es
  movw $(SEG_KCPU<<3), %ax
801056fd:	66 b8 18 00          	mov    $0x18,%ax
  movw %ax, %fs
80105701:	8e e0                	mov    %eax,%fs
  movw %ax, %gs
80105703:	8e e8                	mov    %eax,%gs

  # Call trap(tf), where tf=%esp
  pushl %esp
80105705:	54                   	push   %esp
  call trap
80105706:	e8 c5 00 00 00       	call   801057d0 <trap>
  addl $4, %esp
8010570b:	83 c4 04             	add    $0x4,%esp

8010570e <trapret>:

  # Return falls through to trapret...
.globl trapret
trapret:
  popal
8010570e:	61                   	popa
  popl %gs
8010570f:	0f a9                	pop    %gs
  popl %fs
80105711:	0f a1                	pop    %fs
  popl %es
80105713:	07                   	pop    %es
  popl %ds
80105714:	1f                   	pop    %ds
  addl $0x8, %esp  # trapno and errcode
80105715:	83 c4 08             	add    $0x8,%esp
  iret
80105718:	cf                   	iret
80105719:	66 90                	xchg   %ax,%ax
8010571b:	66 90                	xchg   %ax,%ax
8010571d:	66 90                	xchg   %ax,%ax
8010571f:	90                   	nop

80105720 <tvinit>:
struct spinlock tickslock;
uint ticks;

void
tvinit(void)
{
80105720:	55                   	push   %ebp
  int i;

  for(i = 0; i < 256; i++)
80105721:	31 c0                	xor    %eax,%eax
{
80105723:	89 e5                	mov    %esp,%ebp
80105725:	83 ec 08             	sub    $0x8,%esp
80105728:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010572f:	00 
    SETGATE(idt[i], 0, SEG_KCODE<<3, vectors[i], 0);
80105730:	8b 14 85 0c a0 10 80 	mov    -0x7fef5ff4(,%eax,4),%edx
80105737:	c7 04 c5 62 38 11 80 	movl   $0x8e000008,-0x7feec79e(,%eax,8)
8010573e:	08 00 00 8e 
80105742:	66 89 14 c5 60 38 11 	mov    %dx,-0x7feec7a0(,%eax,8)
80105749:	80 
8010574a:	c1 ea 10             	shr    $0x10,%edx
8010574d:	66 89 14 c5 66 38 11 	mov    %dx,-0x7feec79a(,%eax,8)
80105754:	80 
  for(i = 0; i < 256; i++)
80105755:	83 c0 01             	add    $0x1,%eax
80105758:	3d 00 01 00 00       	cmp    $0x100,%eax
8010575d:	75 d1                	jne    80105730 <tvinit+0x10>
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);

  initlock(&tickslock, "time");
8010575f:	83 ec 08             	sub    $0x8,%esp
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);
80105762:	a1 0c a1 10 80       	mov    0x8010a10c,%eax
80105767:	c7 05 62 3a 11 80 08 	movl   $0xef000008,0x80113a62
8010576e:	00 00 ef 
  initlock(&tickslock, "time");
80105771:	68 67 73 10 80       	push   $0x80107367
80105776:	68 20 38 11 80       	push   $0x80113820
  SETGATE(idt[T_SYSCALL], 1, SEG_KCODE<<3, vectors[T_SYSCALL], DPL_USER);
8010577b:	66 a3 60 3a 11 80    	mov    %ax,0x80113a60
80105781:	c1 e8 10             	shr    $0x10,%eax
80105784:	66 a3 66 3a 11 80    	mov    %ax,0x80113a66
  initlock(&tickslock, "time");
8010578a:	e8 b1 ea ff ff       	call   80104240 <initlock>
}
8010578f:	83 c4 10             	add    $0x10,%esp
80105792:	c9                   	leave
80105793:	c3                   	ret
80105794:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010579b:	00 
8010579c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

801057a0 <idtinit>:

void
idtinit(void)
{
801057a0:	55                   	push   %ebp
  pd[0] = size-1;
801057a1:	b8 ff 07 00 00       	mov    $0x7ff,%eax
801057a6:	89 e5                	mov    %esp,%ebp
801057a8:	83 ec 10             	sub    $0x10,%esp
801057ab:	66 89 45 fa          	mov    %ax,-0x6(%ebp)
  pd[1] = (uint)p;
801057af:	b8 60 38 11 80       	mov    $0x80113860,%eax
801057b4:	66 89 45 fc          	mov    %ax,-0x4(%ebp)
  pd[2] = (uint)p >> 16;
801057b8:	c1 e8 10             	shr    $0x10,%eax
801057bb:	66 89 45 fe          	mov    %ax,-0x2(%ebp)
  asm volatile("lidt (%0)" : : "r" (pd));
801057bf:	8d 45 fa             	lea    -0x6(%ebp),%eax
801057c2:	0f 01 18             	lidtl  (%eax)
  lidt(idt, sizeof(idt));
}
801057c5:	c9                   	leave
801057c6:	c3                   	ret
801057c7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801057ce:	00 
801057cf:	90                   	nop

801057d0 <trap>:

//PAGEBREAK: 41
void
trap(struct trapframe *tf)
{
801057d0:	55                   	push   %ebp
801057d1:	89 e5                	mov    %esp,%ebp
801057d3:	57                   	push   %edi
801057d4:	56                   	push   %esi
801057d5:	53                   	push   %ebx
801057d6:	83 ec 0c             	sub    $0xc,%esp
801057d9:	8b 5d 08             	mov    0x8(%ebp),%ebx
  if(tf->trapno == T_SYSCALL){
801057dc:	8b 43 30             	mov    0x30(%ebx),%eax
801057df:	83 f8 40             	cmp    $0x40,%eax
801057e2:	0f 84 e8 00 00 00    	je     801058d0 <trap+0x100>
    if(proc->killed)
      exit();
    return;
  }

  switch(tf->trapno){
801057e8:	83 e8 20             	sub    $0x20,%eax
801057eb:	83 f8 1f             	cmp    $0x1f,%eax
801057ee:	77 60                	ja     80105850 <trap+0x80>
801057f0:	ff 24 85 7c 78 10 80 	jmp    *-0x7fef8784(,%eax,4)
801057f7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801057fe:	00 
801057ff:	90                   	nop
  case T_IRQ0 + IRQ_KBD:
    kbdintr();
    lapiceoi();
    break;
  case T_IRQ0 + IRQ_COM1:
    uartintr();
80105800:	e8 8b 03 00 00       	call   80105b90 <uartintr>
    lapiceoi();
80105805:	e8 e6 d0 ff ff       	call   801028f0 <lapiceoi>
  }

  // Force process exit if it has been killed and is in user space.
  // (If it is still executing in the kernel, let it keep running
  // until it gets to the regular system call return.)
  if(proc && proc->killed && (tf->cs&3) == DPL_USER)
8010580a:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80105810:	85 c0                	test   %eax,%eax
80105812:	74 2a                	je     8010583e <trap+0x6e>
80105814:	8b 50 24             	mov    0x24(%eax),%edx
80105817:	85 d2                	test   %edx,%edx
80105819:	0f 85 87 00 00 00    	jne    801058a6 <trap+0xd6>
    exit();

  // Force process to give up CPU on clock tick.
  // If interrupts were on while locks held, would need to check nlock.
  if(proc && proc->state == RUNNING && tf->trapno == T_IRQ0+IRQ_TIMER)
8010581f:	83 78 0c 04          	cmpl   $0x4,0xc(%eax)
80105823:	0f 84 7f 01 00 00    	je     801059a8 <trap+0x1d8>
    yield();

  // Check if the process has been killed since we yielded
  if(proc && proc->killed && (tf->cs&3) == DPL_USER)
80105829:	8b 40 24             	mov    0x24(%eax),%eax
8010582c:	85 c0                	test   %eax,%eax
8010582e:	74 0e                	je     8010583e <trap+0x6e>
80105830:	0f b7 43 3c          	movzwl 0x3c(%ebx),%eax
80105834:	f7 d0                	not    %eax
80105836:	a8 03                	test   $0x3,%al
80105838:	0f 84 b8 00 00 00    	je     801058f6 <trap+0x126>
    exit();
}
8010583e:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105841:	5b                   	pop    %ebx
80105842:	5e                   	pop    %esi
80105843:	5f                   	pop    %edi
80105844:	5d                   	pop    %ebp
80105845:	c3                   	ret
80105846:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010584d:	00 
8010584e:	66 90                	xchg   %ax,%ax
    if(proc == 0 || (tf->cs&3) == 0){
80105850:	65 8b 0d 04 00 00 00 	mov    %gs:0x4,%ecx
    cprintf("cpu%d: spurious interrupt at %x:%x\n",
80105857:	8b 73 38             	mov    0x38(%ebx),%esi
    if(proc == 0 || (tf->cs&3) == 0){
8010585a:	85 c9                	test   %ecx,%ecx
8010585c:	0f 84 68 01 00 00    	je     801059ca <trap+0x1fa>
80105862:	f6 43 3c 03          	testb  $0x3,0x3c(%ebx)
80105866:	0f 84 5e 01 00 00    	je     801059ca <trap+0x1fa>

static inline uint
rcr2(void)
{
  uint val;
  asm volatile("movl %%cr2,%0" : "=r" (val));
8010586c:	0f 20 d7             	mov    %cr2,%edi
    cprintf("pid %d %s: trap %d err %d on cpu %d "
8010586f:	e8 ec cf ff ff       	call   80102860 <cpunum>
80105874:	89 c2                	mov    %eax,%edx
            proc->pid, proc->name, tf->trapno, tf->err, cpunum(), tf->eip,
80105876:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
    cprintf("pid %d %s: trap %d err %d on cpu %d "
8010587c:	57                   	push   %edi
8010587d:	56                   	push   %esi
8010587e:	52                   	push   %edx
            proc->pid, proc->name, tf->trapno, tf->err, cpunum(), tf->eip,
8010587f:	8d 50 6c             	lea    0x6c(%eax),%edx
    cprintf("pid %d %s: trap %d err %d on cpu %d "
80105882:	ff 73 34             	push   0x34(%ebx)
80105885:	ff 73 30             	push   0x30(%ebx)
80105888:	52                   	push   %edx
80105889:	ff 70 10             	push   0x10(%eax)
8010588c:	68 78 75 10 80       	push   $0x80107578
80105891:	e8 fa ad ff ff       	call   80100690 <cprintf>
    proc->killed = 1;
80105896:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
8010589c:	83 c4 20             	add    $0x20,%esp
8010589f:	c7 40 24 01 00 00 00 	movl   $0x1,0x24(%eax)
  if(proc && proc->killed && (tf->cs&3) == DPL_USER)
801058a6:	0f b7 53 3c          	movzwl 0x3c(%ebx),%edx
801058aa:	f7 d2                	not    %edx
801058ac:	83 e2 03             	and    $0x3,%edx
801058af:	0f 85 6a ff ff ff    	jne    8010581f <trap+0x4f>
    exit();
801058b5:	e8 a6 e4 ff ff       	call   80103d60 <exit>
  if(proc && proc->state == RUNNING && tf->trapno == T_IRQ0+IRQ_TIMER)
801058ba:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801058c0:	85 c0                	test   %eax,%eax
801058c2:	0f 85 57 ff ff ff    	jne    8010581f <trap+0x4f>
801058c8:	e9 71 ff ff ff       	jmp    8010583e <trap+0x6e>
801058cd:	8d 76 00             	lea    0x0(%esi),%esi
    if(proc->killed)
801058d0:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801058d6:	8b 70 24             	mov    0x24(%eax),%esi
801058d9:	85 f6                	test   %esi,%esi
801058db:	75 2b                	jne    80105908 <trap+0x138>
    proc->tf = tf;
801058dd:	89 58 18             	mov    %ebx,0x18(%eax)
    syscall();
801058e0:	e8 9b ef ff ff       	call   80104880 <syscall>
    if(proc->killed)
801058e5:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801058eb:	8b 58 24             	mov    0x24(%eax),%ebx
801058ee:	85 db                	test   %ebx,%ebx
801058f0:	0f 84 48 ff ff ff    	je     8010583e <trap+0x6e>
}
801058f6:	8d 65 f4             	lea    -0xc(%ebp),%esp
801058f9:	5b                   	pop    %ebx
801058fa:	5e                   	pop    %esi
801058fb:	5f                   	pop    %edi
801058fc:	5d                   	pop    %ebp
      exit();
801058fd:	e9 5e e4 ff ff       	jmp    80103d60 <exit>
80105902:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      exit();
80105908:	e8 53 e4 ff ff       	call   80103d60 <exit>
    proc->tf = tf;
8010590d:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
80105913:	eb c8                	jmp    801058dd <trap+0x10d>
80105915:	8d 76 00             	lea    0x0(%esi),%esi
    cprintf("cpu%d: spurious interrupt at %x:%x\n",
80105918:	8b 7b 38             	mov    0x38(%ebx),%edi
8010591b:	0f b7 73 3c          	movzwl 0x3c(%ebx),%esi
8010591f:	e8 3c cf ff ff       	call   80102860 <cpunum>
80105924:	57                   	push   %edi
80105925:	56                   	push   %esi
80105926:	50                   	push   %eax
80105927:	68 20 75 10 80       	push   $0x80107520
8010592c:	e8 5f ad ff ff       	call   80100690 <cprintf>
    lapiceoi();
80105931:	e8 ba cf ff ff       	call   801028f0 <lapiceoi>
    break;
80105936:	83 c4 10             	add    $0x10,%esp
80105939:	e9 cc fe ff ff       	jmp    8010580a <trap+0x3a>
8010593e:	66 90                	xchg   %ax,%ax
    ideintr();
80105940:	e8 4b c8 ff ff       	call   80102190 <ideintr>
    lapiceoi();
80105945:	e8 a6 cf ff ff       	call   801028f0 <lapiceoi>
    break;
8010594a:	e9 bb fe ff ff       	jmp    8010580a <trap+0x3a>
8010594f:	90                   	nop
    kbdintr();
80105950:	e8 fb cd ff ff       	call   80102750 <kbdintr>
    lapiceoi();
80105955:	e8 96 cf ff ff       	call   801028f0 <lapiceoi>
    break;
8010595a:	e9 ab fe ff ff       	jmp    8010580a <trap+0x3a>
8010595f:	90                   	nop
    if(cpunum() == 0){
80105960:	e8 fb ce ff ff       	call   80102860 <cpunum>
80105965:	85 c0                	test   %eax,%eax
80105967:	0f 85 98 fe ff ff    	jne    80105805 <trap+0x35>
      acquire(&tickslock);
8010596d:	83 ec 0c             	sub    $0xc,%esp
80105970:	68 20 38 11 80       	push   $0x80113820
80105975:	e8 e6 e8 ff ff       	call   80104260 <acquire>
      ticks++;
8010597a:	83 05 60 40 11 80 01 	addl   $0x1,0x80114060
      wakeup(&ticks);
80105981:	c7 04 24 60 40 11 80 	movl   $0x80114060,(%esp)
80105988:	e8 13 e7 ff ff       	call   801040a0 <wakeup>
      release(&tickslock);
8010598d:	c7 04 24 20 38 11 80 	movl   $0x80113820,(%esp)
80105994:	e8 f7 ea ff ff       	call   80104490 <release>
80105999:	83 c4 10             	add    $0x10,%esp
    lapiceoi();
8010599c:	e9 64 fe ff ff       	jmp    80105805 <trap+0x35>
801059a1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  if(proc && proc->state == RUNNING && tf->trapno == T_IRQ0+IRQ_TIMER)
801059a8:	83 7b 30 20          	cmpl   $0x20,0x30(%ebx)
801059ac:	0f 85 77 fe ff ff    	jne    80105829 <trap+0x59>
    yield();
801059b2:	e8 e9 e5 ff ff       	call   80103fa0 <yield>
  if(proc && proc->killed && (tf->cs&3) == DPL_USER)
801059b7:	65 a1 04 00 00 00    	mov    %gs:0x4,%eax
801059bd:	85 c0                	test   %eax,%eax
801059bf:	0f 85 64 fe ff ff    	jne    80105829 <trap+0x59>
801059c5:	e9 74 fe ff ff       	jmp    8010583e <trap+0x6e>
801059ca:	0f 20 d7             	mov    %cr2,%edi
      cprintf("unexpected trap %d from cpu %d eip %x (cr2=0x%x)\n",
801059cd:	e8 8e ce ff ff       	call   80102860 <cpunum>
801059d2:	83 ec 0c             	sub    $0xc,%esp
801059d5:	57                   	push   %edi
801059d6:	56                   	push   %esi
801059d7:	50                   	push   %eax
801059d8:	ff 73 30             	push   0x30(%ebx)
801059db:	68 44 75 10 80       	push   $0x80107544
801059e0:	e8 ab ac ff ff       	call   80100690 <cprintf>
      panic("trap");
801059e5:	83 c4 14             	add    $0x14,%esp
801059e8:	68 6c 73 10 80       	push   $0x8010736c
801059ed:	e8 6e a9 ff ff       	call   80100360 <panic>
801059f2:	66 90                	xchg   %ax,%ax
801059f4:	66 90                	xchg   %ax,%ax
801059f6:	66 90                	xchg   %ax,%ax
801059f8:	66 90                	xchg   %ax,%ax
801059fa:	66 90                	xchg   %ax,%ax
801059fc:	66 90                	xchg   %ax,%ax
801059fe:	66 90                	xchg   %ax,%ax

80105a00 <uartgetc>:
}

static int
uartgetc(void)
{
  if(!uart)
80105a00:	a1 c0 a5 10 80       	mov    0x8010a5c0,%eax
80105a05:	85 c0                	test   %eax,%eax
80105a07:	74 17                	je     80105a20 <uartgetc+0x20>
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80105a09:	ba fd 03 00 00       	mov    $0x3fd,%edx
80105a0e:	ec                   	in     (%dx),%al
    return -1;
  if(!(inb(COM1+5) & 0x01))
80105a0f:	a8 01                	test   $0x1,%al
80105a11:	74 0d                	je     80105a20 <uartgetc+0x20>
80105a13:	ba f8 03 00 00       	mov    $0x3f8,%edx
80105a18:	ec                   	in     (%dx),%al
    return -1;
  return inb(COM1+0);
80105a19:	0f b6 c0             	movzbl %al,%eax
80105a1c:	c3                   	ret
80105a1d:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
80105a20:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80105a25:	c3                   	ret
80105a26:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105a2d:	00 
80105a2e:	66 90                	xchg   %ax,%ax

80105a30 <uartinit>:
{
80105a30:	55                   	push   %ebp
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80105a31:	31 c9                	xor    %ecx,%ecx
80105a33:	89 c8                	mov    %ecx,%eax
80105a35:	89 e5                	mov    %esp,%ebp
80105a37:	57                   	push   %edi
80105a38:	bf fa 03 00 00       	mov    $0x3fa,%edi
80105a3d:	56                   	push   %esi
80105a3e:	89 fa                	mov    %edi,%edx
80105a40:	53                   	push   %ebx
80105a41:	83 ec 1c             	sub    $0x1c,%esp
80105a44:	ee                   	out    %al,(%dx)
80105a45:	be fb 03 00 00       	mov    $0x3fb,%esi
80105a4a:	b8 80 ff ff ff       	mov    $0xffffff80,%eax
80105a4f:	89 f2                	mov    %esi,%edx
80105a51:	ee                   	out    %al,(%dx)
80105a52:	b8 0c 00 00 00       	mov    $0xc,%eax
80105a57:	ba f8 03 00 00       	mov    $0x3f8,%edx
80105a5c:	ee                   	out    %al,(%dx)
80105a5d:	bb f9 03 00 00       	mov    $0x3f9,%ebx
80105a62:	89 c8                	mov    %ecx,%eax
80105a64:	89 da                	mov    %ebx,%edx
80105a66:	ee                   	out    %al,(%dx)
80105a67:	b8 03 00 00 00       	mov    $0x3,%eax
80105a6c:	89 f2                	mov    %esi,%edx
80105a6e:	ee                   	out    %al,(%dx)
80105a6f:	ba fc 03 00 00       	mov    $0x3fc,%edx
80105a74:	89 c8                	mov    %ecx,%eax
80105a76:	ee                   	out    %al,(%dx)
80105a77:	b8 01 00 00 00       	mov    $0x1,%eax
80105a7c:	89 da                	mov    %ebx,%edx
80105a7e:	ee                   	out    %al,(%dx)
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80105a7f:	ba fd 03 00 00       	mov    $0x3fd,%edx
80105a84:	ec                   	in     (%dx),%al
  if(inb(COM1+5) == 0xFF)
80105a85:	3c ff                	cmp    $0xff,%al
80105a87:	0f 84 8c 00 00 00    	je     80105b19 <uartinit+0xe9>
  uart = 1;
80105a8d:	c7 05 c0 a5 10 80 01 	movl   $0x1,0x8010a5c0
80105a94:	00 00 00 
80105a97:	89 fa                	mov    %edi,%edx
80105a99:	ec                   	in     (%dx),%al
80105a9a:	ba f8 03 00 00       	mov    $0x3f8,%edx
80105a9f:	ec                   	in     (%dx),%al
  picenable(IRQ_COM1);
80105aa0:	83 ec 0c             	sub    $0xc,%esp
  for(p="xv6...\n"; *p; p++)
80105aa3:	bf 71 73 10 80       	mov    $0x80107371,%edi
80105aa8:	be fd 03 00 00       	mov    $0x3fd,%esi
  picenable(IRQ_COM1);
80105aad:	6a 04                	push   $0x4
80105aaf:	e8 6c d9 ff ff       	call   80103420 <picenable>
  ioapicenable(IRQ_COM1, 0);
80105ab4:	5a                   	pop    %edx
80105ab5:	59                   	pop    %ecx
80105ab6:	6a 00                	push   $0x0
80105ab8:	6a 04                	push   $0x4
80105aba:	e8 31 c9 ff ff       	call   801023f0 <ioapicenable>
80105abf:	83 c4 10             	add    $0x10,%esp
  for(p="xv6...\n"; *p; p++)
80105ac2:	c6 45 e7 78          	movb   $0x78,-0x19(%ebp)
80105ac6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105acd:	00 
80105ace:	66 90                	xchg   %ax,%ax
  if(!uart)
80105ad0:	a1 c0 a5 10 80       	mov    0x8010a5c0,%eax
80105ad5:	85 c0                	test   %eax,%eax
80105ad7:	74 32                	je     80105b0b <uartinit+0xdb>
80105ad9:	89 f2                	mov    %esi,%edx
80105adb:	ec                   	in     (%dx),%al
  for(i = 0; i < 128 && !(inb(COM1+5) & 0x20); i++)
80105adc:	a8 20                	test   $0x20,%al
80105ade:	75 21                	jne    80105b01 <uartinit+0xd1>
80105ae0:	bb 80 00 00 00       	mov    $0x80,%ebx
80105ae5:	8d 76 00             	lea    0x0(%esi),%esi
    microdelay(10);
80105ae8:	83 ec 0c             	sub    $0xc,%esp
80105aeb:	6a 0a                	push   $0xa
80105aed:	e8 1e ce ff ff       	call   80102910 <microdelay>
  for(i = 0; i < 128 && !(inb(COM1+5) & 0x20); i++)
80105af2:	83 c4 10             	add    $0x10,%esp
80105af5:	83 eb 01             	sub    $0x1,%ebx
80105af8:	74 07                	je     80105b01 <uartinit+0xd1>
80105afa:	89 f2                	mov    %esi,%edx
80105afc:	ec                   	in     (%dx),%al
80105afd:	a8 20                	test   $0x20,%al
80105aff:	74 e7                	je     80105ae8 <uartinit+0xb8>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80105b01:	ba f8 03 00 00       	mov    $0x3f8,%edx
80105b06:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
80105b0a:	ee                   	out    %al,(%dx)
  for(p="xv6...\n"; *p; p++)
80105b0b:	0f b6 47 01          	movzbl 0x1(%edi),%eax
80105b0f:	83 c7 01             	add    $0x1,%edi
80105b12:	88 45 e7             	mov    %al,-0x19(%ebp)
80105b15:	84 c0                	test   %al,%al
80105b17:	75 b7                	jne    80105ad0 <uartinit+0xa0>
}
80105b19:	8d 65 f4             	lea    -0xc(%ebp),%esp
80105b1c:	5b                   	pop    %ebx
80105b1d:	5e                   	pop    %esi
80105b1e:	5f                   	pop    %edi
80105b1f:	5d                   	pop    %ebp
80105b20:	c3                   	ret
80105b21:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80105b28:	00 
80105b29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80105b30 <uartputc>:
  if(!uart)
80105b30:	a1 c0 a5 10 80       	mov    0x8010a5c0,%eax
80105b35:	85 c0                	test   %eax,%eax
80105b37:	74 4f                	je     80105b88 <uartputc+0x58>
{
80105b39:	55                   	push   %ebp
  asm volatile("in %1,%0" : "=a" (data) : "d" (port));
80105b3a:	ba fd 03 00 00       	mov    $0x3fd,%edx
80105b3f:	89 e5                	mov    %esp,%ebp
80105b41:	56                   	push   %esi
80105b42:	53                   	push   %ebx
80105b43:	ec                   	in     (%dx),%al
  for(i = 0; i < 128 && !(inb(COM1+5) & 0x20); i++)
80105b44:	a8 20                	test   $0x20,%al
80105b46:	75 29                	jne    80105b71 <uartputc+0x41>
80105b48:	bb 80 00 00 00       	mov    $0x80,%ebx
80105b4d:	be fd 03 00 00       	mov    $0x3fd,%esi
80105b52:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    microdelay(10);
80105b58:	83 ec 0c             	sub    $0xc,%esp
80105b5b:	6a 0a                	push   $0xa
80105b5d:	e8 ae cd ff ff       	call   80102910 <microdelay>
  for(i = 0; i < 128 && !(inb(COM1+5) & 0x20); i++)
80105b62:	83 c4 10             	add    $0x10,%esp
80105b65:	83 eb 01             	sub    $0x1,%ebx
80105b68:	74 07                	je     80105b71 <uartputc+0x41>
80105b6a:	89 f2                	mov    %esi,%edx
80105b6c:	ec                   	in     (%dx),%al
80105b6d:	a8 20                	test   $0x20,%al
80105b6f:	74 e7                	je     80105b58 <uartputc+0x28>
  asm volatile("out %0,%1" : : "a" (data), "d" (port));
80105b71:	8b 45 08             	mov    0x8(%ebp),%eax
80105b74:	ba f8 03 00 00       	mov    $0x3f8,%edx
80105b79:	ee                   	out    %al,(%dx)
}
80105b7a:	8d 65 f8             	lea    -0x8(%ebp),%esp
80105b7d:	5b                   	pop    %ebx
80105b7e:	5e                   	pop    %esi
80105b7f:	5d                   	pop    %ebp
80105b80:	c3                   	ret
80105b81:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
80105b88:	c3                   	ret
80105b89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

80105b90 <uartintr>:

void
uartintr(void)
{
80105b90:	55                   	push   %ebp
80105b91:	89 e5                	mov    %esp,%ebp
80105b93:	83 ec 14             	sub    $0x14,%esp
  consoleintr(uartgetc);
80105b96:	68 00 5a 10 80       	push   $0x80105a00
80105b9b:	e8 e0 ac ff ff       	call   80100880 <consoleintr>
}
80105ba0:	83 c4 10             	add    $0x10,%esp
80105ba3:	c9                   	leave
80105ba4:	c3                   	ret

80105ba5 <vector0>:
# generated by vectors.pl - do not edit
# handlers
.globl alltraps
.globl vector0
vector0:
  pushl $0
80105ba5:	6a 00                	push   $0x0
  pushl $0
80105ba7:	6a 00                	push   $0x0
  jmp alltraps
80105ba9:	e9 40 fb ff ff       	jmp    801056ee <alltraps>

80105bae <vector1>:
.globl vector1
vector1:
  pushl $0
80105bae:	6a 00                	push   $0x0
  pushl $1
80105bb0:	6a 01                	push   $0x1
  jmp alltraps
80105bb2:	e9 37 fb ff ff       	jmp    801056ee <alltraps>

80105bb7 <vector2>:
.globl vector2
vector2:
  pushl $0
80105bb7:	6a 00                	push   $0x0
  pushl $2
80105bb9:	6a 02                	push   $0x2
  jmp alltraps
80105bbb:	e9 2e fb ff ff       	jmp    801056ee <alltraps>

80105bc0 <vector3>:
.globl vector3
vector3:
  pushl $0
80105bc0:	6a 00                	push   $0x0
  pushl $3
80105bc2:	6a 03                	push   $0x3
  jmp alltraps
80105bc4:	e9 25 fb ff ff       	jmp    801056ee <alltraps>

80105bc9 <vector4>:
.globl vector4
vector4:
  pushl $0
80105bc9:	6a 00                	push   $0x0
  pushl $4
80105bcb:	6a 04                	push   $0x4
  jmp alltraps
80105bcd:	e9 1c fb ff ff       	jmp    801056ee <alltraps>

80105bd2 <vector5>:
.globl vector5
vector5:
  pushl $0
80105bd2:	6a 00                	push   $0x0
  pushl $5
80105bd4:	6a 05                	push   $0x5
  jmp alltraps
80105bd6:	e9 13 fb ff ff       	jmp    801056ee <alltraps>

80105bdb <vector6>:
.globl vector6
vector6:
  pushl $0
80105bdb:	6a 00                	push   $0x0
  pushl $6
80105bdd:	6a 06                	push   $0x6
  jmp alltraps
80105bdf:	e9 0a fb ff ff       	jmp    801056ee <alltraps>

80105be4 <vector7>:
.globl vector7
vector7:
  pushl $0
80105be4:	6a 00                	push   $0x0
  pushl $7
80105be6:	6a 07                	push   $0x7
  jmp alltraps
80105be8:	e9 01 fb ff ff       	jmp    801056ee <alltraps>

80105bed <vector8>:
.globl vector8
vector8:
  pushl $8
80105bed:	6a 08                	push   $0x8
  jmp alltraps
80105bef:	e9 fa fa ff ff       	jmp    801056ee <alltraps>

80105bf4 <vector9>:
.globl vector9
vector9:
  pushl $0
80105bf4:	6a 00                	push   $0x0
  pushl $9
80105bf6:	6a 09                	push   $0x9
  jmp alltraps
80105bf8:	e9 f1 fa ff ff       	jmp    801056ee <alltraps>

80105bfd <vector10>:
.globl vector10
vector10:
  pushl $10
80105bfd:	6a 0a                	push   $0xa
  jmp alltraps
80105bff:	e9 ea fa ff ff       	jmp    801056ee <alltraps>

80105c04 <vector11>:
.globl vector11
vector11:
  pushl $11
80105c04:	6a 0b                	push   $0xb
  jmp alltraps
80105c06:	e9 e3 fa ff ff       	jmp    801056ee <alltraps>

80105c0b <vector12>:
.globl vector12
vector12:
  pushl $12
80105c0b:	6a 0c                	push   $0xc
  jmp alltraps
80105c0d:	e9 dc fa ff ff       	jmp    801056ee <alltraps>

80105c12 <vector13>:
.globl vector13
vector13:
  pushl $13
80105c12:	6a 0d                	push   $0xd
  jmp alltraps
80105c14:	e9 d5 fa ff ff       	jmp    801056ee <alltraps>

80105c19 <vector14>:
.globl vector14
vector14:
  pushl $14
80105c19:	6a 0e                	push   $0xe
  jmp alltraps
80105c1b:	e9 ce fa ff ff       	jmp    801056ee <alltraps>

80105c20 <vector15>:
.globl vector15
vector15:
  pushl $0
80105c20:	6a 00                	push   $0x0
  pushl $15
80105c22:	6a 0f                	push   $0xf
  jmp alltraps
80105c24:	e9 c5 fa ff ff       	jmp    801056ee <alltraps>

80105c29 <vector16>:
.globl vector16
vector16:
  pushl $0
80105c29:	6a 00                	push   $0x0
  pushl $16
80105c2b:	6a 10                	push   $0x10
  jmp alltraps
80105c2d:	e9 bc fa ff ff       	jmp    801056ee <alltraps>

80105c32 <vector17>:
.globl vector17
vector17:
  pushl $17
80105c32:	6a 11                	push   $0x11
  jmp alltraps
80105c34:	e9 b5 fa ff ff       	jmp    801056ee <alltraps>

80105c39 <vector18>:
.globl vector18
vector18:
  pushl $0
80105c39:	6a 00                	push   $0x0
  pushl $18
80105c3b:	6a 12                	push   $0x12
  jmp alltraps
80105c3d:	e9 ac fa ff ff       	jmp    801056ee <alltraps>

80105c42 <vector19>:
.globl vector19
vector19:
  pushl $0
80105c42:	6a 00                	push   $0x0
  pushl $19
80105c44:	6a 13                	push   $0x13
  jmp alltraps
80105c46:	e9 a3 fa ff ff       	jmp    801056ee <alltraps>

80105c4b <vector20>:
.globl vector20
vector20:
  pushl $0
80105c4b:	6a 00                	push   $0x0
  pushl $20
80105c4d:	6a 14                	push   $0x14
  jmp alltraps
80105c4f:	e9 9a fa ff ff       	jmp    801056ee <alltraps>

80105c54 <vector21>:
.globl vector21
vector21:
  pushl $0
80105c54:	6a 00                	push   $0x0
  pushl $21
80105c56:	6a 15                	push   $0x15
  jmp alltraps
80105c58:	e9 91 fa ff ff       	jmp    801056ee <alltraps>

80105c5d <vector22>:
.globl vector22
vector22:
  pushl $0
80105c5d:	6a 00                	push   $0x0
  pushl $22
80105c5f:	6a 16                	push   $0x16
  jmp alltraps
80105c61:	e9 88 fa ff ff       	jmp    801056ee <alltraps>

80105c66 <vector23>:
.globl vector23
vector23:
  pushl $0
80105c66:	6a 00                	push   $0x0
  pushl $23
80105c68:	6a 17                	push   $0x17
  jmp alltraps
80105c6a:	e9 7f fa ff ff       	jmp    801056ee <alltraps>

80105c6f <vector24>:
.globl vector24
vector24:
  pushl $0
80105c6f:	6a 00                	push   $0x0
  pushl $24
80105c71:	6a 18                	push   $0x18
  jmp alltraps
80105c73:	e9 76 fa ff ff       	jmp    801056ee <alltraps>

80105c78 <vector25>:
.globl vector25
vector25:
  pushl $0
80105c78:	6a 00                	push   $0x0
  pushl $25
80105c7a:	6a 19                	push   $0x19
  jmp alltraps
80105c7c:	e9 6d fa ff ff       	jmp    801056ee <alltraps>

80105c81 <vector26>:
.globl vector26
vector26:
  pushl $0
80105c81:	6a 00                	push   $0x0
  pushl $26
80105c83:	6a 1a                	push   $0x1a
  jmp alltraps
80105c85:	e9 64 fa ff ff       	jmp    801056ee <alltraps>

80105c8a <vector27>:
.globl vector27
vector27:
  pushl $0
80105c8a:	6a 00                	push   $0x0
  pushl $27
80105c8c:	6a 1b                	push   $0x1b
  jmp alltraps
80105c8e:	e9 5b fa ff ff       	jmp    801056ee <alltraps>

80105c93 <vector28>:
.globl vector28
vector28:
  pushl $0
80105c93:	6a 00                	push   $0x0
  pushl $28
80105c95:	6a 1c                	push   $0x1c
  jmp alltraps
80105c97:	e9 52 fa ff ff       	jmp    801056ee <alltraps>

80105c9c <vector29>:
.globl vector29
vector29:
  pushl $0
80105c9c:	6a 00                	push   $0x0
  pushl $29
80105c9e:	6a 1d                	push   $0x1d
  jmp alltraps
80105ca0:	e9 49 fa ff ff       	jmp    801056ee <alltraps>

80105ca5 <vector30>:
.globl vector30
vector30:
  pushl $0
80105ca5:	6a 00                	push   $0x0
  pushl $30
80105ca7:	6a 1e                	push   $0x1e
  jmp alltraps
80105ca9:	e9 40 fa ff ff       	jmp    801056ee <alltraps>

80105cae <vector31>:
.globl vector31
vector31:
  pushl $0
80105cae:	6a 00                	push   $0x0
  pushl $31
80105cb0:	6a 1f                	push   $0x1f
  jmp alltraps
80105cb2:	e9 37 fa ff ff       	jmp    801056ee <alltraps>

80105cb7 <vector32>:
.globl vector32
vector32:
  pushl $0
80105cb7:	6a 00                	push   $0x0
  pushl $32
80105cb9:	6a 20                	push   $0x20
  jmp alltraps
80105cbb:	e9 2e fa ff ff       	jmp    801056ee <alltraps>

80105cc0 <vector33>:
.globl vector33
vector33:
  pushl $0
80105cc0:	6a 00                	push   $0x0
  pushl $33
80105cc2:	6a 21                	push   $0x21
  jmp alltraps
80105cc4:	e9 25 fa ff ff       	jmp    801056ee <alltraps>

80105cc9 <vector34>:
.globl vector34
vector34:
  pushl $0
80105cc9:	6a 00                	push   $0x0
  pushl $34
80105ccb:	6a 22                	push   $0x22
  jmp alltraps
80105ccd:	e9 1c fa ff ff       	jmp    801056ee <alltraps>

80105cd2 <vector35>:
.globl vector35
vector35:
  pushl $0
80105cd2:	6a 00                	push   $0x0
  pushl $35
80105cd4:	6a 23                	push   $0x23
  jmp alltraps
80105cd6:	e9 13 fa ff ff       	jmp    801056ee <alltraps>

80105cdb <vector36>:
.globl vector36
vector36:
  pushl $0
80105cdb:	6a 00                	push   $0x0
  pushl $36
80105cdd:	6a 24                	push   $0x24
  jmp alltraps
80105cdf:	e9 0a fa ff ff       	jmp    801056ee <alltraps>

80105ce4 <vector37>:
.globl vector37
vector37:
  pushl $0
80105ce4:	6a 00                	push   $0x0
  pushl $37
80105ce6:	6a 25                	push   $0x25
  jmp alltraps
80105ce8:	e9 01 fa ff ff       	jmp    801056ee <alltraps>

80105ced <vector38>:
.globl vector38
vector38:
  pushl $0
80105ced:	6a 00                	push   $0x0
  pushl $38
80105cef:	6a 26                	push   $0x26
  jmp alltraps
80105cf1:	e9 f8 f9 ff ff       	jmp    801056ee <alltraps>

80105cf6 <vector39>:
.globl vector39
vector39:
  pushl $0
80105cf6:	6a 00                	push   $0x0
  pushl $39
80105cf8:	6a 27                	push   $0x27
  jmp alltraps
80105cfa:	e9 ef f9 ff ff       	jmp    801056ee <alltraps>

80105cff <vector40>:
.globl vector40
vector40:
  pushl $0
80105cff:	6a 00                	push   $0x0
  pushl $40
80105d01:	6a 28                	push   $0x28
  jmp alltraps
80105d03:	e9 e6 f9 ff ff       	jmp    801056ee <alltraps>

80105d08 <vector41>:
.globl vector41
vector41:
  pushl $0
80105d08:	6a 00                	push   $0x0
  pushl $41
80105d0a:	6a 29                	push   $0x29
  jmp alltraps
80105d0c:	e9 dd f9 ff ff       	jmp    801056ee <alltraps>

80105d11 <vector42>:
.globl vector42
vector42:
  pushl $0
80105d11:	6a 00                	push   $0x0
  pushl $42
80105d13:	6a 2a                	push   $0x2a
  jmp alltraps
80105d15:	e9 d4 f9 ff ff       	jmp    801056ee <alltraps>

80105d1a <vector43>:
.globl vector43
vector43:
  pushl $0
80105d1a:	6a 00                	push   $0x0
  pushl $43
80105d1c:	6a 2b                	push   $0x2b
  jmp alltraps
80105d1e:	e9 cb f9 ff ff       	jmp    801056ee <alltraps>

80105d23 <vector44>:
.globl vector44
vector44:
  pushl $0
80105d23:	6a 00                	push   $0x0
  pushl $44
80105d25:	6a 2c                	push   $0x2c
  jmp alltraps
80105d27:	e9 c2 f9 ff ff       	jmp    801056ee <alltraps>

80105d2c <vector45>:
.globl vector45
vector45:
  pushl $0
80105d2c:	6a 00                	push   $0x0
  pushl $45
80105d2e:	6a 2d                	push   $0x2d
  jmp alltraps
80105d30:	e9 b9 f9 ff ff       	jmp    801056ee <alltraps>

80105d35 <vector46>:
.globl vector46
vector46:
  pushl $0
80105d35:	6a 00                	push   $0x0
  pushl $46
80105d37:	6a 2e                	push   $0x2e
  jmp alltraps
80105d39:	e9 b0 f9 ff ff       	jmp    801056ee <alltraps>

80105d3e <vector47>:
.globl vector47
vector47:
  pushl $0
80105d3e:	6a 00                	push   $0x0
  pushl $47
80105d40:	6a 2f                	push   $0x2f
  jmp alltraps
80105d42:	e9 a7 f9 ff ff       	jmp    801056ee <alltraps>

80105d47 <vector48>:
.globl vector48
vector48:
  pushl $0
80105d47:	6a 00                	push   $0x0
  pushl $48
80105d49:	6a 30                	push   $0x30
  jmp alltraps
80105d4b:	e9 9e f9 ff ff       	jmp    801056ee <alltraps>

80105d50 <vector49>:
.globl vector49
vector49:
  pushl $0
80105d50:	6a 00                	push   $0x0
  pushl $49
80105d52:	6a 31                	push   $0x31
  jmp alltraps
80105d54:	e9 95 f9 ff ff       	jmp    801056ee <alltraps>

80105d59 <vector50>:
.globl vector50
vector50:
  pushl $0
80105d59:	6a 00                	push   $0x0
  pushl $50
80105d5b:	6a 32                	push   $0x32
  jmp alltraps
80105d5d:	e9 8c f9 ff ff       	jmp    801056ee <alltraps>

80105d62 <vector51>:
.globl vector51
vector51:
  pushl $0
80105d62:	6a 00                	push   $0x0
  pushl $51
80105d64:	6a 33                	push   $0x33
  jmp alltraps
80105d66:	e9 83 f9 ff ff       	jmp    801056ee <alltraps>

80105d6b <vector52>:
.globl vector52
vector52:
  pushl $0
80105d6b:	6a 00                	push   $0x0
  pushl $52
80105d6d:	6a 34                	push   $0x34
  jmp alltraps
80105d6f:	e9 7a f9 ff ff       	jmp    801056ee <alltraps>

80105d74 <vector53>:
.globl vector53
vector53:
  pushl $0
80105d74:	6a 00                	push   $0x0
  pushl $53
80105d76:	6a 35                	push   $0x35
  jmp alltraps
80105d78:	e9 71 f9 ff ff       	jmp    801056ee <alltraps>

80105d7d <vector54>:
.globl vector54
vector54:
  pushl $0
80105d7d:	6a 00                	push   $0x0
  pushl $54
80105d7f:	6a 36                	push   $0x36
  jmp alltraps
80105d81:	e9 68 f9 ff ff       	jmp    801056ee <alltraps>

80105d86 <vector55>:
.globl vector55
vector55:
  pushl $0
80105d86:	6a 00                	push   $0x0
  pushl $55
80105d88:	6a 37                	push   $0x37
  jmp alltraps
80105d8a:	e9 5f f9 ff ff       	jmp    801056ee <alltraps>

80105d8f <vector56>:
.globl vector56
vector56:
  pushl $0
80105d8f:	6a 00                	push   $0x0
  pushl $56
80105d91:	6a 38                	push   $0x38
  jmp alltraps
80105d93:	e9 56 f9 ff ff       	jmp    801056ee <alltraps>

80105d98 <vector57>:
.globl vector57
vector57:
  pushl $0
80105d98:	6a 00                	push   $0x0
  pushl $57
80105d9a:	6a 39                	push   $0x39
  jmp alltraps
80105d9c:	e9 4d f9 ff ff       	jmp    801056ee <alltraps>

80105da1 <vector58>:
.globl vector58
vector58:
  pushl $0
80105da1:	6a 00                	push   $0x0
  pushl $58
80105da3:	6a 3a                	push   $0x3a
  jmp alltraps
80105da5:	e9 44 f9 ff ff       	jmp    801056ee <alltraps>

80105daa <vector59>:
.globl vector59
vector59:
  pushl $0
80105daa:	6a 00                	push   $0x0
  pushl $59
80105dac:	6a 3b                	push   $0x3b
  jmp alltraps
80105dae:	e9 3b f9 ff ff       	jmp    801056ee <alltraps>

80105db3 <vector60>:
.globl vector60
vector60:
  pushl $0
80105db3:	6a 00                	push   $0x0
  pushl $60
80105db5:	6a 3c                	push   $0x3c
  jmp alltraps
80105db7:	e9 32 f9 ff ff       	jmp    801056ee <alltraps>

80105dbc <vector61>:
.globl vector61
vector61:
  pushl $0
80105dbc:	6a 00                	push   $0x0
  pushl $61
80105dbe:	6a 3d                	push   $0x3d
  jmp alltraps
80105dc0:	e9 29 f9 ff ff       	jmp    801056ee <alltraps>

80105dc5 <vector62>:
.globl vector62
vector62:
  pushl $0
80105dc5:	6a 00                	push   $0x0
  pushl $62
80105dc7:	6a 3e                	push   $0x3e
  jmp alltraps
80105dc9:	e9 20 f9 ff ff       	jmp    801056ee <alltraps>

80105dce <vector63>:
.globl vector63
vector63:
  pushl $0
80105dce:	6a 00                	push   $0x0
  pushl $63
80105dd0:	6a 3f                	push   $0x3f
  jmp alltraps
80105dd2:	e9 17 f9 ff ff       	jmp    801056ee <alltraps>

80105dd7 <vector64>:
.globl vector64
vector64:
  pushl $0
80105dd7:	6a 00                	push   $0x0
  pushl $64
80105dd9:	6a 40                	push   $0x40
  jmp alltraps
80105ddb:	e9 0e f9 ff ff       	jmp    801056ee <alltraps>

80105de0 <vector65>:
.globl vector65
vector65:
  pushl $0
80105de0:	6a 00                	push   $0x0
  pushl $65
80105de2:	6a 41                	push   $0x41
  jmp alltraps
80105de4:	e9 05 f9 ff ff       	jmp    801056ee <alltraps>

80105de9 <vector66>:
.globl vector66
vector66:
  pushl $0
80105de9:	6a 00                	push   $0x0
  pushl $66
80105deb:	6a 42                	push   $0x42
  jmp alltraps
80105ded:	e9 fc f8 ff ff       	jmp    801056ee <alltraps>

80105df2 <vector67>:
.globl vector67
vector67:
  pushl $0
80105df2:	6a 00                	push   $0x0
  pushl $67
80105df4:	6a 43                	push   $0x43
  jmp alltraps
80105df6:	e9 f3 f8 ff ff       	jmp    801056ee <alltraps>

80105dfb <vector68>:
.globl vector68
vector68:
  pushl $0
80105dfb:	6a 00                	push   $0x0
  pushl $68
80105dfd:	6a 44                	push   $0x44
  jmp alltraps
80105dff:	e9 ea f8 ff ff       	jmp    801056ee <alltraps>

80105e04 <vector69>:
.globl vector69
vector69:
  pushl $0
80105e04:	6a 00                	push   $0x0
  pushl $69
80105e06:	6a 45                	push   $0x45
  jmp alltraps
80105e08:	e9 e1 f8 ff ff       	jmp    801056ee <alltraps>

80105e0d <vector70>:
.globl vector70
vector70:
  pushl $0
80105e0d:	6a 00                	push   $0x0
  pushl $70
80105e0f:	6a 46                	push   $0x46
  jmp alltraps
80105e11:	e9 d8 f8 ff ff       	jmp    801056ee <alltraps>

80105e16 <vector71>:
.globl vector71
vector71:
  pushl $0
80105e16:	6a 00                	push   $0x0
  pushl $71
80105e18:	6a 47                	push   $0x47
  jmp alltraps
80105e1a:	e9 cf f8 ff ff       	jmp    801056ee <alltraps>

80105e1f <vector72>:
.globl vector72
vector72:
  pushl $0
80105e1f:	6a 00                	push   $0x0
  pushl $72
80105e21:	6a 48                	push   $0x48
  jmp alltraps
80105e23:	e9 c6 f8 ff ff       	jmp    801056ee <alltraps>

80105e28 <vector73>:
.globl vector73
vector73:
  pushl $0
80105e28:	6a 00                	push   $0x0
  pushl $73
80105e2a:	6a 49                	push   $0x49
  jmp alltraps
80105e2c:	e9 bd f8 ff ff       	jmp    801056ee <alltraps>

80105e31 <vector74>:
.globl vector74
vector74:
  pushl $0
80105e31:	6a 00                	push   $0x0
  pushl $74
80105e33:	6a 4a                	push   $0x4a
  jmp alltraps
80105e35:	e9 b4 f8 ff ff       	jmp    801056ee <alltraps>

80105e3a <vector75>:
.globl vector75
vector75:
  pushl $0
80105e3a:	6a 00                	push   $0x0
  pushl $75
80105e3c:	6a 4b                	push   $0x4b
  jmp alltraps
80105e3e:	e9 ab f8 ff ff       	jmp    801056ee <alltraps>

80105e43 <vector76>:
.globl vector76
vector76:
  pushl $0
80105e43:	6a 00                	push   $0x0
  pushl $76
80105e45:	6a 4c                	push   $0x4c
  jmp alltraps
80105e47:	e9 a2 f8 ff ff       	jmp    801056ee <alltraps>

80105e4c <vector77>:
.globl vector77
vector77:
  pushl $0
80105e4c:	6a 00                	push   $0x0
  pushl $77
80105e4e:	6a 4d                	push   $0x4d
  jmp alltraps
80105e50:	e9 99 f8 ff ff       	jmp    801056ee <alltraps>

80105e55 <vector78>:
.globl vector78
vector78:
  pushl $0
80105e55:	6a 00                	push   $0x0
  pushl $78
80105e57:	6a 4e                	push   $0x4e
  jmp alltraps
80105e59:	e9 90 f8 ff ff       	jmp    801056ee <alltraps>

80105e5e <vector79>:
.globl vector79
vector79:
  pushl $0
80105e5e:	6a 00                	push   $0x0
  pushl $79
80105e60:	6a 4f                	push   $0x4f
  jmp alltraps
80105e62:	e9 87 f8 ff ff       	jmp    801056ee <alltraps>

80105e67 <vector80>:
.globl vector80
vector80:
  pushl $0
80105e67:	6a 00                	push   $0x0
  pushl $80
80105e69:	6a 50                	push   $0x50
  jmp alltraps
80105e6b:	e9 7e f8 ff ff       	jmp    801056ee <alltraps>

80105e70 <vector81>:
.globl vector81
vector81:
  pushl $0
80105e70:	6a 00                	push   $0x0
  pushl $81
80105e72:	6a 51                	push   $0x51
  jmp alltraps
80105e74:	e9 75 f8 ff ff       	jmp    801056ee <alltraps>

80105e79 <vector82>:
.globl vector82
vector82:
  pushl $0
80105e79:	6a 00                	push   $0x0
  pushl $82
80105e7b:	6a 52                	push   $0x52
  jmp alltraps
80105e7d:	e9 6c f8 ff ff       	jmp    801056ee <alltraps>

80105e82 <vector83>:
.globl vector83
vector83:
  pushl $0
80105e82:	6a 00                	push   $0x0
  pushl $83
80105e84:	6a 53                	push   $0x53
  jmp alltraps
80105e86:	e9 63 f8 ff ff       	jmp    801056ee <alltraps>

80105e8b <vector84>:
.globl vector84
vector84:
  pushl $0
80105e8b:	6a 00                	push   $0x0
  pushl $84
80105e8d:	6a 54                	push   $0x54
  jmp alltraps
80105e8f:	e9 5a f8 ff ff       	jmp    801056ee <alltraps>

80105e94 <vector85>:
.globl vector85
vector85:
  pushl $0
80105e94:	6a 00                	push   $0x0
  pushl $85
80105e96:	6a 55                	push   $0x55
  jmp alltraps
80105e98:	e9 51 f8 ff ff       	jmp    801056ee <alltraps>

80105e9d <vector86>:
.globl vector86
vector86:
  pushl $0
80105e9d:	6a 00                	push   $0x0
  pushl $86
80105e9f:	6a 56                	push   $0x56
  jmp alltraps
80105ea1:	e9 48 f8 ff ff       	jmp    801056ee <alltraps>

80105ea6 <vector87>:
.globl vector87
vector87:
  pushl $0
80105ea6:	6a 00                	push   $0x0
  pushl $87
80105ea8:	6a 57                	push   $0x57
  jmp alltraps
80105eaa:	e9 3f f8 ff ff       	jmp    801056ee <alltraps>

80105eaf <vector88>:
.globl vector88
vector88:
  pushl $0
80105eaf:	6a 00                	push   $0x0
  pushl $88
80105eb1:	6a 58                	push   $0x58
  jmp alltraps
80105eb3:	e9 36 f8 ff ff       	jmp    801056ee <alltraps>

80105eb8 <vector89>:
.globl vector89
vector89:
  pushl $0
80105eb8:	6a 00                	push   $0x0
  pushl $89
80105eba:	6a 59                	push   $0x59
  jmp alltraps
80105ebc:	e9 2d f8 ff ff       	jmp    801056ee <alltraps>

80105ec1 <vector90>:
.globl vector90
vector90:
  pushl $0
80105ec1:	6a 00                	push   $0x0
  pushl $90
80105ec3:	6a 5a                	push   $0x5a
  jmp alltraps
80105ec5:	e9 24 f8 ff ff       	jmp    801056ee <alltraps>

80105eca <vector91>:
.globl vector91
vector91:
  pushl $0
80105eca:	6a 00                	push   $0x0
  pushl $91
80105ecc:	6a 5b                	push   $0x5b
  jmp alltraps
80105ece:	e9 1b f8 ff ff       	jmp    801056ee <alltraps>

80105ed3 <vector92>:
.globl vector92
vector92:
  pushl $0
80105ed3:	6a 00                	push   $0x0
  pushl $92
80105ed5:	6a 5c                	push   $0x5c
  jmp alltraps
80105ed7:	e9 12 f8 ff ff       	jmp    801056ee <alltraps>

80105edc <vector93>:
.globl vector93
vector93:
  pushl $0
80105edc:	6a 00                	push   $0x0
  pushl $93
80105ede:	6a 5d                	push   $0x5d
  jmp alltraps
80105ee0:	e9 09 f8 ff ff       	jmp    801056ee <alltraps>

80105ee5 <vector94>:
.globl vector94
vector94:
  pushl $0
80105ee5:	6a 00                	push   $0x0
  pushl $94
80105ee7:	6a 5e                	push   $0x5e
  jmp alltraps
80105ee9:	e9 00 f8 ff ff       	jmp    801056ee <alltraps>

80105eee <vector95>:
.globl vector95
vector95:
  pushl $0
80105eee:	6a 00                	push   $0x0
  pushl $95
80105ef0:	6a 5f                	push   $0x5f
  jmp alltraps
80105ef2:	e9 f7 f7 ff ff       	jmp    801056ee <alltraps>

80105ef7 <vector96>:
.globl vector96
vector96:
  pushl $0
80105ef7:	6a 00                	push   $0x0
  pushl $96
80105ef9:	6a 60                	push   $0x60
  jmp alltraps
80105efb:	e9 ee f7 ff ff       	jmp    801056ee <alltraps>

80105f00 <vector97>:
.globl vector97
vector97:
  pushl $0
80105f00:	6a 00                	push   $0x0
  pushl $97
80105f02:	6a 61                	push   $0x61
  jmp alltraps
80105f04:	e9 e5 f7 ff ff       	jmp    801056ee <alltraps>

80105f09 <vector98>:
.globl vector98
vector98:
  pushl $0
80105f09:	6a 00                	push   $0x0
  pushl $98
80105f0b:	6a 62                	push   $0x62
  jmp alltraps
80105f0d:	e9 dc f7 ff ff       	jmp    801056ee <alltraps>

80105f12 <vector99>:
.globl vector99
vector99:
  pushl $0
80105f12:	6a 00                	push   $0x0
  pushl $99
80105f14:	6a 63                	push   $0x63
  jmp alltraps
80105f16:	e9 d3 f7 ff ff       	jmp    801056ee <alltraps>

80105f1b <vector100>:
.globl vector100
vector100:
  pushl $0
80105f1b:	6a 00                	push   $0x0
  pushl $100
80105f1d:	6a 64                	push   $0x64
  jmp alltraps
80105f1f:	e9 ca f7 ff ff       	jmp    801056ee <alltraps>

80105f24 <vector101>:
.globl vector101
vector101:
  pushl $0
80105f24:	6a 00                	push   $0x0
  pushl $101
80105f26:	6a 65                	push   $0x65
  jmp alltraps
80105f28:	e9 c1 f7 ff ff       	jmp    801056ee <alltraps>

80105f2d <vector102>:
.globl vector102
vector102:
  pushl $0
80105f2d:	6a 00                	push   $0x0
  pushl $102
80105f2f:	6a 66                	push   $0x66
  jmp alltraps
80105f31:	e9 b8 f7 ff ff       	jmp    801056ee <alltraps>

80105f36 <vector103>:
.globl vector103
vector103:
  pushl $0
80105f36:	6a 00                	push   $0x0
  pushl $103
80105f38:	6a 67                	push   $0x67
  jmp alltraps
80105f3a:	e9 af f7 ff ff       	jmp    801056ee <alltraps>

80105f3f <vector104>:
.globl vector104
vector104:
  pushl $0
80105f3f:	6a 00                	push   $0x0
  pushl $104
80105f41:	6a 68                	push   $0x68
  jmp alltraps
80105f43:	e9 a6 f7 ff ff       	jmp    801056ee <alltraps>

80105f48 <vector105>:
.globl vector105
vector105:
  pushl $0
80105f48:	6a 00                	push   $0x0
  pushl $105
80105f4a:	6a 69                	push   $0x69
  jmp alltraps
80105f4c:	e9 9d f7 ff ff       	jmp    801056ee <alltraps>

80105f51 <vector106>:
.globl vector106
vector106:
  pushl $0
80105f51:	6a 00                	push   $0x0
  pushl $106
80105f53:	6a 6a                	push   $0x6a
  jmp alltraps
80105f55:	e9 94 f7 ff ff       	jmp    801056ee <alltraps>

80105f5a <vector107>:
.globl vector107
vector107:
  pushl $0
80105f5a:	6a 00                	push   $0x0
  pushl $107
80105f5c:	6a 6b                	push   $0x6b
  jmp alltraps
80105f5e:	e9 8b f7 ff ff       	jmp    801056ee <alltraps>

80105f63 <vector108>:
.globl vector108
vector108:
  pushl $0
80105f63:	6a 00                	push   $0x0
  pushl $108
80105f65:	6a 6c                	push   $0x6c
  jmp alltraps
80105f67:	e9 82 f7 ff ff       	jmp    801056ee <alltraps>

80105f6c <vector109>:
.globl vector109
vector109:
  pushl $0
80105f6c:	6a 00                	push   $0x0
  pushl $109
80105f6e:	6a 6d                	push   $0x6d
  jmp alltraps
80105f70:	e9 79 f7 ff ff       	jmp    801056ee <alltraps>

80105f75 <vector110>:
.globl vector110
vector110:
  pushl $0
80105f75:	6a 00                	push   $0x0
  pushl $110
80105f77:	6a 6e                	push   $0x6e
  jmp alltraps
80105f79:	e9 70 f7 ff ff       	jmp    801056ee <alltraps>

80105f7e <vector111>:
.globl vector111
vector111:
  pushl $0
80105f7e:	6a 00                	push   $0x0
  pushl $111
80105f80:	6a 6f                	push   $0x6f
  jmp alltraps
80105f82:	e9 67 f7 ff ff       	jmp    801056ee <alltraps>

80105f87 <vector112>:
.globl vector112
vector112:
  pushl $0
80105f87:	6a 00                	push   $0x0
  pushl $112
80105f89:	6a 70                	push   $0x70
  jmp alltraps
80105f8b:	e9 5e f7 ff ff       	jmp    801056ee <alltraps>

80105f90 <vector113>:
.globl vector113
vector113:
  pushl $0
80105f90:	6a 00                	push   $0x0
  pushl $113
80105f92:	6a 71                	push   $0x71
  jmp alltraps
80105f94:	e9 55 f7 ff ff       	jmp    801056ee <alltraps>

80105f99 <vector114>:
.globl vector114
vector114:
  pushl $0
80105f99:	6a 00                	push   $0x0
  pushl $114
80105f9b:	6a 72                	push   $0x72
  jmp alltraps
80105f9d:	e9 4c f7 ff ff       	jmp    801056ee <alltraps>

80105fa2 <vector115>:
.globl vector115
vector115:
  pushl $0
80105fa2:	6a 00                	push   $0x0
  pushl $115
80105fa4:	6a 73                	push   $0x73
  jmp alltraps
80105fa6:	e9 43 f7 ff ff       	jmp    801056ee <alltraps>

80105fab <vector116>:
.globl vector116
vector116:
  pushl $0
80105fab:	6a 00                	push   $0x0
  pushl $116
80105fad:	6a 74                	push   $0x74
  jmp alltraps
80105faf:	e9 3a f7 ff ff       	jmp    801056ee <alltraps>

80105fb4 <vector117>:
.globl vector117
vector117:
  pushl $0
80105fb4:	6a 00                	push   $0x0
  pushl $117
80105fb6:	6a 75                	push   $0x75
  jmp alltraps
80105fb8:	e9 31 f7 ff ff       	jmp    801056ee <alltraps>

80105fbd <vector118>:
.globl vector118
vector118:
  pushl $0
80105fbd:	6a 00                	push   $0x0
  pushl $118
80105fbf:	6a 76                	push   $0x76
  jmp alltraps
80105fc1:	e9 28 f7 ff ff       	jmp    801056ee <alltraps>

80105fc6 <vector119>:
.globl vector119
vector119:
  pushl $0
80105fc6:	6a 00                	push   $0x0
  pushl $119
80105fc8:	6a 77                	push   $0x77
  jmp alltraps
80105fca:	e9 1f f7 ff ff       	jmp    801056ee <alltraps>

80105fcf <vector120>:
.globl vector120
vector120:
  pushl $0
80105fcf:	6a 00                	push   $0x0
  pushl $120
80105fd1:	6a 78                	push   $0x78
  jmp alltraps
80105fd3:	e9 16 f7 ff ff       	jmp    801056ee <alltraps>

80105fd8 <vector121>:
.globl vector121
vector121:
  pushl $0
80105fd8:	6a 00                	push   $0x0
  pushl $121
80105fda:	6a 79                	push   $0x79
  jmp alltraps
80105fdc:	e9 0d f7 ff ff       	jmp    801056ee <alltraps>

80105fe1 <vector122>:
.globl vector122
vector122:
  pushl $0
80105fe1:	6a 00                	push   $0x0
  pushl $122
80105fe3:	6a 7a                	push   $0x7a
  jmp alltraps
80105fe5:	e9 04 f7 ff ff       	jmp    801056ee <alltraps>

80105fea <vector123>:
.globl vector123
vector123:
  pushl $0
80105fea:	6a 00                	push   $0x0
  pushl $123
80105fec:	6a 7b                	push   $0x7b
  jmp alltraps
80105fee:	e9 fb f6 ff ff       	jmp    801056ee <alltraps>

80105ff3 <vector124>:
.globl vector124
vector124:
  pushl $0
80105ff3:	6a 00                	push   $0x0
  pushl $124
80105ff5:	6a 7c                	push   $0x7c
  jmp alltraps
80105ff7:	e9 f2 f6 ff ff       	jmp    801056ee <alltraps>

80105ffc <vector125>:
.globl vector125
vector125:
  pushl $0
80105ffc:	6a 00                	push   $0x0
  pushl $125
80105ffe:	6a 7d                	push   $0x7d
  jmp alltraps
80106000:	e9 e9 f6 ff ff       	jmp    801056ee <alltraps>

80106005 <vector126>:
.globl vector126
vector126:
  pushl $0
80106005:	6a 00                	push   $0x0
  pushl $126
80106007:	6a 7e                	push   $0x7e
  jmp alltraps
80106009:	e9 e0 f6 ff ff       	jmp    801056ee <alltraps>

8010600e <vector127>:
.globl vector127
vector127:
  pushl $0
8010600e:	6a 00                	push   $0x0
  pushl $127
80106010:	6a 7f                	push   $0x7f
  jmp alltraps
80106012:	e9 d7 f6 ff ff       	jmp    801056ee <alltraps>

80106017 <vector128>:
.globl vector128
vector128:
  pushl $0
80106017:	6a 00                	push   $0x0
  pushl $128
80106019:	68 80 00 00 00       	push   $0x80
  jmp alltraps
8010601e:	e9 cb f6 ff ff       	jmp    801056ee <alltraps>

80106023 <vector129>:
.globl vector129
vector129:
  pushl $0
80106023:	6a 00                	push   $0x0
  pushl $129
80106025:	68 81 00 00 00       	push   $0x81
  jmp alltraps
8010602a:	e9 bf f6 ff ff       	jmp    801056ee <alltraps>

8010602f <vector130>:
.globl vector130
vector130:
  pushl $0
8010602f:	6a 00                	push   $0x0
  pushl $130
80106031:	68 82 00 00 00       	push   $0x82
  jmp alltraps
80106036:	e9 b3 f6 ff ff       	jmp    801056ee <alltraps>

8010603b <vector131>:
.globl vector131
vector131:
  pushl $0
8010603b:	6a 00                	push   $0x0
  pushl $131
8010603d:	68 83 00 00 00       	push   $0x83
  jmp alltraps
80106042:	e9 a7 f6 ff ff       	jmp    801056ee <alltraps>

80106047 <vector132>:
.globl vector132
vector132:
  pushl $0
80106047:	6a 00                	push   $0x0
  pushl $132
80106049:	68 84 00 00 00       	push   $0x84
  jmp alltraps
8010604e:	e9 9b f6 ff ff       	jmp    801056ee <alltraps>

80106053 <vector133>:
.globl vector133
vector133:
  pushl $0
80106053:	6a 00                	push   $0x0
  pushl $133
80106055:	68 85 00 00 00       	push   $0x85
  jmp alltraps
8010605a:	e9 8f f6 ff ff       	jmp    801056ee <alltraps>

8010605f <vector134>:
.globl vector134
vector134:
  pushl $0
8010605f:	6a 00                	push   $0x0
  pushl $134
80106061:	68 86 00 00 00       	push   $0x86
  jmp alltraps
80106066:	e9 83 f6 ff ff       	jmp    801056ee <alltraps>

8010606b <vector135>:
.globl vector135
vector135:
  pushl $0
8010606b:	6a 00                	push   $0x0
  pushl $135
8010606d:	68 87 00 00 00       	push   $0x87
  jmp alltraps
80106072:	e9 77 f6 ff ff       	jmp    801056ee <alltraps>

80106077 <vector136>:
.globl vector136
vector136:
  pushl $0
80106077:	6a 00                	push   $0x0
  pushl $136
80106079:	68 88 00 00 00       	push   $0x88
  jmp alltraps
8010607e:	e9 6b f6 ff ff       	jmp    801056ee <alltraps>

80106083 <vector137>:
.globl vector137
vector137:
  pushl $0
80106083:	6a 00                	push   $0x0
  pushl $137
80106085:	68 89 00 00 00       	push   $0x89
  jmp alltraps
8010608a:	e9 5f f6 ff ff       	jmp    801056ee <alltraps>

8010608f <vector138>:
.globl vector138
vector138:
  pushl $0
8010608f:	6a 00                	push   $0x0
  pushl $138
80106091:	68 8a 00 00 00       	push   $0x8a
  jmp alltraps
80106096:	e9 53 f6 ff ff       	jmp    801056ee <alltraps>

8010609b <vector139>:
.globl vector139
vector139:
  pushl $0
8010609b:	6a 00                	push   $0x0
  pushl $139
8010609d:	68 8b 00 00 00       	push   $0x8b
  jmp alltraps
801060a2:	e9 47 f6 ff ff       	jmp    801056ee <alltraps>

801060a7 <vector140>:
.globl vector140
vector140:
  pushl $0
801060a7:	6a 00                	push   $0x0
  pushl $140
801060a9:	68 8c 00 00 00       	push   $0x8c
  jmp alltraps
801060ae:	e9 3b f6 ff ff       	jmp    801056ee <alltraps>

801060b3 <vector141>:
.globl vector141
vector141:
  pushl $0
801060b3:	6a 00                	push   $0x0
  pushl $141
801060b5:	68 8d 00 00 00       	push   $0x8d
  jmp alltraps
801060ba:	e9 2f f6 ff ff       	jmp    801056ee <alltraps>

801060bf <vector142>:
.globl vector142
vector142:
  pushl $0
801060bf:	6a 00                	push   $0x0
  pushl $142
801060c1:	68 8e 00 00 00       	push   $0x8e
  jmp alltraps
801060c6:	e9 23 f6 ff ff       	jmp    801056ee <alltraps>

801060cb <vector143>:
.globl vector143
vector143:
  pushl $0
801060cb:	6a 00                	push   $0x0
  pushl $143
801060cd:	68 8f 00 00 00       	push   $0x8f
  jmp alltraps
801060d2:	e9 17 f6 ff ff       	jmp    801056ee <alltraps>

801060d7 <vector144>:
.globl vector144
vector144:
  pushl $0
801060d7:	6a 00                	push   $0x0
  pushl $144
801060d9:	68 90 00 00 00       	push   $0x90
  jmp alltraps
801060de:	e9 0b f6 ff ff       	jmp    801056ee <alltraps>

801060e3 <vector145>:
.globl vector145
vector145:
  pushl $0
801060e3:	6a 00                	push   $0x0
  pushl $145
801060e5:	68 91 00 00 00       	push   $0x91
  jmp alltraps
801060ea:	e9 ff f5 ff ff       	jmp    801056ee <alltraps>

801060ef <vector146>:
.globl vector146
vector146:
  pushl $0
801060ef:	6a 00                	push   $0x0
  pushl $146
801060f1:	68 92 00 00 00       	push   $0x92
  jmp alltraps
801060f6:	e9 f3 f5 ff ff       	jmp    801056ee <alltraps>

801060fb <vector147>:
.globl vector147
vector147:
  pushl $0
801060fb:	6a 00                	push   $0x0
  pushl $147
801060fd:	68 93 00 00 00       	push   $0x93
  jmp alltraps
80106102:	e9 e7 f5 ff ff       	jmp    801056ee <alltraps>

80106107 <vector148>:
.globl vector148
vector148:
  pushl $0
80106107:	6a 00                	push   $0x0
  pushl $148
80106109:	68 94 00 00 00       	push   $0x94
  jmp alltraps
8010610e:	e9 db f5 ff ff       	jmp    801056ee <alltraps>

80106113 <vector149>:
.globl vector149
vector149:
  pushl $0
80106113:	6a 00                	push   $0x0
  pushl $149
80106115:	68 95 00 00 00       	push   $0x95
  jmp alltraps
8010611a:	e9 cf f5 ff ff       	jmp    801056ee <alltraps>

8010611f <vector150>:
.globl vector150
vector150:
  pushl $0
8010611f:	6a 00                	push   $0x0
  pushl $150
80106121:	68 96 00 00 00       	push   $0x96
  jmp alltraps
80106126:	e9 c3 f5 ff ff       	jmp    801056ee <alltraps>

8010612b <vector151>:
.globl vector151
vector151:
  pushl $0
8010612b:	6a 00                	push   $0x0
  pushl $151
8010612d:	68 97 00 00 00       	push   $0x97
  jmp alltraps
80106132:	e9 b7 f5 ff ff       	jmp    801056ee <alltraps>

80106137 <vector152>:
.globl vector152
vector152:
  pushl $0
80106137:	6a 00                	push   $0x0
  pushl $152
80106139:	68 98 00 00 00       	push   $0x98
  jmp alltraps
8010613e:	e9 ab f5 ff ff       	jmp    801056ee <alltraps>

80106143 <vector153>:
.globl vector153
vector153:
  pushl $0
80106143:	6a 00                	push   $0x0
  pushl $153
80106145:	68 99 00 00 00       	push   $0x99
  jmp alltraps
8010614a:	e9 9f f5 ff ff       	jmp    801056ee <alltraps>

8010614f <vector154>:
.globl vector154
vector154:
  pushl $0
8010614f:	6a 00                	push   $0x0
  pushl $154
80106151:	68 9a 00 00 00       	push   $0x9a
  jmp alltraps
80106156:	e9 93 f5 ff ff       	jmp    801056ee <alltraps>

8010615b <vector155>:
.globl vector155
vector155:
  pushl $0
8010615b:	6a 00                	push   $0x0
  pushl $155
8010615d:	68 9b 00 00 00       	push   $0x9b
  jmp alltraps
80106162:	e9 87 f5 ff ff       	jmp    801056ee <alltraps>

80106167 <vector156>:
.globl vector156
vector156:
  pushl $0
80106167:	6a 00                	push   $0x0
  pushl $156
80106169:	68 9c 00 00 00       	push   $0x9c
  jmp alltraps
8010616e:	e9 7b f5 ff ff       	jmp    801056ee <alltraps>

80106173 <vector157>:
.globl vector157
vector157:
  pushl $0
80106173:	6a 00                	push   $0x0
  pushl $157
80106175:	68 9d 00 00 00       	push   $0x9d
  jmp alltraps
8010617a:	e9 6f f5 ff ff       	jmp    801056ee <alltraps>

8010617f <vector158>:
.globl vector158
vector158:
  pushl $0
8010617f:	6a 00                	push   $0x0
  pushl $158
80106181:	68 9e 00 00 00       	push   $0x9e
  jmp alltraps
80106186:	e9 63 f5 ff ff       	jmp    801056ee <alltraps>

8010618b <vector159>:
.globl vector159
vector159:
  pushl $0
8010618b:	6a 00                	push   $0x0
  pushl $159
8010618d:	68 9f 00 00 00       	push   $0x9f
  jmp alltraps
80106192:	e9 57 f5 ff ff       	jmp    801056ee <alltraps>

80106197 <vector160>:
.globl vector160
vector160:
  pushl $0
80106197:	6a 00                	push   $0x0
  pushl $160
80106199:	68 a0 00 00 00       	push   $0xa0
  jmp alltraps
8010619e:	e9 4b f5 ff ff       	jmp    801056ee <alltraps>

801061a3 <vector161>:
.globl vector161
vector161:
  pushl $0
801061a3:	6a 00                	push   $0x0
  pushl $161
801061a5:	68 a1 00 00 00       	push   $0xa1
  jmp alltraps
801061aa:	e9 3f f5 ff ff       	jmp    801056ee <alltraps>

801061af <vector162>:
.globl vector162
vector162:
  pushl $0
801061af:	6a 00                	push   $0x0
  pushl $162
801061b1:	68 a2 00 00 00       	push   $0xa2
  jmp alltraps
801061b6:	e9 33 f5 ff ff       	jmp    801056ee <alltraps>

801061bb <vector163>:
.globl vector163
vector163:
  pushl $0
801061bb:	6a 00                	push   $0x0
  pushl $163
801061bd:	68 a3 00 00 00       	push   $0xa3
  jmp alltraps
801061c2:	e9 27 f5 ff ff       	jmp    801056ee <alltraps>

801061c7 <vector164>:
.globl vector164
vector164:
  pushl $0
801061c7:	6a 00                	push   $0x0
  pushl $164
801061c9:	68 a4 00 00 00       	push   $0xa4
  jmp alltraps
801061ce:	e9 1b f5 ff ff       	jmp    801056ee <alltraps>

801061d3 <vector165>:
.globl vector165
vector165:
  pushl $0
801061d3:	6a 00                	push   $0x0
  pushl $165
801061d5:	68 a5 00 00 00       	push   $0xa5
  jmp alltraps
801061da:	e9 0f f5 ff ff       	jmp    801056ee <alltraps>

801061df <vector166>:
.globl vector166
vector166:
  pushl $0
801061df:	6a 00                	push   $0x0
  pushl $166
801061e1:	68 a6 00 00 00       	push   $0xa6
  jmp alltraps
801061e6:	e9 03 f5 ff ff       	jmp    801056ee <alltraps>

801061eb <vector167>:
.globl vector167
vector167:
  pushl $0
801061eb:	6a 00                	push   $0x0
  pushl $167
801061ed:	68 a7 00 00 00       	push   $0xa7
  jmp alltraps
801061f2:	e9 f7 f4 ff ff       	jmp    801056ee <alltraps>

801061f7 <vector168>:
.globl vector168
vector168:
  pushl $0
801061f7:	6a 00                	push   $0x0
  pushl $168
801061f9:	68 a8 00 00 00       	push   $0xa8
  jmp alltraps
801061fe:	e9 eb f4 ff ff       	jmp    801056ee <alltraps>

80106203 <vector169>:
.globl vector169
vector169:
  pushl $0
80106203:	6a 00                	push   $0x0
  pushl $169
80106205:	68 a9 00 00 00       	push   $0xa9
  jmp alltraps
8010620a:	e9 df f4 ff ff       	jmp    801056ee <alltraps>

8010620f <vector170>:
.globl vector170
vector170:
  pushl $0
8010620f:	6a 00                	push   $0x0
  pushl $170
80106211:	68 aa 00 00 00       	push   $0xaa
  jmp alltraps
80106216:	e9 d3 f4 ff ff       	jmp    801056ee <alltraps>

8010621b <vector171>:
.globl vector171
vector171:
  pushl $0
8010621b:	6a 00                	push   $0x0
  pushl $171
8010621d:	68 ab 00 00 00       	push   $0xab
  jmp alltraps
80106222:	e9 c7 f4 ff ff       	jmp    801056ee <alltraps>

80106227 <vector172>:
.globl vector172
vector172:
  pushl $0
80106227:	6a 00                	push   $0x0
  pushl $172
80106229:	68 ac 00 00 00       	push   $0xac
  jmp alltraps
8010622e:	e9 bb f4 ff ff       	jmp    801056ee <alltraps>

80106233 <vector173>:
.globl vector173
vector173:
  pushl $0
80106233:	6a 00                	push   $0x0
  pushl $173
80106235:	68 ad 00 00 00       	push   $0xad
  jmp alltraps
8010623a:	e9 af f4 ff ff       	jmp    801056ee <alltraps>

8010623f <vector174>:
.globl vector174
vector174:
  pushl $0
8010623f:	6a 00                	push   $0x0
  pushl $174
80106241:	68 ae 00 00 00       	push   $0xae
  jmp alltraps
80106246:	e9 a3 f4 ff ff       	jmp    801056ee <alltraps>

8010624b <vector175>:
.globl vector175
vector175:
  pushl $0
8010624b:	6a 00                	push   $0x0
  pushl $175
8010624d:	68 af 00 00 00       	push   $0xaf
  jmp alltraps
80106252:	e9 97 f4 ff ff       	jmp    801056ee <alltraps>

80106257 <vector176>:
.globl vector176
vector176:
  pushl $0
80106257:	6a 00                	push   $0x0
  pushl $176
80106259:	68 b0 00 00 00       	push   $0xb0
  jmp alltraps
8010625e:	e9 8b f4 ff ff       	jmp    801056ee <alltraps>

80106263 <vector177>:
.globl vector177
vector177:
  pushl $0
80106263:	6a 00                	push   $0x0
  pushl $177
80106265:	68 b1 00 00 00       	push   $0xb1
  jmp alltraps
8010626a:	e9 7f f4 ff ff       	jmp    801056ee <alltraps>

8010626f <vector178>:
.globl vector178
vector178:
  pushl $0
8010626f:	6a 00                	push   $0x0
  pushl $178
80106271:	68 b2 00 00 00       	push   $0xb2
  jmp alltraps
80106276:	e9 73 f4 ff ff       	jmp    801056ee <alltraps>

8010627b <vector179>:
.globl vector179
vector179:
  pushl $0
8010627b:	6a 00                	push   $0x0
  pushl $179
8010627d:	68 b3 00 00 00       	push   $0xb3
  jmp alltraps
80106282:	e9 67 f4 ff ff       	jmp    801056ee <alltraps>

80106287 <vector180>:
.globl vector180
vector180:
  pushl $0
80106287:	6a 00                	push   $0x0
  pushl $180
80106289:	68 b4 00 00 00       	push   $0xb4
  jmp alltraps
8010628e:	e9 5b f4 ff ff       	jmp    801056ee <alltraps>

80106293 <vector181>:
.globl vector181
vector181:
  pushl $0
80106293:	6a 00                	push   $0x0
  pushl $181
80106295:	68 b5 00 00 00       	push   $0xb5
  jmp alltraps
8010629a:	e9 4f f4 ff ff       	jmp    801056ee <alltraps>

8010629f <vector182>:
.globl vector182
vector182:
  pushl $0
8010629f:	6a 00                	push   $0x0
  pushl $182
801062a1:	68 b6 00 00 00       	push   $0xb6
  jmp alltraps
801062a6:	e9 43 f4 ff ff       	jmp    801056ee <alltraps>

801062ab <vector183>:
.globl vector183
vector183:
  pushl $0
801062ab:	6a 00                	push   $0x0
  pushl $183
801062ad:	68 b7 00 00 00       	push   $0xb7
  jmp alltraps
801062b2:	e9 37 f4 ff ff       	jmp    801056ee <alltraps>

801062b7 <vector184>:
.globl vector184
vector184:
  pushl $0
801062b7:	6a 00                	push   $0x0
  pushl $184
801062b9:	68 b8 00 00 00       	push   $0xb8
  jmp alltraps
801062be:	e9 2b f4 ff ff       	jmp    801056ee <alltraps>

801062c3 <vector185>:
.globl vector185
vector185:
  pushl $0
801062c3:	6a 00                	push   $0x0
  pushl $185
801062c5:	68 b9 00 00 00       	push   $0xb9
  jmp alltraps
801062ca:	e9 1f f4 ff ff       	jmp    801056ee <alltraps>

801062cf <vector186>:
.globl vector186
vector186:
  pushl $0
801062cf:	6a 00                	push   $0x0
  pushl $186
801062d1:	68 ba 00 00 00       	push   $0xba
  jmp alltraps
801062d6:	e9 13 f4 ff ff       	jmp    801056ee <alltraps>

801062db <vector187>:
.globl vector187
vector187:
  pushl $0
801062db:	6a 00                	push   $0x0
  pushl $187
801062dd:	68 bb 00 00 00       	push   $0xbb
  jmp alltraps
801062e2:	e9 07 f4 ff ff       	jmp    801056ee <alltraps>

801062e7 <vector188>:
.globl vector188
vector188:
  pushl $0
801062e7:	6a 00                	push   $0x0
  pushl $188
801062e9:	68 bc 00 00 00       	push   $0xbc
  jmp alltraps
801062ee:	e9 fb f3 ff ff       	jmp    801056ee <alltraps>

801062f3 <vector189>:
.globl vector189
vector189:
  pushl $0
801062f3:	6a 00                	push   $0x0
  pushl $189
801062f5:	68 bd 00 00 00       	push   $0xbd
  jmp alltraps
801062fa:	e9 ef f3 ff ff       	jmp    801056ee <alltraps>

801062ff <vector190>:
.globl vector190
vector190:
  pushl $0
801062ff:	6a 00                	push   $0x0
  pushl $190
80106301:	68 be 00 00 00       	push   $0xbe
  jmp alltraps
80106306:	e9 e3 f3 ff ff       	jmp    801056ee <alltraps>

8010630b <vector191>:
.globl vector191
vector191:
  pushl $0
8010630b:	6a 00                	push   $0x0
  pushl $191
8010630d:	68 bf 00 00 00       	push   $0xbf
  jmp alltraps
80106312:	e9 d7 f3 ff ff       	jmp    801056ee <alltraps>

80106317 <vector192>:
.globl vector192
vector192:
  pushl $0
80106317:	6a 00                	push   $0x0
  pushl $192
80106319:	68 c0 00 00 00       	push   $0xc0
  jmp alltraps
8010631e:	e9 cb f3 ff ff       	jmp    801056ee <alltraps>

80106323 <vector193>:
.globl vector193
vector193:
  pushl $0
80106323:	6a 00                	push   $0x0
  pushl $193
80106325:	68 c1 00 00 00       	push   $0xc1
  jmp alltraps
8010632a:	e9 bf f3 ff ff       	jmp    801056ee <alltraps>

8010632f <vector194>:
.globl vector194
vector194:
  pushl $0
8010632f:	6a 00                	push   $0x0
  pushl $194
80106331:	68 c2 00 00 00       	push   $0xc2
  jmp alltraps
80106336:	e9 b3 f3 ff ff       	jmp    801056ee <alltraps>

8010633b <vector195>:
.globl vector195
vector195:
  pushl $0
8010633b:	6a 00                	push   $0x0
  pushl $195
8010633d:	68 c3 00 00 00       	push   $0xc3
  jmp alltraps
80106342:	e9 a7 f3 ff ff       	jmp    801056ee <alltraps>

80106347 <vector196>:
.globl vector196
vector196:
  pushl $0
80106347:	6a 00                	push   $0x0
  pushl $196
80106349:	68 c4 00 00 00       	push   $0xc4
  jmp alltraps
8010634e:	e9 9b f3 ff ff       	jmp    801056ee <alltraps>

80106353 <vector197>:
.globl vector197
vector197:
  pushl $0
80106353:	6a 00                	push   $0x0
  pushl $197
80106355:	68 c5 00 00 00       	push   $0xc5
  jmp alltraps
8010635a:	e9 8f f3 ff ff       	jmp    801056ee <alltraps>

8010635f <vector198>:
.globl vector198
vector198:
  pushl $0
8010635f:	6a 00                	push   $0x0
  pushl $198
80106361:	68 c6 00 00 00       	push   $0xc6
  jmp alltraps
80106366:	e9 83 f3 ff ff       	jmp    801056ee <alltraps>

8010636b <vector199>:
.globl vector199
vector199:
  pushl $0
8010636b:	6a 00                	push   $0x0
  pushl $199
8010636d:	68 c7 00 00 00       	push   $0xc7
  jmp alltraps
80106372:	e9 77 f3 ff ff       	jmp    801056ee <alltraps>

80106377 <vector200>:
.globl vector200
vector200:
  pushl $0
80106377:	6a 00                	push   $0x0
  pushl $200
80106379:	68 c8 00 00 00       	push   $0xc8
  jmp alltraps
8010637e:	e9 6b f3 ff ff       	jmp    801056ee <alltraps>

80106383 <vector201>:
.globl vector201
vector201:
  pushl $0
80106383:	6a 00                	push   $0x0
  pushl $201
80106385:	68 c9 00 00 00       	push   $0xc9
  jmp alltraps
8010638a:	e9 5f f3 ff ff       	jmp    801056ee <alltraps>

8010638f <vector202>:
.globl vector202
vector202:
  pushl $0
8010638f:	6a 00                	push   $0x0
  pushl $202
80106391:	68 ca 00 00 00       	push   $0xca
  jmp alltraps
80106396:	e9 53 f3 ff ff       	jmp    801056ee <alltraps>

8010639b <vector203>:
.globl vector203
vector203:
  pushl $0
8010639b:	6a 00                	push   $0x0
  pushl $203
8010639d:	68 cb 00 00 00       	push   $0xcb
  jmp alltraps
801063a2:	e9 47 f3 ff ff       	jmp    801056ee <alltraps>

801063a7 <vector204>:
.globl vector204
vector204:
  pushl $0
801063a7:	6a 00                	push   $0x0
  pushl $204
801063a9:	68 cc 00 00 00       	push   $0xcc
  jmp alltraps
801063ae:	e9 3b f3 ff ff       	jmp    801056ee <alltraps>

801063b3 <vector205>:
.globl vector205
vector205:
  pushl $0
801063b3:	6a 00                	push   $0x0
  pushl $205
801063b5:	68 cd 00 00 00       	push   $0xcd
  jmp alltraps
801063ba:	e9 2f f3 ff ff       	jmp    801056ee <alltraps>

801063bf <vector206>:
.globl vector206
vector206:
  pushl $0
801063bf:	6a 00                	push   $0x0
  pushl $206
801063c1:	68 ce 00 00 00       	push   $0xce
  jmp alltraps
801063c6:	e9 23 f3 ff ff       	jmp    801056ee <alltraps>

801063cb <vector207>:
.globl vector207
vector207:
  pushl $0
801063cb:	6a 00                	push   $0x0
  pushl $207
801063cd:	68 cf 00 00 00       	push   $0xcf
  jmp alltraps
801063d2:	e9 17 f3 ff ff       	jmp    801056ee <alltraps>

801063d7 <vector208>:
.globl vector208
vector208:
  pushl $0
801063d7:	6a 00                	push   $0x0
  pushl $208
801063d9:	68 d0 00 00 00       	push   $0xd0
  jmp alltraps
801063de:	e9 0b f3 ff ff       	jmp    801056ee <alltraps>

801063e3 <vector209>:
.globl vector209
vector209:
  pushl $0
801063e3:	6a 00                	push   $0x0
  pushl $209
801063e5:	68 d1 00 00 00       	push   $0xd1
  jmp alltraps
801063ea:	e9 ff f2 ff ff       	jmp    801056ee <alltraps>

801063ef <vector210>:
.globl vector210
vector210:
  pushl $0
801063ef:	6a 00                	push   $0x0
  pushl $210
801063f1:	68 d2 00 00 00       	push   $0xd2
  jmp alltraps
801063f6:	e9 f3 f2 ff ff       	jmp    801056ee <alltraps>

801063fb <vector211>:
.globl vector211
vector211:
  pushl $0
801063fb:	6a 00                	push   $0x0
  pushl $211
801063fd:	68 d3 00 00 00       	push   $0xd3
  jmp alltraps
80106402:	e9 e7 f2 ff ff       	jmp    801056ee <alltraps>

80106407 <vector212>:
.globl vector212
vector212:
  pushl $0
80106407:	6a 00                	push   $0x0
  pushl $212
80106409:	68 d4 00 00 00       	push   $0xd4
  jmp alltraps
8010640e:	e9 db f2 ff ff       	jmp    801056ee <alltraps>

80106413 <vector213>:
.globl vector213
vector213:
  pushl $0
80106413:	6a 00                	push   $0x0
  pushl $213
80106415:	68 d5 00 00 00       	push   $0xd5
  jmp alltraps
8010641a:	e9 cf f2 ff ff       	jmp    801056ee <alltraps>

8010641f <vector214>:
.globl vector214
vector214:
  pushl $0
8010641f:	6a 00                	push   $0x0
  pushl $214
80106421:	68 d6 00 00 00       	push   $0xd6
  jmp alltraps
80106426:	e9 c3 f2 ff ff       	jmp    801056ee <alltraps>

8010642b <vector215>:
.globl vector215
vector215:
  pushl $0
8010642b:	6a 00                	push   $0x0
  pushl $215
8010642d:	68 d7 00 00 00       	push   $0xd7
  jmp alltraps
80106432:	e9 b7 f2 ff ff       	jmp    801056ee <alltraps>

80106437 <vector216>:
.globl vector216
vector216:
  pushl $0
80106437:	6a 00                	push   $0x0
  pushl $216
80106439:	68 d8 00 00 00       	push   $0xd8
  jmp alltraps
8010643e:	e9 ab f2 ff ff       	jmp    801056ee <alltraps>

80106443 <vector217>:
.globl vector217
vector217:
  pushl $0
80106443:	6a 00                	push   $0x0
  pushl $217
80106445:	68 d9 00 00 00       	push   $0xd9
  jmp alltraps
8010644a:	e9 9f f2 ff ff       	jmp    801056ee <alltraps>

8010644f <vector218>:
.globl vector218
vector218:
  pushl $0
8010644f:	6a 00                	push   $0x0
  pushl $218
80106451:	68 da 00 00 00       	push   $0xda
  jmp alltraps
80106456:	e9 93 f2 ff ff       	jmp    801056ee <alltraps>

8010645b <vector219>:
.globl vector219
vector219:
  pushl $0
8010645b:	6a 00                	push   $0x0
  pushl $219
8010645d:	68 db 00 00 00       	push   $0xdb
  jmp alltraps
80106462:	e9 87 f2 ff ff       	jmp    801056ee <alltraps>

80106467 <vector220>:
.globl vector220
vector220:
  pushl $0
80106467:	6a 00                	push   $0x0
  pushl $220
80106469:	68 dc 00 00 00       	push   $0xdc
  jmp alltraps
8010646e:	e9 7b f2 ff ff       	jmp    801056ee <alltraps>

80106473 <vector221>:
.globl vector221
vector221:
  pushl $0
80106473:	6a 00                	push   $0x0
  pushl $221
80106475:	68 dd 00 00 00       	push   $0xdd
  jmp alltraps
8010647a:	e9 6f f2 ff ff       	jmp    801056ee <alltraps>

8010647f <vector222>:
.globl vector222
vector222:
  pushl $0
8010647f:	6a 00                	push   $0x0
  pushl $222
80106481:	68 de 00 00 00       	push   $0xde
  jmp alltraps
80106486:	e9 63 f2 ff ff       	jmp    801056ee <alltraps>

8010648b <vector223>:
.globl vector223
vector223:
  pushl $0
8010648b:	6a 00                	push   $0x0
  pushl $223
8010648d:	68 df 00 00 00       	push   $0xdf
  jmp alltraps
80106492:	e9 57 f2 ff ff       	jmp    801056ee <alltraps>

80106497 <vector224>:
.globl vector224
vector224:
  pushl $0
80106497:	6a 00                	push   $0x0
  pushl $224
80106499:	68 e0 00 00 00       	push   $0xe0
  jmp alltraps
8010649e:	e9 4b f2 ff ff       	jmp    801056ee <alltraps>

801064a3 <vector225>:
.globl vector225
vector225:
  pushl $0
801064a3:	6a 00                	push   $0x0
  pushl $225
801064a5:	68 e1 00 00 00       	push   $0xe1
  jmp alltraps
801064aa:	e9 3f f2 ff ff       	jmp    801056ee <alltraps>

801064af <vector226>:
.globl vector226
vector226:
  pushl $0
801064af:	6a 00                	push   $0x0
  pushl $226
801064b1:	68 e2 00 00 00       	push   $0xe2
  jmp alltraps
801064b6:	e9 33 f2 ff ff       	jmp    801056ee <alltraps>

801064bb <vector227>:
.globl vector227
vector227:
  pushl $0
801064bb:	6a 00                	push   $0x0
  pushl $227
801064bd:	68 e3 00 00 00       	push   $0xe3
  jmp alltraps
801064c2:	e9 27 f2 ff ff       	jmp    801056ee <alltraps>

801064c7 <vector228>:
.globl vector228
vector228:
  pushl $0
801064c7:	6a 00                	push   $0x0
  pushl $228
801064c9:	68 e4 00 00 00       	push   $0xe4
  jmp alltraps
801064ce:	e9 1b f2 ff ff       	jmp    801056ee <alltraps>

801064d3 <vector229>:
.globl vector229
vector229:
  pushl $0
801064d3:	6a 00                	push   $0x0
  pushl $229
801064d5:	68 e5 00 00 00       	push   $0xe5
  jmp alltraps
801064da:	e9 0f f2 ff ff       	jmp    801056ee <alltraps>

801064df <vector230>:
.globl vector230
vector230:
  pushl $0
801064df:	6a 00                	push   $0x0
  pushl $230
801064e1:	68 e6 00 00 00       	push   $0xe6
  jmp alltraps
801064e6:	e9 03 f2 ff ff       	jmp    801056ee <alltraps>

801064eb <vector231>:
.globl vector231
vector231:
  pushl $0
801064eb:	6a 00                	push   $0x0
  pushl $231
801064ed:	68 e7 00 00 00       	push   $0xe7
  jmp alltraps
801064f2:	e9 f7 f1 ff ff       	jmp    801056ee <alltraps>

801064f7 <vector232>:
.globl vector232
vector232:
  pushl $0
801064f7:	6a 00                	push   $0x0
  pushl $232
801064f9:	68 e8 00 00 00       	push   $0xe8
  jmp alltraps
801064fe:	e9 eb f1 ff ff       	jmp    801056ee <alltraps>

80106503 <vector233>:
.globl vector233
vector233:
  pushl $0
80106503:	6a 00                	push   $0x0
  pushl $233
80106505:	68 e9 00 00 00       	push   $0xe9
  jmp alltraps
8010650a:	e9 df f1 ff ff       	jmp    801056ee <alltraps>

8010650f <vector234>:
.globl vector234
vector234:
  pushl $0
8010650f:	6a 00                	push   $0x0
  pushl $234
80106511:	68 ea 00 00 00       	push   $0xea
  jmp alltraps
80106516:	e9 d3 f1 ff ff       	jmp    801056ee <alltraps>

8010651b <vector235>:
.globl vector235
vector235:
  pushl $0
8010651b:	6a 00                	push   $0x0
  pushl $235
8010651d:	68 eb 00 00 00       	push   $0xeb
  jmp alltraps
80106522:	e9 c7 f1 ff ff       	jmp    801056ee <alltraps>

80106527 <vector236>:
.globl vector236
vector236:
  pushl $0
80106527:	6a 00                	push   $0x0
  pushl $236
80106529:	68 ec 00 00 00       	push   $0xec
  jmp alltraps
8010652e:	e9 bb f1 ff ff       	jmp    801056ee <alltraps>

80106533 <vector237>:
.globl vector237
vector237:
  pushl $0
80106533:	6a 00                	push   $0x0
  pushl $237
80106535:	68 ed 00 00 00       	push   $0xed
  jmp alltraps
8010653a:	e9 af f1 ff ff       	jmp    801056ee <alltraps>

8010653f <vector238>:
.globl vector238
vector238:
  pushl $0
8010653f:	6a 00                	push   $0x0
  pushl $238
80106541:	68 ee 00 00 00       	push   $0xee
  jmp alltraps
80106546:	e9 a3 f1 ff ff       	jmp    801056ee <alltraps>

8010654b <vector239>:
.globl vector239
vector239:
  pushl $0
8010654b:	6a 00                	push   $0x0
  pushl $239
8010654d:	68 ef 00 00 00       	push   $0xef
  jmp alltraps
80106552:	e9 97 f1 ff ff       	jmp    801056ee <alltraps>

80106557 <vector240>:
.globl vector240
vector240:
  pushl $0
80106557:	6a 00                	push   $0x0
  pushl $240
80106559:	68 f0 00 00 00       	push   $0xf0
  jmp alltraps
8010655e:	e9 8b f1 ff ff       	jmp    801056ee <alltraps>

80106563 <vector241>:
.globl vector241
vector241:
  pushl $0
80106563:	6a 00                	push   $0x0
  pushl $241
80106565:	68 f1 00 00 00       	push   $0xf1
  jmp alltraps
8010656a:	e9 7f f1 ff ff       	jmp    801056ee <alltraps>

8010656f <vector242>:
.globl vector242
vector242:
  pushl $0
8010656f:	6a 00                	push   $0x0
  pushl $242
80106571:	68 f2 00 00 00       	push   $0xf2
  jmp alltraps
80106576:	e9 73 f1 ff ff       	jmp    801056ee <alltraps>

8010657b <vector243>:
.globl vector243
vector243:
  pushl $0
8010657b:	6a 00                	push   $0x0
  pushl $243
8010657d:	68 f3 00 00 00       	push   $0xf3
  jmp alltraps
80106582:	e9 67 f1 ff ff       	jmp    801056ee <alltraps>

80106587 <vector244>:
.globl vector244
vector244:
  pushl $0
80106587:	6a 00                	push   $0x0
  pushl $244
80106589:	68 f4 00 00 00       	push   $0xf4
  jmp alltraps
8010658e:	e9 5b f1 ff ff       	jmp    801056ee <alltraps>

80106593 <vector245>:
.globl vector245
vector245:
  pushl $0
80106593:	6a 00                	push   $0x0
  pushl $245
80106595:	68 f5 00 00 00       	push   $0xf5
  jmp alltraps
8010659a:	e9 4f f1 ff ff       	jmp    801056ee <alltraps>

8010659f <vector246>:
.globl vector246
vector246:
  pushl $0
8010659f:	6a 00                	push   $0x0
  pushl $246
801065a1:	68 f6 00 00 00       	push   $0xf6
  jmp alltraps
801065a6:	e9 43 f1 ff ff       	jmp    801056ee <alltraps>

801065ab <vector247>:
.globl vector247
vector247:
  pushl $0
801065ab:	6a 00                	push   $0x0
  pushl $247
801065ad:	68 f7 00 00 00       	push   $0xf7
  jmp alltraps
801065b2:	e9 37 f1 ff ff       	jmp    801056ee <alltraps>

801065b7 <vector248>:
.globl vector248
vector248:
  pushl $0
801065b7:	6a 00                	push   $0x0
  pushl $248
801065b9:	68 f8 00 00 00       	push   $0xf8
  jmp alltraps
801065be:	e9 2b f1 ff ff       	jmp    801056ee <alltraps>

801065c3 <vector249>:
.globl vector249
vector249:
  pushl $0
801065c3:	6a 00                	push   $0x0
  pushl $249
801065c5:	68 f9 00 00 00       	push   $0xf9
  jmp alltraps
801065ca:	e9 1f f1 ff ff       	jmp    801056ee <alltraps>

801065cf <vector250>:
.globl vector250
vector250:
  pushl $0
801065cf:	6a 00                	push   $0x0
  pushl $250
801065d1:	68 fa 00 00 00       	push   $0xfa
  jmp alltraps
801065d6:	e9 13 f1 ff ff       	jmp    801056ee <alltraps>

801065db <vector251>:
.globl vector251
vector251:
  pushl $0
801065db:	6a 00                	push   $0x0
  pushl $251
801065dd:	68 fb 00 00 00       	push   $0xfb
  jmp alltraps
801065e2:	e9 07 f1 ff ff       	jmp    801056ee <alltraps>

801065e7 <vector252>:
.globl vector252
vector252:
  pushl $0
801065e7:	6a 00                	push   $0x0
  pushl $252
801065e9:	68 fc 00 00 00       	push   $0xfc
  jmp alltraps
801065ee:	e9 fb f0 ff ff       	jmp    801056ee <alltraps>

801065f3 <vector253>:
.globl vector253
vector253:
  pushl $0
801065f3:	6a 00                	push   $0x0
  pushl $253
801065f5:	68 fd 00 00 00       	push   $0xfd
  jmp alltraps
801065fa:	e9 ef f0 ff ff       	jmp    801056ee <alltraps>

801065ff <vector254>:
.globl vector254
vector254:
  pushl $0
801065ff:	6a 00                	push   $0x0
  pushl $254
80106601:	68 fe 00 00 00       	push   $0xfe
  jmp alltraps
80106606:	e9 e3 f0 ff ff       	jmp    801056ee <alltraps>

8010660b <vector255>:
.globl vector255
vector255:
  pushl $0
8010660b:	6a 00                	push   $0x0
  pushl $255
8010660d:	68 ff 00 00 00       	push   $0xff
  jmp alltraps
80106612:	e9 d7 f0 ff ff       	jmp    801056ee <alltraps>
80106617:	66 90                	xchg   %ax,%ax
80106619:	66 90                	xchg   %ax,%ax
8010661b:	66 90                	xchg   %ax,%ax
8010661d:	66 90                	xchg   %ax,%ax
8010661f:	90                   	nop

80106620 <deallocuvm.part.0>:
// Deallocate user pages to bring the process size from oldsz to
// newsz.  oldsz and newsz need not be page-aligned, nor does newsz
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
int
deallocuvm(pde_t *pgdir, uint oldsz, uint newsz)
80106620:	55                   	push   %ebp
80106621:	89 e5                	mov    %esp,%ebp
80106623:	57                   	push   %edi
80106624:	89 c7                	mov    %eax,%edi
80106626:	56                   	push   %esi
80106627:	53                   	push   %ebx
  uint a, pa;

  if(newsz >= oldsz)
    return oldsz;

  a = PGROUNDUP(newsz);
80106628:	8d 99 ff 0f 00 00    	lea    0xfff(%ecx),%ebx
8010662e:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
deallocuvm(pde_t *pgdir, uint oldsz, uint newsz)
80106634:	83 ec 1c             	sub    $0x1c,%esp
80106637:	89 4d e0             	mov    %ecx,-0x20(%ebp)
  for(; a  < oldsz; a += PGSIZE){
8010663a:	39 d3                	cmp    %edx,%ebx
8010663c:	73 75                	jae    801066b3 <deallocuvm.part.0+0x93>
8010663e:	89 d6                	mov    %edx,%esi
80106640:	eb 16                	jmp    80106658 <deallocuvm.part.0+0x38>
80106642:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    pte = walkpgdir(pgdir, (char*)a, 0);
    if(!pte)
      a += (NPTENTRIES - 1) * PGSIZE;
80106648:	81 c3 00 f0 3f 00    	add    $0x3ff000,%ebx
  for(; a  < oldsz; a += PGSIZE){
8010664e:	81 c3 00 10 00 00    	add    $0x1000,%ebx
80106654:	39 f3                	cmp    %esi,%ebx
80106656:	73 5b                	jae    801066b3 <deallocuvm.part.0+0x93>
  pde = &pgdir[PDX(va)];
80106658:	89 d8                	mov    %ebx,%eax
8010665a:	c1 e8 16             	shr    $0x16,%eax
  if(*pde & PTE_P){
8010665d:	8b 04 87             	mov    (%edi,%eax,4),%eax
80106660:	a8 01                	test   $0x1,%al
80106662:	74 e4                	je     80106648 <deallocuvm.part.0+0x28>
  return &pgtab[PTX(va)];
80106664:	89 d9                	mov    %ebx,%ecx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106666:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
8010666b:	c1 e9 0a             	shr    $0xa,%ecx
8010666e:	81 e1 fc 0f 00 00    	and    $0xffc,%ecx
80106674:	8d 8c 08 00 00 00 80 	lea    -0x80000000(%eax,%ecx,1),%ecx
    if(!pte)
8010667b:	85 c9                	test   %ecx,%ecx
8010667d:	74 c9                	je     80106648 <deallocuvm.part.0+0x28>
    else if((*pte & PTE_P) != 0){
8010667f:	8b 01                	mov    (%ecx),%eax
80106681:	a8 01                	test   $0x1,%al
80106683:	74 c9                	je     8010664e <deallocuvm.part.0+0x2e>
      pa = PTE_ADDR(*pte);
      if(pa == 0)
80106685:	25 00 f0 ff ff       	and    $0xfffff000,%eax
8010668a:	74 32                	je     801066be <deallocuvm.part.0+0x9e>
        panic("kfree");
      char *v = P2V(pa);
      kfree(v);
8010668c:	83 ec 0c             	sub    $0xc,%esp
      char *v = P2V(pa);
8010668f:	05 00 00 00 80       	add    $0x80000000,%eax
80106694:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
  for(; a  < oldsz; a += PGSIZE){
80106697:	81 c3 00 10 00 00    	add    $0x1000,%ebx
      kfree(v);
8010669d:	50                   	push   %eax
8010669e:	e8 8d bd ff ff       	call   80102430 <kfree>
      *pte = 0;
801066a3:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
801066a6:	83 c4 10             	add    $0x10,%esp
801066a9:	c7 01 00 00 00 00    	movl   $0x0,(%ecx)
  for(; a  < oldsz; a += PGSIZE){
801066af:	39 f3                	cmp    %esi,%ebx
801066b1:	72 a5                	jb     80106658 <deallocuvm.part.0+0x38>
    }
  }
  return newsz;
}
801066b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
801066b6:	8d 65 f4             	lea    -0xc(%ebp),%esp
801066b9:	5b                   	pop    %ebx
801066ba:	5e                   	pop    %esi
801066bb:	5f                   	pop    %edi
801066bc:	5d                   	pop    %ebp
801066bd:	c3                   	ret
        panic("kfree");
801066be:	83 ec 0c             	sub    $0xc,%esp
801066c1:	68 54 71 10 80       	push   $0x80107154
801066c6:	e8 95 9c ff ff       	call   80100360 <panic>
801066cb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

801066d0 <mappages>:
{
801066d0:	55                   	push   %ebp
801066d1:	89 e5                	mov    %esp,%ebp
801066d3:	57                   	push   %edi
801066d4:	56                   	push   %esi
801066d5:	53                   	push   %ebx
  a = (char*)PGROUNDDOWN((uint)va);
801066d6:	89 d3                	mov    %edx,%ebx
801066d8:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
{
801066de:	83 ec 1c             	sub    $0x1c,%esp
801066e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  last = (char*)PGROUNDDOWN(((uint)va) + size - 1);
801066e4:	8d 44 0a ff          	lea    -0x1(%edx,%ecx,1),%eax
801066e8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
801066ed:	89 45 dc             	mov    %eax,-0x24(%ebp)
801066f0:	8b 45 08             	mov    0x8(%ebp),%eax
801066f3:	29 d8                	sub    %ebx,%eax
801066f5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
801066f8:	eb 3f                	jmp    80106739 <mappages+0x69>
801066fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  return &pgtab[PTX(va)];
80106700:	89 da                	mov    %ebx,%edx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106702:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
80106707:	c1 ea 0a             	shr    $0xa,%edx
8010670a:	81 e2 fc 0f 00 00    	and    $0xffc,%edx
80106710:	8d 84 10 00 00 00 80 	lea    -0x80000000(%eax,%edx,1),%eax
    if((pte = walkpgdir(pgdir, a, 1)) == 0)
80106717:	85 c0                	test   %eax,%eax
80106719:	74 75                	je     80106790 <mappages+0xc0>
    if(*pte & PTE_P)
8010671b:	f6 00 01             	testb  $0x1,(%eax)
8010671e:	0f 85 86 00 00 00    	jne    801067aa <mappages+0xda>
    *pte = pa | perm | PTE_P;
80106724:	0b 75 0c             	or     0xc(%ebp),%esi
80106727:	83 ce 01             	or     $0x1,%esi
8010672a:	89 30                	mov    %esi,(%eax)
    if(a == last)
8010672c:	8b 45 dc             	mov    -0x24(%ebp),%eax
8010672f:	39 c3                	cmp    %eax,%ebx
80106731:	74 6d                	je     801067a0 <mappages+0xd0>
    a += PGSIZE;
80106733:	81 c3 00 10 00 00    	add    $0x1000,%ebx
  for(;;){
80106739:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  pde = &pgdir[PDX(va)];
8010673c:	8b 4d e0             	mov    -0x20(%ebp),%ecx
8010673f:	8d 34 03             	lea    (%ebx,%eax,1),%esi
80106742:	89 d8                	mov    %ebx,%eax
80106744:	c1 e8 16             	shr    $0x16,%eax
80106747:	8d 3c 81             	lea    (%ecx,%eax,4),%edi
  if(*pde & PTE_P){
8010674a:	8b 07                	mov    (%edi),%eax
8010674c:	a8 01                	test   $0x1,%al
8010674e:	75 b0                	jne    80106700 <mappages+0x30>
    if(!alloc || (pgtab = (pte_t*)kalloc()) == 0)
80106750:	e8 9b be ff ff       	call   801025f0 <kalloc>
80106755:	85 c0                	test   %eax,%eax
80106757:	74 37                	je     80106790 <mappages+0xc0>
    memset(pgtab, 0, PGSIZE);
80106759:	83 ec 04             	sub    $0x4,%esp
8010675c:	68 00 10 00 00       	push   $0x1000
80106761:	6a 00                	push   $0x0
80106763:	50                   	push   %eax
80106764:	89 45 d8             	mov    %eax,-0x28(%ebp)
80106767:	e8 74 dd ff ff       	call   801044e0 <memset>
    *pde = V2P(pgtab) | PTE_P | PTE_W | PTE_U;
8010676c:	8b 55 d8             	mov    -0x28(%ebp),%edx
  return &pgtab[PTX(va)];
8010676f:	83 c4 10             	add    $0x10,%esp
    *pde = V2P(pgtab) | PTE_P | PTE_W | PTE_U;
80106772:	8d 82 00 00 00 80    	lea    -0x80000000(%edx),%eax
80106778:	83 c8 07             	or     $0x7,%eax
8010677b:	89 07                	mov    %eax,(%edi)
  return &pgtab[PTX(va)];
8010677d:	89 d8                	mov    %ebx,%eax
8010677f:	c1 e8 0a             	shr    $0xa,%eax
80106782:	25 fc 0f 00 00       	and    $0xffc,%eax
80106787:	01 d0                	add    %edx,%eax
80106789:	eb 90                	jmp    8010671b <mappages+0x4b>
8010678b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
}
80106790:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
80106793:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80106798:	5b                   	pop    %ebx
80106799:	5e                   	pop    %esi
8010679a:	5f                   	pop    %edi
8010679b:	5d                   	pop    %ebp
8010679c:	c3                   	ret
8010679d:	8d 76 00             	lea    0x0(%esi),%esi
801067a0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
801067a3:	31 c0                	xor    %eax,%eax
}
801067a5:	5b                   	pop    %ebx
801067a6:	5e                   	pop    %esi
801067a7:	5f                   	pop    %edi
801067a8:	5d                   	pop    %ebp
801067a9:	c3                   	ret
      panic("remap");
801067aa:	83 ec 0c             	sub    $0xc,%esp
801067ad:	68 79 73 10 80       	push   $0x80107379
801067b2:	e8 a9 9b ff ff       	call   80100360 <panic>
801067b7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
801067be:	00 
801067bf:	90                   	nop

801067c0 <seginit>:
{
801067c0:	55                   	push   %ebp
801067c1:	89 e5                	mov    %esp,%ebp
801067c3:	53                   	push   %ebx
  c->gdt[SEG_KCPU] = SEG(STA_W, &c->cpu, 8, 0);
801067c4:	31 db                	xor    %ebx,%ebx
{
801067c6:	83 ec 14             	sub    $0x14,%esp
  c = &cpus[cpunum()];
801067c9:	e8 92 c0 ff ff       	call   80102860 <cpunum>
801067ce:	69 c0 bc 00 00 00    	imul   $0xbc,%eax,%eax
  c->gdt[SEG_KCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, 0);
801067d4:	8d 90 e0 12 11 80    	lea    -0x7feeed20(%eax),%edx
  c->gdt[SEG_KCPU] = SEG(STA_W, &c->cpu, 8, 0);
801067da:	8d 88 94 13 11 80    	lea    -0x7feeec6c(%eax),%ecx
  c->gdt[SEG_KCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, 0);
801067e0:	c7 80 58 13 11 80 ff 	movl   $0xffff,-0x7feeeca8(%eax)
801067e7:	ff 00 00 
801067ea:	c7 42 7c 00 9a cf 00 	movl   $0xcf9a00,0x7c(%edx)
  c->gdt[SEG_KDATA] = SEG(STA_W, 0, 0xffffffff, 0);
801067f1:	c7 80 60 13 11 80 ff 	movl   $0xffff,-0x7feeeca0(%eax)
801067f8:	ff 00 00 
801067fb:	c7 82 84 00 00 00 00 	movl   $0xcf9200,0x84(%edx)
80106802:	92 cf 00 
  c->gdt[SEG_UCODE] = SEG(STA_X|STA_R, 0, 0xffffffff, DPL_USER);
80106805:	c7 80 70 13 11 80 ff 	movl   $0xffff,-0x7feeec90(%eax)
8010680c:	ff 00 00 
8010680f:	c7 82 94 00 00 00 00 	movl   $0xcffa00,0x94(%edx)
80106816:	fa cf 00 
  c->gdt[SEG_UDATA] = SEG(STA_W, 0, 0xffffffff, DPL_USER);
80106819:	c7 80 78 13 11 80 ff 	movl   $0xffff,-0x7feeec88(%eax)
80106820:	ff 00 00 
  lgdt(c->gdt, sizeof(c->gdt));
80106823:	05 50 13 11 80       	add    $0x80111350,%eax
  c->gdt[SEG_KCPU] = SEG(STA_W, &c->cpu, 8, 0);
80106828:	66 89 9a 88 00 00 00 	mov    %bx,0x88(%edx)
8010682f:	89 cb                	mov    %ecx,%ebx
80106831:	66 89 8a 8a 00 00 00 	mov    %cx,0x8a(%edx)
80106838:	c1 e9 18             	shr    $0x18,%ecx
8010683b:	c1 eb 10             	shr    $0x10,%ebx
8010683e:	88 8a 8f 00 00 00    	mov    %cl,0x8f(%edx)
  pd[0] = size-1;
80106844:	b9 37 00 00 00       	mov    $0x37,%ecx
80106849:	66 89 4d f2          	mov    %cx,-0xe(%ebp)
8010684d:	88 9a 8c 00 00 00    	mov    %bl,0x8c(%edx)
80106853:	bb 92 c0 ff ff       	mov    $0xffffc092,%ebx
  pd[1] = (uint)p;
80106858:	66 89 45 f4          	mov    %ax,-0xc(%ebp)
  pd[2] = (uint)p >> 16;
8010685c:	c1 e8 10             	shr    $0x10,%eax
8010685f:	66 89 45 f6          	mov    %ax,-0xa(%ebp)
  asm volatile("lgdt (%0)" : : "r" (pd));
80106863:	8d 45 f2             	lea    -0xe(%ebp),%eax
  c->gdt[SEG_UDATA] = SEG(STA_W, 0, 0xffffffff, DPL_USER);
80106866:	c7 82 9c 00 00 00 00 	movl   $0xcff200,0x9c(%edx)
8010686d:	f2 cf 00 
  c->gdt[SEG_KCPU] = SEG(STA_W, &c->cpu, 8, 0);
80106870:	66 89 9a 8d 00 00 00 	mov    %bx,0x8d(%edx)
80106877:	0f 01 10             	lgdtl  (%eax)
  asm volatile("movw %0, %%gs" : : "r" (v));
8010687a:	b8 18 00 00 00       	mov    $0x18,%eax
8010687f:	8e e8                	mov    %eax,%gs
  proc = 0;
80106881:	65 c7 05 04 00 00 00 	movl   $0x0,%gs:0x4
80106888:	00 00 00 00 
}
8010688c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  c = &cpus[cpunum()];
8010688f:	65 89 15 00 00 00 00 	mov    %edx,%gs:0x0
}
80106896:	c9                   	leave
80106897:	c3                   	ret
80106898:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
8010689f:	00 

801068a0 <setupkvm>:
{
801068a0:	55                   	push   %ebp
801068a1:	89 e5                	mov    %esp,%ebp
801068a3:	56                   	push   %esi
801068a4:	53                   	push   %ebx
  if((pgdir = (pde_t*)kalloc()) == 0)
801068a5:	e8 46 bd ff ff       	call   801025f0 <kalloc>
801068aa:	85 c0                	test   %eax,%eax
801068ac:	74 52                	je     80106900 <setupkvm+0x60>
  memset(pgdir, 0, PGSIZE);
801068ae:	83 ec 04             	sub    $0x4,%esp
801068b1:	89 c6                	mov    %eax,%esi
  for(k = kmap; k < &kmap[NELEM(kmap)]; k++)
801068b3:	bb 20 a4 10 80       	mov    $0x8010a420,%ebx
  memset(pgdir, 0, PGSIZE);
801068b8:	68 00 10 00 00       	push   $0x1000
801068bd:	6a 00                	push   $0x0
801068bf:	50                   	push   %eax
801068c0:	e8 1b dc ff ff       	call   801044e0 <memset>
801068c5:	83 c4 10             	add    $0x10,%esp
                (uint)k->phys_start, k->perm) < 0)
801068c8:	8b 43 04             	mov    0x4(%ebx),%eax
    if(mappages(pgdir, k->virt, k->phys_end - k->phys_start,
801068cb:	83 ec 08             	sub    $0x8,%esp
801068ce:	8b 4b 08             	mov    0x8(%ebx),%ecx
801068d1:	8b 13                	mov    (%ebx),%edx
801068d3:	ff 73 0c             	push   0xc(%ebx)
801068d6:	50                   	push   %eax
801068d7:	29 c1                	sub    %eax,%ecx
801068d9:	89 f0                	mov    %esi,%eax
801068db:	e8 f0 fd ff ff       	call   801066d0 <mappages>
801068e0:	83 c4 10             	add    $0x10,%esp
801068e3:	85 c0                	test   %eax,%eax
801068e5:	78 19                	js     80106900 <setupkvm+0x60>
  for(k = kmap; k < &kmap[NELEM(kmap)]; k++)
801068e7:	83 c3 10             	add    $0x10,%ebx
801068ea:	81 fb 60 a4 10 80    	cmp    $0x8010a460,%ebx
801068f0:	75 d6                	jne    801068c8 <setupkvm+0x28>
}
801068f2:	8d 65 f8             	lea    -0x8(%ebp),%esp
801068f5:	89 f0                	mov    %esi,%eax
801068f7:	5b                   	pop    %ebx
801068f8:	5e                   	pop    %esi
801068f9:	5d                   	pop    %ebp
801068fa:	c3                   	ret
801068fb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
80106900:	8d 65 f8             	lea    -0x8(%ebp),%esp
    return 0;
80106903:	31 f6                	xor    %esi,%esi
}
80106905:	89 f0                	mov    %esi,%eax
80106907:	5b                   	pop    %ebx
80106908:	5e                   	pop    %esi
80106909:	5d                   	pop    %ebp
8010690a:	c3                   	ret
8010690b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80106910 <kvmalloc>:
{
80106910:	55                   	push   %ebp
80106911:	89 e5                	mov    %esp,%ebp
80106913:	83 ec 08             	sub    $0x8,%esp
  kpgdir = setupkvm();
80106916:	e8 85 ff ff ff       	call   801068a0 <setupkvm>
8010691b:	a3 64 40 11 80       	mov    %eax,0x80114064
  lcr3(V2P(kpgdir));   // switch to the kernel page table
80106920:	05 00 00 00 80       	add    $0x80000000,%eax
}

static inline void
lcr3(uint val)
{
  asm volatile("movl %0,%%cr3" : : "r" (val));
80106925:	0f 22 d8             	mov    %eax,%cr3
}
80106928:	c9                   	leave
80106929:	c3                   	ret
8010692a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80106930 <switchkvm>:
  lcr3(V2P(kpgdir));   // switch to the kernel page table
80106930:	a1 64 40 11 80       	mov    0x80114064,%eax
80106935:	05 00 00 00 80       	add    $0x80000000,%eax
8010693a:	0f 22 d8             	mov    %eax,%cr3
}
8010693d:	c3                   	ret
8010693e:	66 90                	xchg   %ax,%ax

80106940 <switchuvm>:
{
80106940:	55                   	push   %ebp
80106941:	89 e5                	mov    %esp,%ebp
80106943:	53                   	push   %ebx
80106944:	83 ec 04             	sub    $0x4,%esp
80106947:	8b 5d 08             	mov    0x8(%ebp),%ebx
  pushcli();
8010694a:	e8 c1 da ff ff       	call   80104410 <pushcli>
  cpu->gdt[SEG_TSS] = SEG16(STS_T32A, &cpu->ts, sizeof(cpu->ts)-1, 0);
8010694f:	65 a1 00 00 00 00    	mov    %gs:0x0,%eax
80106955:	b9 67 00 00 00       	mov    $0x67,%ecx
8010695a:	8d 50 08             	lea    0x8(%eax),%edx
8010695d:	66 89 88 a0 00 00 00 	mov    %cx,0xa0(%eax)
80106964:	66 89 90 a2 00 00 00 	mov    %dx,0xa2(%eax)
8010696b:	89 d1                	mov    %edx,%ecx
8010696d:	c1 ea 18             	shr    $0x18,%edx
80106970:	88 90 a7 00 00 00    	mov    %dl,0xa7(%eax)
80106976:	ba 89 40 00 00       	mov    $0x4089,%edx
8010697b:	c1 e9 10             	shr    $0x10,%ecx
8010697e:	66 89 90 a5 00 00 00 	mov    %dx,0xa5(%eax)
  cpu->ts.esp0 = (uint)proc->kstack + KSTACKSIZE;
80106985:	65 8b 15 04 00 00 00 	mov    %gs:0x4,%edx
  cpu->gdt[SEG_TSS] = SEG16(STS_T32A, &cpu->ts, sizeof(cpu->ts)-1, 0);
8010698c:	88 88 a4 00 00 00    	mov    %cl,0xa4(%eax)
  cpu->ts.ss0 = SEG_KDATA << 3;
80106992:	b9 10 00 00 00       	mov    $0x10,%ecx
80106997:	66 89 48 10          	mov    %cx,0x10(%eax)
  cpu->ts.esp0 = (uint)proc->kstack + KSTACKSIZE;
8010699b:	8b 52 08             	mov    0x8(%edx),%edx
8010699e:	81 c2 00 10 00 00    	add    $0x1000,%edx
801069a4:	89 50 0c             	mov    %edx,0xc(%eax)
  cpu->ts.iomb = (ushort) 0xFFFF;
801069a7:	ba ff ff ff ff       	mov    $0xffffffff,%edx
801069ac:	66 89 50 6e          	mov    %dx,0x6e(%eax)
  asm volatile("ltr %0" : : "r" (sel));
801069b0:	b8 30 00 00 00       	mov    $0x30,%eax
801069b5:	0f 00 d8             	ltr    %eax
  if(p->pgdir == 0)
801069b8:	8b 43 04             	mov    0x4(%ebx),%eax
801069bb:	85 c0                	test   %eax,%eax
801069bd:	74 11                	je     801069d0 <switchuvm+0x90>
  lcr3(V2P(p->pgdir));  // switch to process's address space
801069bf:	05 00 00 00 80       	add    $0x80000000,%eax
  asm volatile("movl %0,%%cr3" : : "r" (val));
801069c4:	0f 22 d8             	mov    %eax,%cr3
}
801069c7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
801069ca:	c9                   	leave
  popcli();
801069cb:	e9 70 da ff ff       	jmp    80104440 <popcli>
    panic("switchuvm: no pgdir");
801069d0:	83 ec 0c             	sub    $0xc,%esp
801069d3:	68 7f 73 10 80       	push   $0x8010737f
801069d8:	e8 83 99 ff ff       	call   80100360 <panic>
801069dd:	8d 76 00             	lea    0x0(%esi),%esi

801069e0 <inituvm>:
{
801069e0:	55                   	push   %ebp
801069e1:	89 e5                	mov    %esp,%ebp
801069e3:	57                   	push   %edi
801069e4:	56                   	push   %esi
801069e5:	53                   	push   %ebx
801069e6:	83 ec 1c             	sub    $0x1c,%esp
801069e9:	8b 45 08             	mov    0x8(%ebp),%eax
801069ec:	8b 75 10             	mov    0x10(%ebp),%esi
801069ef:	8b 7d 0c             	mov    0xc(%ebp),%edi
801069f2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  if(sz >= PGSIZE)
801069f5:	81 fe ff 0f 00 00    	cmp    $0xfff,%esi
801069fb:	77 49                	ja     80106a46 <inituvm+0x66>
  mem = kalloc();
801069fd:	e8 ee bb ff ff       	call   801025f0 <kalloc>
  memset(mem, 0, PGSIZE);
80106a02:	83 ec 04             	sub    $0x4,%esp
80106a05:	68 00 10 00 00       	push   $0x1000
  mem = kalloc();
80106a0a:	89 c3                	mov    %eax,%ebx
  memset(mem, 0, PGSIZE);
80106a0c:	6a 00                	push   $0x0
80106a0e:	50                   	push   %eax
80106a0f:	e8 cc da ff ff       	call   801044e0 <memset>
  mappages(pgdir, 0, PGSIZE, V2P(mem), PTE_W|PTE_U);
80106a14:	58                   	pop    %eax
80106a15:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
80106a1b:	5a                   	pop    %edx
80106a1c:	6a 06                	push   $0x6
80106a1e:	b9 00 10 00 00       	mov    $0x1000,%ecx
80106a23:	31 d2                	xor    %edx,%edx
80106a25:	50                   	push   %eax
80106a26:	8b 45 e4             	mov    -0x1c(%ebp),%eax
80106a29:	e8 a2 fc ff ff       	call   801066d0 <mappages>
  memmove(mem, init, sz);
80106a2e:	83 c4 10             	add    $0x10,%esp
80106a31:	89 75 10             	mov    %esi,0x10(%ebp)
80106a34:	89 7d 0c             	mov    %edi,0xc(%ebp)
80106a37:	89 5d 08             	mov    %ebx,0x8(%ebp)
}
80106a3a:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106a3d:	5b                   	pop    %ebx
80106a3e:	5e                   	pop    %esi
80106a3f:	5f                   	pop    %edi
80106a40:	5d                   	pop    %ebp
  memmove(mem, init, sz);
80106a41:	e9 2a db ff ff       	jmp    80104570 <memmove>
    panic("inituvm: more than a page");
80106a46:	83 ec 0c             	sub    $0xc,%esp
80106a49:	68 93 73 10 80       	push   $0x80107393
80106a4e:	e8 0d 99 ff ff       	call   80100360 <panic>
80106a53:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106a5a:	00 
80106a5b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

80106a60 <loaduvm>:
{
80106a60:	55                   	push   %ebp
80106a61:	89 e5                	mov    %esp,%ebp
80106a63:	57                   	push   %edi
80106a64:	56                   	push   %esi
80106a65:	53                   	push   %ebx
80106a66:	83 ec 0c             	sub    $0xc,%esp
  if((uint) addr % PGSIZE != 0)
80106a69:	8b 75 0c             	mov    0xc(%ebp),%esi
{
80106a6c:	8b 7d 18             	mov    0x18(%ebp),%edi
  if((uint) addr % PGSIZE != 0)
80106a6f:	81 e6 ff 0f 00 00    	and    $0xfff,%esi
80106a75:	0f 85 a2 00 00 00    	jne    80106b1d <loaduvm+0xbd>
  for(i = 0; i < sz; i += PGSIZE){
80106a7b:	85 ff                	test   %edi,%edi
80106a7d:	74 7d                	je     80106afc <loaduvm+0x9c>
80106a7f:	90                   	nop
  pde = &pgdir[PDX(va)];
80106a80:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
80106a83:	8b 55 08             	mov    0x8(%ebp),%edx
80106a86:	01 f0                	add    %esi,%eax
  pde = &pgdir[PDX(va)];
80106a88:	89 c1                	mov    %eax,%ecx
80106a8a:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
80106a8d:	8b 0c 8a             	mov    (%edx,%ecx,4),%ecx
80106a90:	f6 c1 01             	test   $0x1,%cl
80106a93:	75 13                	jne    80106aa8 <loaduvm+0x48>
      panic("loaduvm: address should exist");
80106a95:	83 ec 0c             	sub    $0xc,%esp
80106a98:	68 ad 73 10 80       	push   $0x801073ad
80106a9d:	e8 be 98 ff ff       	call   80100360 <panic>
80106aa2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  return &pgtab[PTX(va)];
80106aa8:	c1 e8 0a             	shr    $0xa,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106aab:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
  return &pgtab[PTX(va)];
80106ab1:	25 fc 0f 00 00       	and    $0xffc,%eax
80106ab6:	8d 8c 01 00 00 00 80 	lea    -0x80000000(%ecx,%eax,1),%ecx
    if((pte = walkpgdir(pgdir, addr+i, 0)) == 0)
80106abd:	85 c9                	test   %ecx,%ecx
80106abf:	74 d4                	je     80106a95 <loaduvm+0x35>
    if(sz - i < PGSIZE)
80106ac1:	89 fb                	mov    %edi,%ebx
80106ac3:	b8 00 10 00 00       	mov    $0x1000,%eax
80106ac8:	29 f3                	sub    %esi,%ebx
80106aca:	39 c3                	cmp    %eax,%ebx
80106acc:	0f 47 d8             	cmova  %eax,%ebx
    if(readi(ip, P2V(pa), offset+i, n) != n)
80106acf:	53                   	push   %ebx
80106ad0:	8b 45 14             	mov    0x14(%ebp),%eax
80106ad3:	01 f0                	add    %esi,%eax
80106ad5:	50                   	push   %eax
    pa = PTE_ADDR(*pte);
80106ad6:	8b 01                	mov    (%ecx),%eax
80106ad8:	25 00 f0 ff ff       	and    $0xfffff000,%eax
    if(readi(ip, P2V(pa), offset+i, n) != n)
80106add:	05 00 00 00 80       	add    $0x80000000,%eax
80106ae2:	50                   	push   %eax
80106ae3:	ff 75 10             	push   0x10(%ebp)
80106ae6:	e8 75 af ff ff       	call   80101a60 <readi>
80106aeb:	83 c4 10             	add    $0x10,%esp
80106aee:	39 d8                	cmp    %ebx,%eax
80106af0:	75 1e                	jne    80106b10 <loaduvm+0xb0>
  for(i = 0; i < sz; i += PGSIZE){
80106af2:	81 c6 00 10 00 00    	add    $0x1000,%esi
80106af8:	39 fe                	cmp    %edi,%esi
80106afa:	72 84                	jb     80106a80 <loaduvm+0x20>
}
80106afc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80106aff:	31 c0                	xor    %eax,%eax
}
80106b01:	5b                   	pop    %ebx
80106b02:	5e                   	pop    %esi
80106b03:	5f                   	pop    %edi
80106b04:	5d                   	pop    %ebp
80106b05:	c3                   	ret
80106b06:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106b0d:	00 
80106b0e:	66 90                	xchg   %ax,%ax
80106b10:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
80106b13:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80106b18:	5b                   	pop    %ebx
80106b19:	5e                   	pop    %esi
80106b1a:	5f                   	pop    %edi
80106b1b:	5d                   	pop    %ebp
80106b1c:	c3                   	ret
    panic("loaduvm: addr must be page aligned");
80106b1d:	83 ec 0c             	sub    $0xc,%esp
80106b20:	68 bc 75 10 80       	push   $0x801075bc
80106b25:	e8 36 98 ff ff       	call   80100360 <panic>
80106b2a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80106b30 <allocuvm>:
{
80106b30:	55                   	push   %ebp
80106b31:	89 e5                	mov    %esp,%ebp
80106b33:	57                   	push   %edi
80106b34:	56                   	push   %esi
80106b35:	53                   	push   %ebx
80106b36:	83 ec 1c             	sub    $0x1c,%esp
80106b39:	8b 75 10             	mov    0x10(%ebp),%esi
  if(newsz >= KERNBASE)
80106b3c:	85 f6                	test   %esi,%esi
80106b3e:	0f 88 98 00 00 00    	js     80106bdc <allocuvm+0xac>
80106b44:	89 f2                	mov    %esi,%edx
  if(newsz < oldsz)
80106b46:	3b 75 0c             	cmp    0xc(%ebp),%esi
80106b49:	0f 82 a1 00 00 00    	jb     80106bf0 <allocuvm+0xc0>
  a = PGROUNDUP(oldsz);
80106b4f:	8b 45 0c             	mov    0xc(%ebp),%eax
80106b52:	05 ff 0f 00 00       	add    $0xfff,%eax
80106b57:	25 00 f0 ff ff       	and    $0xfffff000,%eax
80106b5c:	89 c7                	mov    %eax,%edi
  for(; a < newsz; a += PGSIZE){
80106b5e:	39 f0                	cmp    %esi,%eax
80106b60:	0f 83 8d 00 00 00    	jae    80106bf3 <allocuvm+0xc3>
80106b66:	89 75 e4             	mov    %esi,-0x1c(%ebp)
80106b69:	eb 44                	jmp    80106baf <allocuvm+0x7f>
80106b6b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    memset(mem, 0, PGSIZE);
80106b70:	83 ec 04             	sub    $0x4,%esp
80106b73:	68 00 10 00 00       	push   $0x1000
80106b78:	6a 00                	push   $0x0
80106b7a:	50                   	push   %eax
80106b7b:	e8 60 d9 ff ff       	call   801044e0 <memset>
    if(mappages(pgdir, (char*)a, PGSIZE, V2P(mem), PTE_W|PTE_U) < 0){
80106b80:	58                   	pop    %eax
80106b81:	8d 83 00 00 00 80    	lea    -0x80000000(%ebx),%eax
80106b87:	5a                   	pop    %edx
80106b88:	6a 06                	push   $0x6
80106b8a:	b9 00 10 00 00       	mov    $0x1000,%ecx
80106b8f:	89 fa                	mov    %edi,%edx
80106b91:	50                   	push   %eax
80106b92:	8b 45 08             	mov    0x8(%ebp),%eax
80106b95:	e8 36 fb ff ff       	call   801066d0 <mappages>
80106b9a:	83 c4 10             	add    $0x10,%esp
80106b9d:	85 c0                	test   %eax,%eax
80106b9f:	78 5f                	js     80106c00 <allocuvm+0xd0>
  for(; a < newsz; a += PGSIZE){
80106ba1:	81 c7 00 10 00 00    	add    $0x1000,%edi
80106ba7:	39 f7                	cmp    %esi,%edi
80106ba9:	0f 83 89 00 00 00    	jae    80106c38 <allocuvm+0x108>
    mem = kalloc();
80106baf:	e8 3c ba ff ff       	call   801025f0 <kalloc>
80106bb4:	89 c3                	mov    %eax,%ebx
    if(mem == 0){
80106bb6:	85 c0                	test   %eax,%eax
80106bb8:	75 b6                	jne    80106b70 <allocuvm+0x40>
      cprintf("allocuvm out of memory\n");
80106bba:	83 ec 0c             	sub    $0xc,%esp
80106bbd:	68 cb 73 10 80       	push   $0x801073cb
80106bc2:	e8 c9 9a ff ff       	call   80100690 <cprintf>
  if(newsz >= oldsz)
80106bc7:	83 c4 10             	add    $0x10,%esp
80106bca:	3b 75 0c             	cmp    0xc(%ebp),%esi
80106bcd:	74 0d                	je     80106bdc <allocuvm+0xac>
80106bcf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80106bd2:	8b 45 08             	mov    0x8(%ebp),%eax
80106bd5:	89 f2                	mov    %esi,%edx
80106bd7:	e8 44 fa ff ff       	call   80106620 <deallocuvm.part.0>
    return 0;
80106bdc:	31 d2                	xor    %edx,%edx
}
80106bde:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106be1:	89 d0                	mov    %edx,%eax
80106be3:	5b                   	pop    %ebx
80106be4:	5e                   	pop    %esi
80106be5:	5f                   	pop    %edi
80106be6:	5d                   	pop    %ebp
80106be7:	c3                   	ret
80106be8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106bef:	00 
    return oldsz;
80106bf0:	8b 55 0c             	mov    0xc(%ebp),%edx
}
80106bf3:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106bf6:	89 d0                	mov    %edx,%eax
80106bf8:	5b                   	pop    %ebx
80106bf9:	5e                   	pop    %esi
80106bfa:	5f                   	pop    %edi
80106bfb:	5d                   	pop    %ebp
80106bfc:	c3                   	ret
80106bfd:	8d 76 00             	lea    0x0(%esi),%esi
      cprintf("allocuvm out of memory (2)\n");
80106c00:	83 ec 0c             	sub    $0xc,%esp
80106c03:	68 e3 73 10 80       	push   $0x801073e3
80106c08:	e8 83 9a ff ff       	call   80100690 <cprintf>
  if(newsz >= oldsz)
80106c0d:	83 c4 10             	add    $0x10,%esp
80106c10:	3b 75 0c             	cmp    0xc(%ebp),%esi
80106c13:	74 0d                	je     80106c22 <allocuvm+0xf2>
80106c15:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80106c18:	8b 45 08             	mov    0x8(%ebp),%eax
80106c1b:	89 f2                	mov    %esi,%edx
80106c1d:	e8 fe f9 ff ff       	call   80106620 <deallocuvm.part.0>
      kfree(mem);
80106c22:	83 ec 0c             	sub    $0xc,%esp
80106c25:	53                   	push   %ebx
80106c26:	e8 05 b8 ff ff       	call   80102430 <kfree>
      return 0;
80106c2b:	83 c4 10             	add    $0x10,%esp
    return 0;
80106c2e:	31 d2                	xor    %edx,%edx
80106c30:	eb ac                	jmp    80106bde <allocuvm+0xae>
80106c32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
80106c38:	8b 55 e4             	mov    -0x1c(%ebp),%edx
}
80106c3b:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106c3e:	5b                   	pop    %ebx
80106c3f:	5e                   	pop    %esi
80106c40:	89 d0                	mov    %edx,%eax
80106c42:	5f                   	pop    %edi
80106c43:	5d                   	pop    %ebp
80106c44:	c3                   	ret
80106c45:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106c4c:	00 
80106c4d:	8d 76 00             	lea    0x0(%esi),%esi

80106c50 <deallocuvm>:
{
80106c50:	55                   	push   %ebp
80106c51:	89 e5                	mov    %esp,%ebp
80106c53:	8b 55 0c             	mov    0xc(%ebp),%edx
80106c56:	8b 4d 10             	mov    0x10(%ebp),%ecx
80106c59:	8b 45 08             	mov    0x8(%ebp),%eax
  if(newsz >= oldsz)
80106c5c:	39 d1                	cmp    %edx,%ecx
80106c5e:	73 10                	jae    80106c70 <deallocuvm+0x20>
}
80106c60:	5d                   	pop    %ebp
80106c61:	e9 ba f9 ff ff       	jmp    80106620 <deallocuvm.part.0>
80106c66:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106c6d:	00 
80106c6e:	66 90                	xchg   %ax,%ax
80106c70:	89 d0                	mov    %edx,%eax
80106c72:	5d                   	pop    %ebp
80106c73:	c3                   	ret
80106c74:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106c7b:	00 
80106c7c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

80106c80 <freevm>:

// Free a page table and all the physical memory pages
// in the user part.
void
freevm(pde_t *pgdir)
{
80106c80:	55                   	push   %ebp
80106c81:	89 e5                	mov    %esp,%ebp
80106c83:	57                   	push   %edi
80106c84:	56                   	push   %esi
80106c85:	53                   	push   %ebx
80106c86:	83 ec 0c             	sub    $0xc,%esp
80106c89:	8b 75 08             	mov    0x8(%ebp),%esi
  uint i;

  if(pgdir == 0)
80106c8c:	85 f6                	test   %esi,%esi
80106c8e:	74 59                	je     80106ce9 <freevm+0x69>
  if(newsz >= oldsz)
80106c90:	31 c9                	xor    %ecx,%ecx
80106c92:	ba 00 00 00 80       	mov    $0x80000000,%edx
80106c97:	89 f0                	mov    %esi,%eax
80106c99:	89 f3                	mov    %esi,%ebx
80106c9b:	e8 80 f9 ff ff       	call   80106620 <deallocuvm.part.0>
    panic("freevm: no pgdir");
  deallocuvm(pgdir, KERNBASE, 0);
  for(i = 0; i < NPDENTRIES; i++){
80106ca0:	8d be 00 10 00 00    	lea    0x1000(%esi),%edi
80106ca6:	eb 0f                	jmp    80106cb7 <freevm+0x37>
80106ca8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106caf:	00 
80106cb0:	83 c3 04             	add    $0x4,%ebx
80106cb3:	39 fb                	cmp    %edi,%ebx
80106cb5:	74 23                	je     80106cda <freevm+0x5a>
    if(pgdir[i] & PTE_P){
80106cb7:	8b 03                	mov    (%ebx),%eax
80106cb9:	a8 01                	test   $0x1,%al
80106cbb:	74 f3                	je     80106cb0 <freevm+0x30>
      char * v = P2V(PTE_ADDR(pgdir[i]));
80106cbd:	25 00 f0 ff ff       	and    $0xfffff000,%eax
      kfree(v);
80106cc2:	83 ec 0c             	sub    $0xc,%esp
  for(i = 0; i < NPDENTRIES; i++){
80106cc5:	83 c3 04             	add    $0x4,%ebx
      char * v = P2V(PTE_ADDR(pgdir[i]));
80106cc8:	05 00 00 00 80       	add    $0x80000000,%eax
      kfree(v);
80106ccd:	50                   	push   %eax
80106cce:	e8 5d b7 ff ff       	call   80102430 <kfree>
80106cd3:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < NPDENTRIES; i++){
80106cd6:	39 fb                	cmp    %edi,%ebx
80106cd8:	75 dd                	jne    80106cb7 <freevm+0x37>
    }
  }
  kfree((char*)pgdir);
80106cda:	89 75 08             	mov    %esi,0x8(%ebp)
}
80106cdd:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106ce0:	5b                   	pop    %ebx
80106ce1:	5e                   	pop    %esi
80106ce2:	5f                   	pop    %edi
80106ce3:	5d                   	pop    %ebp
  kfree((char*)pgdir);
80106ce4:	e9 47 b7 ff ff       	jmp    80102430 <kfree>
    panic("freevm: no pgdir");
80106ce9:	83 ec 0c             	sub    $0xc,%esp
80106cec:	68 ff 73 10 80       	push   $0x801073ff
80106cf1:	e8 6a 96 ff ff       	call   80100360 <panic>
80106cf6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106cfd:	00 
80106cfe:	66 90                	xchg   %ax,%ax

80106d00 <clearpteu>:

// Clear PTE_U on a page. Used to create an inaccessible
// page beneath the user stack.
void
clearpteu(pde_t *pgdir, char *uva)
{
80106d00:	55                   	push   %ebp
80106d01:	89 e5                	mov    %esp,%ebp
80106d03:	83 ec 08             	sub    $0x8,%esp
80106d06:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
80106d09:	8b 55 08             	mov    0x8(%ebp),%edx
  pde = &pgdir[PDX(va)];
80106d0c:	89 c1                	mov    %eax,%ecx
80106d0e:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
80106d11:	8b 14 8a             	mov    (%edx,%ecx,4),%edx
80106d14:	f6 c2 01             	test   $0x1,%dl
80106d17:	75 17                	jne    80106d30 <clearpteu+0x30>
  pte_t *pte;

  pte = walkpgdir(pgdir, uva, 0);
  if(pte == 0)
    panic("clearpteu");
80106d19:	83 ec 0c             	sub    $0xc,%esp
80106d1c:	68 10 74 10 80       	push   $0x80107410
80106d21:	e8 3a 96 ff ff       	call   80100360 <panic>
80106d26:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106d2d:	00 
80106d2e:	66 90                	xchg   %ax,%ax
  return &pgtab[PTX(va)];
80106d30:	c1 e8 0a             	shr    $0xa,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106d33:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
  return &pgtab[PTX(va)];
80106d39:	25 fc 0f 00 00       	and    $0xffc,%eax
80106d3e:	8d 84 02 00 00 00 80 	lea    -0x80000000(%edx,%eax,1),%eax
  if(pte == 0)
80106d45:	85 c0                	test   %eax,%eax
80106d47:	74 d0                	je     80106d19 <clearpteu+0x19>
  *pte &= ~PTE_U;
80106d49:	83 20 fb             	andl   $0xfffffffb,(%eax)
}
80106d4c:	c9                   	leave
80106d4d:	c3                   	ret
80106d4e:	66 90                	xchg   %ax,%ax

80106d50 <copyuvm>:

// Given a parent process's page table, create a copy
// of it for a child.
pde_t*
copyuvm(pde_t *pgdir, uint sz)
{
80106d50:	55                   	push   %ebp
80106d51:	89 e5                	mov    %esp,%ebp
80106d53:	57                   	push   %edi
80106d54:	56                   	push   %esi
80106d55:	53                   	push   %ebx
80106d56:	83 ec 1c             	sub    $0x1c,%esp
  pde_t *d;
  pte_t *pte;
  uint pa, i, flags;
  char *mem;

  if((d = setupkvm()) == 0)
80106d59:	e8 42 fb ff ff       	call   801068a0 <setupkvm>
80106d5e:	89 45 e0             	mov    %eax,-0x20(%ebp)
80106d61:	85 c0                	test   %eax,%eax
80106d63:	0f 84 dd 00 00 00    	je     80106e46 <copyuvm+0xf6>
    return 0;
  for(i = 0; i < sz; i += PGSIZE){
80106d69:	8b 4d 0c             	mov    0xc(%ebp),%ecx
80106d6c:	85 c9                	test   %ecx,%ecx
80106d6e:	0f 84 b3 00 00 00    	je     80106e27 <copyuvm+0xd7>
80106d74:	31 f6                	xor    %esi,%esi
80106d76:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106d7d:	00 
80106d7e:	66 90                	xchg   %ax,%ax
  if(*pde & PTE_P){
80106d80:	8b 4d 08             	mov    0x8(%ebp),%ecx
  pde = &pgdir[PDX(va)];
80106d83:	89 f0                	mov    %esi,%eax
80106d85:	c1 e8 16             	shr    $0x16,%eax
  if(*pde & PTE_P){
80106d88:	8b 04 81             	mov    (%ecx,%eax,4),%eax
80106d8b:	a8 01                	test   $0x1,%al
80106d8d:	75 11                	jne    80106da0 <copyuvm+0x50>
    if((pte = walkpgdir(pgdir, (void *) i, 0)) == 0)
      panic("copyuvm: pte should exist");
80106d8f:	83 ec 0c             	sub    $0xc,%esp
80106d92:	68 1a 74 10 80       	push   $0x8010741a
80106d97:	e8 c4 95 ff ff       	call   80100360 <panic>
80106d9c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  return &pgtab[PTX(va)];
80106da0:	89 f2                	mov    %esi,%edx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106da2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  return &pgtab[PTX(va)];
80106da7:	c1 ea 0a             	shr    $0xa,%edx
80106daa:	81 e2 fc 0f 00 00    	and    $0xffc,%edx
80106db0:	8d 84 10 00 00 00 80 	lea    -0x80000000(%eax,%edx,1),%eax
    if((pte = walkpgdir(pgdir, (void *) i, 0)) == 0)
80106db7:	85 c0                	test   %eax,%eax
80106db9:	74 d4                	je     80106d8f <copyuvm+0x3f>
    if(!(*pte & PTE_P))
80106dbb:	8b 18                	mov    (%eax),%ebx
80106dbd:	f6 c3 01             	test   $0x1,%bl
80106dc0:	0f 84 92 00 00 00    	je     80106e58 <copyuvm+0x108>
      panic("copyuvm: page not present");
    pa = PTE_ADDR(*pte);
80106dc6:	89 df                	mov    %ebx,%edi
    flags = PTE_FLAGS(*pte);
80106dc8:	81 e3 ff 0f 00 00    	and    $0xfff,%ebx
    pa = PTE_ADDR(*pte);
80106dce:	81 e7 00 f0 ff ff    	and    $0xfffff000,%edi
    if((mem = kalloc()) == 0)
80106dd4:	e8 17 b8 ff ff       	call   801025f0 <kalloc>
80106dd9:	85 c0                	test   %eax,%eax
80106ddb:	74 5b                	je     80106e38 <copyuvm+0xe8>
      goto bad;
    memmove(mem, (char*)P2V(pa), PGSIZE);
80106ddd:	83 ec 04             	sub    $0x4,%esp
80106de0:	81 c7 00 00 00 80    	add    $0x80000000,%edi
80106de6:	68 00 10 00 00       	push   $0x1000
80106deb:	57                   	push   %edi
80106dec:	50                   	push   %eax
80106ded:	89 45 e4             	mov    %eax,-0x1c(%ebp)
80106df0:	e8 7b d7 ff ff       	call   80104570 <memmove>
    if(mappages(d, (void*)i, PGSIZE, V2P(mem), flags) < 0)
80106df5:	58                   	pop    %eax
80106df6:	5a                   	pop    %edx
80106df7:	53                   	push   %ebx
80106df8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
80106dfb:	b9 00 10 00 00       	mov    $0x1000,%ecx
80106e00:	81 c2 00 00 00 80    	add    $0x80000000,%edx
80106e06:	52                   	push   %edx
80106e07:	8b 45 e0             	mov    -0x20(%ebp),%eax
80106e0a:	89 f2                	mov    %esi,%edx
80106e0c:	e8 bf f8 ff ff       	call   801066d0 <mappages>
80106e11:	83 c4 10             	add    $0x10,%esp
80106e14:	85 c0                	test   %eax,%eax
80106e16:	78 20                	js     80106e38 <copyuvm+0xe8>
  for(i = 0; i < sz; i += PGSIZE){
80106e18:	81 c6 00 10 00 00    	add    $0x1000,%esi
80106e1e:	3b 75 0c             	cmp    0xc(%ebp),%esi
80106e21:	0f 82 59 ff ff ff    	jb     80106d80 <copyuvm+0x30>
  return d;

bad:
  freevm(d);
  return 0;
}
80106e27:	8b 45 e0             	mov    -0x20(%ebp),%eax
80106e2a:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106e2d:	5b                   	pop    %ebx
80106e2e:	5e                   	pop    %esi
80106e2f:	5f                   	pop    %edi
80106e30:	5d                   	pop    %ebp
80106e31:	c3                   	ret
80106e32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  freevm(d);
80106e38:	83 ec 0c             	sub    $0xc,%esp
80106e3b:	ff 75 e0             	push   -0x20(%ebp)
80106e3e:	e8 3d fe ff ff       	call   80106c80 <freevm>
  return 0;
80106e43:	83 c4 10             	add    $0x10,%esp
    return 0;
80106e46:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
}
80106e4d:	8b 45 e0             	mov    -0x20(%ebp),%eax
80106e50:	8d 65 f4             	lea    -0xc(%ebp),%esp
80106e53:	5b                   	pop    %ebx
80106e54:	5e                   	pop    %esi
80106e55:	5f                   	pop    %edi
80106e56:	5d                   	pop    %ebp
80106e57:	c3                   	ret
      panic("copyuvm: page not present");
80106e58:	83 ec 0c             	sub    $0xc,%esp
80106e5b:	68 34 74 10 80       	push   $0x80107434
80106e60:	e8 fb 94 ff ff       	call   80100360 <panic>
80106e65:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
80106e6c:	00 
80106e6d:	8d 76 00             	lea    0x0(%esi),%esi

80106e70 <uva2ka>:

//PAGEBREAK!
// Map user virtual address to kernel address.
char*
uva2ka(pde_t *pgdir, char *uva)
{
80106e70:	55                   	push   %ebp
80106e71:	89 e5                	mov    %esp,%ebp
80106e73:	8b 45 0c             	mov    0xc(%ebp),%eax
  if(*pde & PTE_P){
80106e76:	8b 55 08             	mov    0x8(%ebp),%edx
  pde = &pgdir[PDX(va)];
80106e79:	89 c1                	mov    %eax,%ecx
80106e7b:	c1 e9 16             	shr    $0x16,%ecx
  if(*pde & PTE_P){
80106e7e:	8b 14 8a             	mov    (%edx,%ecx,4),%edx
80106e81:	f6 c2 01             	test   $0x1,%dl
80106e84:	0f 84 f8 00 00 00    	je     80106f82 <uva2ka.cold>
  return &pgtab[PTX(va)];
80106e8a:	c1 e8 0c             	shr    $0xc,%eax
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106e8d:	81 e2 00 f0 ff ff    	and    $0xfffff000,%edx
  if((*pte & PTE_P) == 0)
    return 0;
  if((*pte & PTE_U) == 0)
    return 0;
  return (char*)P2V(PTE_ADDR(*pte));
}
80106e93:	5d                   	pop    %ebp
  return &pgtab[PTX(va)];
80106e94:	25 ff 03 00 00       	and    $0x3ff,%eax
  if((*pte & PTE_P) == 0)
80106e99:	8b 94 82 00 00 00 80 	mov    -0x80000000(%edx,%eax,4),%edx
  return (char*)P2V(PTE_ADDR(*pte));
80106ea0:	89 d0                	mov    %edx,%eax
80106ea2:	f7 d2                	not    %edx
80106ea4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
80106ea9:	05 00 00 00 80       	add    $0x80000000,%eax
80106eae:	83 e2 05             	and    $0x5,%edx
80106eb1:	ba 00 00 00 00       	mov    $0x0,%edx
80106eb6:	0f 45 c2             	cmovne %edx,%eax
}
80106eb9:	c3                   	ret
80106eba:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

80106ec0 <copyout>:
// Copy len bytes from p to user address va in page table pgdir.
// Most useful when pgdir is not the current page table.
// uva2ka ensures this only works for PTE_U pages.
int
copyout(pde_t *pgdir, uint va, void *p, uint len)
{
80106ec0:	55                   	push   %ebp
80106ec1:	89 e5                	mov    %esp,%ebp
80106ec3:	57                   	push   %edi
80106ec4:	56                   	push   %esi
80106ec5:	53                   	push   %ebx
80106ec6:	83 ec 0c             	sub    $0xc,%esp
80106ec9:	8b 75 14             	mov    0x14(%ebp),%esi
80106ecc:	8b 45 0c             	mov    0xc(%ebp),%eax
80106ecf:	8b 55 10             	mov    0x10(%ebp),%edx
  char *buf, *pa0;
  uint n, va0;

  buf = (char*)p;
  while(len > 0){
80106ed2:	85 f6                	test   %esi,%esi
80106ed4:	75 51                	jne    80106f27 <copyout+0x67>
80106ed6:	e9 9d 00 00 00       	jmp    80106f78 <copyout+0xb8>
80106edb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  return (char*)P2V(PTE_ADDR(*pte));
80106ee0:	81 e3 00 f0 ff ff    	and    $0xfffff000,%ebx
80106ee6:	8d 8b 00 00 00 80    	lea    -0x80000000(%ebx),%ecx
    va0 = (uint)PGROUNDDOWN(va);
    pa0 = uva2ka(pgdir, (char*)va0);
    if(pa0 == 0)
80106eec:	81 fb 00 00 00 80    	cmp    $0x80000000,%ebx
80106ef2:	74 74                	je     80106f68 <copyout+0xa8>
      return -1;
    n = PGSIZE - (va - va0);
80106ef4:	89 fb                	mov    %edi,%ebx
80106ef6:	29 c3                	sub    %eax,%ebx
80106ef8:	81 c3 00 10 00 00    	add    $0x1000,%ebx
    if(n > len)
80106efe:	39 f3                	cmp    %esi,%ebx
80106f00:	0f 47 de             	cmova  %esi,%ebx
      n = len;
    memmove(pa0 + (va - va0), buf, n);
80106f03:	29 f8                	sub    %edi,%eax
80106f05:	83 ec 04             	sub    $0x4,%esp
80106f08:	01 c1                	add    %eax,%ecx
80106f0a:	53                   	push   %ebx
80106f0b:	52                   	push   %edx
80106f0c:	89 55 10             	mov    %edx,0x10(%ebp)
80106f0f:	51                   	push   %ecx
80106f10:	e8 5b d6 ff ff       	call   80104570 <memmove>
    len -= n;
    buf += n;
80106f15:	8b 55 10             	mov    0x10(%ebp),%edx
    va = va0 + PGSIZE;
80106f18:	8d 87 00 10 00 00    	lea    0x1000(%edi),%eax
  while(len > 0){
80106f1e:	83 c4 10             	add    $0x10,%esp
    buf += n;
80106f21:	01 da                	add    %ebx,%edx
  while(len > 0){
80106f23:	29 de                	sub    %ebx,%esi
80106f25:	74 51                	je     80106f78 <copyout+0xb8>
  if(*pde & PTE_P){
80106f27:	8b 5d 08             	mov    0x8(%ebp),%ebx
  pde = &pgdir[PDX(va)];
80106f2a:	89 c1                	mov    %eax,%ecx
    va0 = (uint)PGROUNDDOWN(va);
80106f2c:	89 c7                	mov    %eax,%edi
  pde = &pgdir[PDX(va)];
80106f2e:	c1 e9 16             	shr    $0x16,%ecx
    va0 = (uint)PGROUNDDOWN(va);
80106f31:	81 e7 00 f0 ff ff    	and    $0xfffff000,%edi
  if(*pde & PTE_P){
80106f37:	8b 0c 8b             	mov    (%ebx,%ecx,4),%ecx
80106f3a:	f6 c1 01             	test   $0x1,%cl
80106f3d:	0f 84 46 00 00 00    	je     80106f89 <copyout.cold>
  return &pgtab[PTX(va)];
80106f43:	89 fb                	mov    %edi,%ebx
    pgtab = (pte_t*)P2V(PTE_ADDR(*pde));
80106f45:	81 e1 00 f0 ff ff    	and    $0xfffff000,%ecx
  return &pgtab[PTX(va)];
80106f4b:	c1 eb 0c             	shr    $0xc,%ebx
80106f4e:	81 e3 ff 03 00 00    	and    $0x3ff,%ebx
  if((*pte & PTE_P) == 0)
80106f54:	8b 9c 99 00 00 00 80 	mov    -0x80000000(%ecx,%ebx,4),%ebx
  if((*pte & PTE_U) == 0)
80106f5b:	89 d9                	mov    %ebx,%ecx
80106f5d:	f7 d1                	not    %ecx
80106f5f:	83 e1 05             	and    $0x5,%ecx
80106f62:	0f 84 78 ff ff ff    	je     80106ee0 <copyout+0x20>
  }
  return 0;
}
80106f68:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return -1;
80106f6b:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
}
80106f70:	5b                   	pop    %ebx
80106f71:	5e                   	pop    %esi
80106f72:	5f                   	pop    %edi
80106f73:	5d                   	pop    %ebp
80106f74:	c3                   	ret
80106f75:	8d 76 00             	lea    0x0(%esi),%esi
80106f78:	8d 65 f4             	lea    -0xc(%ebp),%esp
  return 0;
80106f7b:	31 c0                	xor    %eax,%eax
}
80106f7d:	5b                   	pop    %ebx
80106f7e:	5e                   	pop    %esi
80106f7f:	5f                   	pop    %edi
80106f80:	5d                   	pop    %ebp
80106f81:	c3                   	ret

80106f82 <uva2ka.cold>:
  if((*pte & PTE_P) == 0)
80106f82:	a1 00 00 00 00       	mov    0x0,%eax
80106f87:	0f 0b                	ud2

80106f89 <copyout.cold>:
80106f89:	a1 00 00 00 00       	mov    0x0,%eax
80106f8e:	0f 0b                	ud2
