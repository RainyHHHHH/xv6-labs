
_usertests:     file format elf32-i386


Disassembly of section .text:

00000000 <main>:
  return randstate;
}

int
main(int argc, char *argv[])
{
       0:	8d 4c 24 04          	lea    0x4(%esp),%ecx
       4:	83 e4 f0             	and    $0xfffffff0,%esp
       7:	ff 71 fc             	push   -0x4(%ecx)
       a:	55                   	push   %ebp
       b:	89 e5                	mov    %esp,%ebp
       d:	51                   	push   %ecx
       e:	83 ec 0c             	sub    $0xc,%esp
  printf(1, "usertests starting\n");
      11:	68 73 4c 00 00       	push   $0x4c73
      16:	6a 01                	push   $0x1
      18:	e8 83 39 00 00       	call   39a0 <printf>

  if(open("usertests.ran", 0) >= 0){
      1d:	59                   	pop    %ecx
      1e:	58                   	pop    %eax
      1f:	6a 00                	push   $0x0
      21:	68 87 4c 00 00       	push   $0x4c87
      26:	e8 68 38 00 00       	call   3893 <open>
      2b:	83 c4 10             	add    $0x10,%esp
      2e:	85 c0                	test   %eax,%eax
      30:	78 13                	js     45 <main+0x45>
    printf(1, "already ran user tests -- rebuild fs.img\n");
      32:	52                   	push   %edx
      33:	52                   	push   %edx
      34:	68 fc 53 00 00       	push   $0x53fc
      39:	6a 01                	push   $0x1
      3b:	e8 60 39 00 00       	call   39a0 <printf>
    exit();
      40:	e8 0e 38 00 00       	call   3853 <exit>
  }
  close(open("usertests.ran", O_CREATE));
      45:	50                   	push   %eax
      46:	50                   	push   %eax
      47:	68 00 02 00 00       	push   $0x200
      4c:	68 87 4c 00 00       	push   $0x4c87
      51:	e8 3d 38 00 00       	call   3893 <open>
      56:	89 04 24             	mov    %eax,(%esp)
      59:	e8 1d 38 00 00       	call   387b <close>

  createdelete();
      5e:	e8 bd 11 00 00       	call   1220 <createdelete>
  linkunlink();
      63:	e8 58 1a 00 00       	call   1ac0 <linkunlink>
  concreate();
      68:	e8 53 17 00 00       	call   17c0 <concreate>
  fourfiles();
      6d:	e8 ae 0f 00 00       	call   1020 <fourfiles>
  sharedfd();
      72:	e8 e9 0d 00 00       	call   e60 <sharedfd>

  bigargtest();
      77:	e8 14 32 00 00       	call   3290 <bigargtest>
  bigwrite();
      7c:	e8 5f 23 00 00       	call   23e0 <bigwrite>
  bigargtest();
      81:	e8 0a 32 00 00       	call   3290 <bigargtest>
  bsstest();
      86:	e8 95 31 00 00       	call   3220 <bsstest>
  sbrktest();
      8b:	e8 90 2c 00 00       	call   2d20 <sbrktest>
  validatetest();
      90:	e8 db 30 00 00       	call   3170 <validatetest>

  opentest();
      95:	e8 56 03 00 00       	call   3f0 <opentest>
  writetest();
      9a:	e8 e1 03 00 00       	call   480 <writetest>
  writetest1();
      9f:	e8 bc 05 00 00       	call   660 <writetest1>
  createtest();
      a4:	e8 87 07 00 00       	call   830 <createtest>

  openiputtest();
      a9:	e8 42 02 00 00       	call   2f0 <openiputtest>
  exitiputtest();
      ae:	e8 3d 01 00 00       	call   1f0 <exitiputtest>
  iputtest();
      b3:	e8 58 00 00 00       	call   110 <iputtest>

  mem();
      b8:	e8 d3 0c 00 00       	call   d90 <mem>
  pipe1();
      bd:	e8 4e 09 00 00       	call   a10 <pipe1>
  preempt();
      c2:	e8 e9 0a 00 00       	call   bb0 <preempt>
  exitwait();
      c7:	e8 44 0c 00 00       	call   d10 <exitwait>

  rmdot();
      cc:	e8 ff 26 00 00       	call   27d0 <rmdot>
  fourteen();
      d1:	e8 ba 25 00 00       	call   2690 <fourteen>
  bigfile();
      d6:	e8 e5 23 00 00       	call   24c0 <bigfile>
  subdir();
      db:	e8 20 1c 00 00       	call   1d00 <subdir>
  linktest();
      e0:	e8 cb 14 00 00       	call   15b0 <linktest>
  unlinkread();
      e5:	e8 36 13 00 00       	call   1420 <unlinkread>
  dirfile();
      ea:	e8 61 28 00 00       	call   2950 <dirfile>
  iref();
      ef:	e8 5c 2a 00 00       	call   2b50 <iref>
  forktest();
      f4:	e8 77 2b 00 00       	call   2c70 <forktest>
  bigdir(); // slow
      f9:	e8 d2 1a 00 00       	call   1bd0 <bigdir>

  uio();
      fe:	e8 7d 34 00 00       	call   3580 <uio>

  exectest();
     103:	e8 b8 08 00 00       	call   9c0 <exectest>

  exit();
     108:	e8 46 37 00 00       	call   3853 <exit>
     10d:	66 90                	xchg   %ax,%ax
     10f:	90                   	nop

00000110 <iputtest>:
{
     110:	55                   	push   %ebp
     111:	89 e5                	mov    %esp,%ebp
     113:	83 ec 10             	sub    $0x10,%esp
  printf(stdout, "iput test\n");
     116:	68 3c 3d 00 00       	push   $0x3d3c
     11b:	ff 35 40 5d 00 00    	push   0x5d40
     121:	e8 7a 38 00 00       	call   39a0 <printf>
  if(mkdir("iputdir") < 0){
     126:	c7 04 24 cf 3c 00 00 	movl   $0x3ccf,(%esp)
     12d:	e8 89 37 00 00       	call   38bb <mkdir>
     132:	83 c4 10             	add    $0x10,%esp
     135:	85 c0                	test   %eax,%eax
     137:	78 58                	js     191 <iputtest+0x81>
  if(chdir("iputdir") < 0){
     139:	83 ec 0c             	sub    $0xc,%esp
     13c:	68 cf 3c 00 00       	push   $0x3ccf
     141:	e8 7d 37 00 00       	call   38c3 <chdir>
     146:	83 c4 10             	add    $0x10,%esp
     149:	85 c0                	test   %eax,%eax
     14b:	0f 88 85 00 00 00    	js     1d6 <iputtest+0xc6>
  if(unlink("../iputdir") < 0){
     151:	83 ec 0c             	sub    $0xc,%esp
     154:	68 cc 3c 00 00       	push   $0x3ccc
     159:	e8 45 37 00 00       	call   38a3 <unlink>
     15e:	83 c4 10             	add    $0x10,%esp
     161:	85 c0                	test   %eax,%eax
     163:	78 5a                	js     1bf <iputtest+0xaf>
  if(chdir("/") < 0){
     165:	83 ec 0c             	sub    $0xc,%esp
     168:	68 f1 3c 00 00       	push   $0x3cf1
     16d:	e8 51 37 00 00       	call   38c3 <chdir>
     172:	83 c4 10             	add    $0x10,%esp
     175:	85 c0                	test   %eax,%eax
     177:	78 2f                	js     1a8 <iputtest+0x98>
  printf(stdout, "iput test ok\n");
     179:	83 ec 08             	sub    $0x8,%esp
     17c:	68 74 3d 00 00       	push   $0x3d74
     181:	ff 35 40 5d 00 00    	push   0x5d40
     187:	e8 14 38 00 00       	call   39a0 <printf>
}
     18c:	83 c4 10             	add    $0x10,%esp
     18f:	c9                   	leave
     190:	c3                   	ret
    printf(stdout, "mkdir failed\n");
     191:	50                   	push   %eax
     192:	50                   	push   %eax
     193:	68 a8 3c 00 00       	push   $0x3ca8
     198:	ff 35 40 5d 00 00    	push   0x5d40
     19e:	e8 fd 37 00 00       	call   39a0 <printf>
    exit();
     1a3:	e8 ab 36 00 00       	call   3853 <exit>
    printf(stdout, "chdir / failed\n");
     1a8:	50                   	push   %eax
     1a9:	50                   	push   %eax
     1aa:	68 f3 3c 00 00       	push   $0x3cf3
     1af:	ff 35 40 5d 00 00    	push   0x5d40
     1b5:	e8 e6 37 00 00       	call   39a0 <printf>
    exit();
     1ba:	e8 94 36 00 00       	call   3853 <exit>
    printf(stdout, "unlink ../iputdir failed\n");
     1bf:	52                   	push   %edx
     1c0:	52                   	push   %edx
     1c1:	68 d7 3c 00 00       	push   $0x3cd7
     1c6:	ff 35 40 5d 00 00    	push   0x5d40
     1cc:	e8 cf 37 00 00       	call   39a0 <printf>
    exit();
     1d1:	e8 7d 36 00 00       	call   3853 <exit>
    printf(stdout, "chdir iputdir failed\n");
     1d6:	51                   	push   %ecx
     1d7:	51                   	push   %ecx
     1d8:	68 b6 3c 00 00       	push   $0x3cb6
     1dd:	ff 35 40 5d 00 00    	push   0x5d40
     1e3:	e8 b8 37 00 00       	call   39a0 <printf>
    exit();
     1e8:	e8 66 36 00 00       	call   3853 <exit>
     1ed:	8d 76 00             	lea    0x0(%esi),%esi

000001f0 <exitiputtest>:
{
     1f0:	55                   	push   %ebp
     1f1:	89 e5                	mov    %esp,%ebp
     1f3:	83 ec 10             	sub    $0x10,%esp
  printf(stdout, "exitiput test\n");
     1f6:	68 03 3d 00 00       	push   $0x3d03
     1fb:	ff 35 40 5d 00 00    	push   0x5d40
     201:	e8 9a 37 00 00       	call   39a0 <printf>
  pid = fork();
     206:	e8 40 36 00 00       	call   384b <fork>
  if(pid < 0){
     20b:	83 c4 10             	add    $0x10,%esp
     20e:	85 c0                	test   %eax,%eax
     210:	0f 88 8a 00 00 00    	js     2a0 <exitiputtest+0xb0>
  if(pid == 0){
     216:	75 50                	jne    268 <exitiputtest+0x78>
    if(mkdir("iputdir") < 0){
     218:	83 ec 0c             	sub    $0xc,%esp
     21b:	68 cf 3c 00 00       	push   $0x3ccf
     220:	e8 96 36 00 00       	call   38bb <mkdir>
     225:	83 c4 10             	add    $0x10,%esp
     228:	85 c0                	test   %eax,%eax
     22a:	0f 88 87 00 00 00    	js     2b7 <exitiputtest+0xc7>
    if(chdir("iputdir") < 0){
     230:	83 ec 0c             	sub    $0xc,%esp
     233:	68 cf 3c 00 00       	push   $0x3ccf
     238:	e8 86 36 00 00       	call   38c3 <chdir>
     23d:	83 c4 10             	add    $0x10,%esp
     240:	85 c0                	test   %eax,%eax
     242:	0f 88 86 00 00 00    	js     2ce <exitiputtest+0xde>
    if(unlink("../iputdir") < 0){
     248:	83 ec 0c             	sub    $0xc,%esp
     24b:	68 cc 3c 00 00       	push   $0x3ccc
     250:	e8 4e 36 00 00       	call   38a3 <unlink>
     255:	83 c4 10             	add    $0x10,%esp
     258:	85 c0                	test   %eax,%eax
     25a:	78 2c                	js     288 <exitiputtest+0x98>
    exit();
     25c:	e8 f2 35 00 00       	call   3853 <exit>
     261:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  wait();
     268:	e8 ee 35 00 00       	call   385b <wait>
  printf(stdout, "exitiput test ok\n");
     26d:	83 ec 08             	sub    $0x8,%esp
     270:	68 26 3d 00 00       	push   $0x3d26
     275:	ff 35 40 5d 00 00    	push   0x5d40
     27b:	e8 20 37 00 00       	call   39a0 <printf>
}
     280:	83 c4 10             	add    $0x10,%esp
     283:	c9                   	leave
     284:	c3                   	ret
     285:	8d 76 00             	lea    0x0(%esi),%esi
      printf(stdout, "unlink ../iputdir failed\n");
     288:	83 ec 08             	sub    $0x8,%esp
     28b:	68 d7 3c 00 00       	push   $0x3cd7
     290:	ff 35 40 5d 00 00    	push   0x5d40
     296:	e8 05 37 00 00       	call   39a0 <printf>
      exit();
     29b:	e8 b3 35 00 00       	call   3853 <exit>
    printf(stdout, "fork failed\n");
     2a0:	51                   	push   %ecx
     2a1:	51                   	push   %ecx
     2a2:	68 e9 4b 00 00       	push   $0x4be9
     2a7:	ff 35 40 5d 00 00    	push   0x5d40
     2ad:	e8 ee 36 00 00       	call   39a0 <printf>
    exit();
     2b2:	e8 9c 35 00 00       	call   3853 <exit>
      printf(stdout, "mkdir failed\n");
     2b7:	52                   	push   %edx
     2b8:	52                   	push   %edx
     2b9:	68 a8 3c 00 00       	push   $0x3ca8
     2be:	ff 35 40 5d 00 00    	push   0x5d40
     2c4:	e8 d7 36 00 00       	call   39a0 <printf>
      exit();
     2c9:	e8 85 35 00 00       	call   3853 <exit>
      printf(stdout, "child chdir failed\n");
     2ce:	50                   	push   %eax
     2cf:	50                   	push   %eax
     2d0:	68 12 3d 00 00       	push   $0x3d12
     2d5:	ff 35 40 5d 00 00    	push   0x5d40
     2db:	e8 c0 36 00 00       	call   39a0 <printf>
      exit();
     2e0:	e8 6e 35 00 00       	call   3853 <exit>
     2e5:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     2ec:	00 
     2ed:	8d 76 00             	lea    0x0(%esi),%esi

000002f0 <openiputtest>:
{
     2f0:	55                   	push   %ebp
     2f1:	89 e5                	mov    %esp,%ebp
     2f3:	83 ec 10             	sub    $0x10,%esp
  printf(stdout, "openiput test\n");
     2f6:	68 38 3d 00 00       	push   $0x3d38
     2fb:	ff 35 40 5d 00 00    	push   0x5d40
     301:	e8 9a 36 00 00       	call   39a0 <printf>
  if(mkdir("oidir") < 0){
     306:	c7 04 24 47 3d 00 00 	movl   $0x3d47,(%esp)
     30d:	e8 a9 35 00 00       	call   38bb <mkdir>
     312:	83 c4 10             	add    $0x10,%esp
     315:	85 c0                	test   %eax,%eax
     317:	0f 88 9f 00 00 00    	js     3bc <openiputtest+0xcc>
  pid = fork();
     31d:	e8 29 35 00 00       	call   384b <fork>
  if(pid < 0){
     322:	85 c0                	test   %eax,%eax
     324:	78 7f                	js     3a5 <openiputtest+0xb5>
  if(pid == 0){
     326:	75 38                	jne    360 <openiputtest+0x70>
    int fd = open("oidir", O_RDWR);
     328:	83 ec 08             	sub    $0x8,%esp
     32b:	6a 02                	push   $0x2
     32d:	68 47 3d 00 00       	push   $0x3d47
     332:	e8 5c 35 00 00       	call   3893 <open>
    if(fd >= 0){
     337:	83 c4 10             	add    $0x10,%esp
     33a:	85 c0                	test   %eax,%eax
     33c:	78 62                	js     3a0 <openiputtest+0xb0>
      printf(stdout, "open directory for write succeeded\n");
     33e:	83 ec 08             	sub    $0x8,%esp
     341:	68 b0 4c 00 00       	push   $0x4cb0
     346:	ff 35 40 5d 00 00    	push   0x5d40
     34c:	e8 4f 36 00 00       	call   39a0 <printf>
      exit();
     351:	e8 fd 34 00 00       	call   3853 <exit>
     356:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     35d:	00 
     35e:	66 90                	xchg   %ax,%ax
  sleep(1);
     360:	83 ec 0c             	sub    $0xc,%esp
     363:	6a 01                	push   $0x1
     365:	e8 79 35 00 00       	call   38e3 <sleep>
  if(unlink("oidir") != 0){
     36a:	c7 04 24 47 3d 00 00 	movl   $0x3d47,(%esp)
     371:	e8 2d 35 00 00       	call   38a3 <unlink>
     376:	83 c4 10             	add    $0x10,%esp
     379:	85 c0                	test   %eax,%eax
     37b:	75 56                	jne    3d3 <openiputtest+0xe3>
  wait();
     37d:	e8 d9 34 00 00       	call   385b <wait>
  printf(stdout, "openiput test ok\n");
     382:	83 ec 08             	sub    $0x8,%esp
     385:	68 70 3d 00 00       	push   $0x3d70
     38a:	ff 35 40 5d 00 00    	push   0x5d40
     390:	e8 0b 36 00 00       	call   39a0 <printf>
}
     395:	83 c4 10             	add    $0x10,%esp
     398:	c9                   	leave
     399:	c3                   	ret
     39a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    exit();
     3a0:	e8 ae 34 00 00       	call   3853 <exit>
    printf(stdout, "fork failed\n");
     3a5:	52                   	push   %edx
     3a6:	52                   	push   %edx
     3a7:	68 e9 4b 00 00       	push   $0x4be9
     3ac:	ff 35 40 5d 00 00    	push   0x5d40
     3b2:	e8 e9 35 00 00       	call   39a0 <printf>
    exit();
     3b7:	e8 97 34 00 00       	call   3853 <exit>
    printf(stdout, "mkdir oidir failed\n");
     3bc:	51                   	push   %ecx
     3bd:	51                   	push   %ecx
     3be:	68 4d 3d 00 00       	push   $0x3d4d
     3c3:	ff 35 40 5d 00 00    	push   0x5d40
     3c9:	e8 d2 35 00 00       	call   39a0 <printf>
    exit();
     3ce:	e8 80 34 00 00       	call   3853 <exit>
    printf(stdout, "unlink failed\n");
     3d3:	50                   	push   %eax
     3d4:	50                   	push   %eax
     3d5:	68 61 3d 00 00       	push   $0x3d61
     3da:	ff 35 40 5d 00 00    	push   0x5d40
     3e0:	e8 bb 35 00 00       	call   39a0 <printf>
    exit();
     3e5:	e8 69 34 00 00       	call   3853 <exit>
     3ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

000003f0 <opentest>:
{
     3f0:	55                   	push   %ebp
     3f1:	89 e5                	mov    %esp,%ebp
     3f3:	83 ec 10             	sub    $0x10,%esp
  printf(stdout, "open test\n");
     3f6:	68 82 3d 00 00       	push   $0x3d82
     3fb:	ff 35 40 5d 00 00    	push   0x5d40
     401:	e8 9a 35 00 00       	call   39a0 <printf>
  fd = open("echo", 0);
     406:	58                   	pop    %eax
     407:	5a                   	pop    %edx
     408:	6a 00                	push   $0x0
     40a:	68 8d 3d 00 00       	push   $0x3d8d
     40f:	e8 7f 34 00 00       	call   3893 <open>
  if(fd < 0){
     414:	83 c4 10             	add    $0x10,%esp
     417:	85 c0                	test   %eax,%eax
     419:	78 36                	js     451 <opentest+0x61>
  close(fd);
     41b:	83 ec 0c             	sub    $0xc,%esp
     41e:	50                   	push   %eax
     41f:	e8 57 34 00 00       	call   387b <close>
  fd = open("doesnotexist", 0);
     424:	5a                   	pop    %edx
     425:	59                   	pop    %ecx
     426:	6a 00                	push   $0x0
     428:	68 a5 3d 00 00       	push   $0x3da5
     42d:	e8 61 34 00 00       	call   3893 <open>
  if(fd >= 0){
     432:	83 c4 10             	add    $0x10,%esp
     435:	85 c0                	test   %eax,%eax
     437:	79 2f                	jns    468 <opentest+0x78>
  printf(stdout, "open test ok\n");
     439:	83 ec 08             	sub    $0x8,%esp
     43c:	68 d0 3d 00 00       	push   $0x3dd0
     441:	ff 35 40 5d 00 00    	push   0x5d40
     447:	e8 54 35 00 00       	call   39a0 <printf>
}
     44c:	83 c4 10             	add    $0x10,%esp
     44f:	c9                   	leave
     450:	c3                   	ret
    printf(stdout, "open echo failed!\n");
     451:	50                   	push   %eax
     452:	50                   	push   %eax
     453:	68 92 3d 00 00       	push   $0x3d92
     458:	ff 35 40 5d 00 00    	push   0x5d40
     45e:	e8 3d 35 00 00       	call   39a0 <printf>
    exit();
     463:	e8 eb 33 00 00       	call   3853 <exit>
    printf(stdout, "open doesnotexist succeeded!\n");
     468:	50                   	push   %eax
     469:	50                   	push   %eax
     46a:	68 b2 3d 00 00       	push   $0x3db2
     46f:	ff 35 40 5d 00 00    	push   0x5d40
     475:	e8 26 35 00 00       	call   39a0 <printf>
    exit();
     47a:	e8 d4 33 00 00       	call   3853 <exit>
     47f:	90                   	nop

00000480 <writetest>:
{
     480:	55                   	push   %ebp
     481:	89 e5                	mov    %esp,%ebp
     483:	56                   	push   %esi
     484:	53                   	push   %ebx
  printf(stdout, "small file test\n");
     485:	83 ec 08             	sub    $0x8,%esp
     488:	68 de 3d 00 00       	push   $0x3dde
     48d:	ff 35 40 5d 00 00    	push   0x5d40
     493:	e8 08 35 00 00       	call   39a0 <printf>
  fd = open("small", O_CREATE|O_RDWR);
     498:	58                   	pop    %eax
     499:	5a                   	pop    %edx
     49a:	68 02 02 00 00       	push   $0x202
     49f:	68 ef 3d 00 00       	push   $0x3def
     4a4:	e8 ea 33 00 00       	call   3893 <open>
  if(fd >= 0){
     4a9:	83 c4 10             	add    $0x10,%esp
     4ac:	85 c0                	test   %eax,%eax
     4ae:	0f 88 88 01 00 00    	js     63c <writetest+0x1bc>
    printf(stdout, "creat small succeeded; ok\n");
     4b4:	83 ec 08             	sub    $0x8,%esp
     4b7:	89 c6                	mov    %eax,%esi
  for(i = 0; i < 100; i++){
     4b9:	31 db                	xor    %ebx,%ebx
    printf(stdout, "creat small succeeded; ok\n");
     4bb:	68 f5 3d 00 00       	push   $0x3df5
     4c0:	ff 35 40 5d 00 00    	push   0x5d40
     4c6:	e8 d5 34 00 00       	call   39a0 <printf>
     4cb:	83 c4 10             	add    $0x10,%esp
     4ce:	66 90                	xchg   %ax,%ax
    if(write(fd, "aaaaaaaaaa", 10) != 10){
     4d0:	83 ec 04             	sub    $0x4,%esp
     4d3:	6a 0a                	push   $0xa
     4d5:	68 2c 3e 00 00       	push   $0x3e2c
     4da:	56                   	push   %esi
     4db:	e8 93 33 00 00       	call   3873 <write>
     4e0:	83 c4 10             	add    $0x10,%esp
     4e3:	83 f8 0a             	cmp    $0xa,%eax
     4e6:	0f 85 d9 00 00 00    	jne    5c5 <writetest+0x145>
    if(write(fd, "bbbbbbbbbb", 10) != 10){
     4ec:	83 ec 04             	sub    $0x4,%esp
     4ef:	6a 0a                	push   $0xa
     4f1:	68 37 3e 00 00       	push   $0x3e37
     4f6:	56                   	push   %esi
     4f7:	e8 77 33 00 00       	call   3873 <write>
     4fc:	83 c4 10             	add    $0x10,%esp
     4ff:	83 f8 0a             	cmp    $0xa,%eax
     502:	0f 85 d6 00 00 00    	jne    5de <writetest+0x15e>
  for(i = 0; i < 100; i++){
     508:	83 c3 01             	add    $0x1,%ebx
     50b:	83 fb 64             	cmp    $0x64,%ebx
     50e:	75 c0                	jne    4d0 <writetest+0x50>
  printf(stdout, "writes ok\n");
     510:	83 ec 08             	sub    $0x8,%esp
     513:	68 42 3e 00 00       	push   $0x3e42
     518:	ff 35 40 5d 00 00    	push   0x5d40
     51e:	e8 7d 34 00 00       	call   39a0 <printf>
  close(fd);
     523:	89 34 24             	mov    %esi,(%esp)
     526:	e8 50 33 00 00       	call   387b <close>
  fd = open("small", O_RDONLY);
     52b:	5b                   	pop    %ebx
     52c:	5e                   	pop    %esi
     52d:	6a 00                	push   $0x0
     52f:	68 ef 3d 00 00       	push   $0x3def
     534:	e8 5a 33 00 00       	call   3893 <open>
  if(fd >= 0){
     539:	83 c4 10             	add    $0x10,%esp
  fd = open("small", O_RDONLY);
     53c:	89 c3                	mov    %eax,%ebx
  if(fd >= 0){
     53e:	85 c0                	test   %eax,%eax
     540:	0f 88 b1 00 00 00    	js     5f7 <writetest+0x177>
    printf(stdout, "open small succeeded ok\n");
     546:	83 ec 08             	sub    $0x8,%esp
     549:	68 4d 3e 00 00       	push   $0x3e4d
     54e:	ff 35 40 5d 00 00    	push   0x5d40
     554:	e8 47 34 00 00       	call   39a0 <printf>
  i = read(fd, buf, 2000);
     559:	83 c4 0c             	add    $0xc,%esp
     55c:	68 d0 07 00 00       	push   $0x7d0
     561:	68 20 85 00 00       	push   $0x8520
     566:	53                   	push   %ebx
     567:	e8 ff 32 00 00       	call   386b <read>
  if(i == 2000){
     56c:	83 c4 10             	add    $0x10,%esp
     56f:	3d d0 07 00 00       	cmp    $0x7d0,%eax
     574:	0f 85 94 00 00 00    	jne    60e <writetest+0x18e>
    printf(stdout, "read succeeded ok\n");
     57a:	83 ec 08             	sub    $0x8,%esp
     57d:	68 81 3e 00 00       	push   $0x3e81
     582:	ff 35 40 5d 00 00    	push   0x5d40
     588:	e8 13 34 00 00       	call   39a0 <printf>
  close(fd);
     58d:	89 1c 24             	mov    %ebx,(%esp)
     590:	e8 e6 32 00 00       	call   387b <close>
  if(unlink("small") < 0){
     595:	c7 04 24 ef 3d 00 00 	movl   $0x3def,(%esp)
     59c:	e8 02 33 00 00       	call   38a3 <unlink>
     5a1:	83 c4 10             	add    $0x10,%esp
     5a4:	85 c0                	test   %eax,%eax
     5a6:	78 7d                	js     625 <writetest+0x1a5>
  printf(stdout, "small file test ok\n");
     5a8:	83 ec 08             	sub    $0x8,%esp
     5ab:	68 a9 3e 00 00       	push   $0x3ea9
     5b0:	ff 35 40 5d 00 00    	push   0x5d40
     5b6:	e8 e5 33 00 00       	call   39a0 <printf>
}
     5bb:	83 c4 10             	add    $0x10,%esp
     5be:	8d 65 f8             	lea    -0x8(%ebp),%esp
     5c1:	5b                   	pop    %ebx
     5c2:	5e                   	pop    %esi
     5c3:	5d                   	pop    %ebp
     5c4:	c3                   	ret
      printf(stdout, "error: write aa %d new file failed\n", i);
     5c5:	83 ec 04             	sub    $0x4,%esp
     5c8:	53                   	push   %ebx
     5c9:	68 d4 4c 00 00       	push   $0x4cd4
     5ce:	ff 35 40 5d 00 00    	push   0x5d40
     5d4:	e8 c7 33 00 00       	call   39a0 <printf>
      exit();
     5d9:	e8 75 32 00 00       	call   3853 <exit>
      printf(stdout, "error: write bb %d new file failed\n", i);
     5de:	83 ec 04             	sub    $0x4,%esp
     5e1:	53                   	push   %ebx
     5e2:	68 f8 4c 00 00       	push   $0x4cf8
     5e7:	ff 35 40 5d 00 00    	push   0x5d40
     5ed:	e8 ae 33 00 00       	call   39a0 <printf>
      exit();
     5f2:	e8 5c 32 00 00       	call   3853 <exit>
    printf(stdout, "error: open small failed!\n");
     5f7:	51                   	push   %ecx
     5f8:	51                   	push   %ecx
     5f9:	68 66 3e 00 00       	push   $0x3e66
     5fe:	ff 35 40 5d 00 00    	push   0x5d40
     604:	e8 97 33 00 00       	call   39a0 <printf>
    exit();
     609:	e8 45 32 00 00       	call   3853 <exit>
    printf(stdout, "read failed\n");
     60e:	52                   	push   %edx
     60f:	52                   	push   %edx
     610:	68 ad 41 00 00       	push   $0x41ad
     615:	ff 35 40 5d 00 00    	push   0x5d40
     61b:	e8 80 33 00 00       	call   39a0 <printf>
    exit();
     620:	e8 2e 32 00 00       	call   3853 <exit>
    printf(stdout, "unlink small failed\n");
     625:	50                   	push   %eax
     626:	50                   	push   %eax
     627:	68 94 3e 00 00       	push   $0x3e94
     62c:	ff 35 40 5d 00 00    	push   0x5d40
     632:	e8 69 33 00 00       	call   39a0 <printf>
    exit();
     637:	e8 17 32 00 00       	call   3853 <exit>
    printf(stdout, "error: creat small failed!\n");
     63c:	50                   	push   %eax
     63d:	50                   	push   %eax
     63e:	68 10 3e 00 00       	push   $0x3e10
     643:	ff 35 40 5d 00 00    	push   0x5d40
     649:	e8 52 33 00 00       	call   39a0 <printf>
    exit();
     64e:	e8 00 32 00 00       	call   3853 <exit>
     653:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     65a:	00 
     65b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00000660 <writetest1>:
{
     660:	55                   	push   %ebp
     661:	89 e5                	mov    %esp,%ebp
     663:	56                   	push   %esi
     664:	53                   	push   %ebx
  printf(stdout, "big files test\n");
     665:	83 ec 08             	sub    $0x8,%esp
     668:	68 bd 3e 00 00       	push   $0x3ebd
     66d:	ff 35 40 5d 00 00    	push   0x5d40
     673:	e8 28 33 00 00       	call   39a0 <printf>
  fd = open("big", O_CREATE|O_RDWR);
     678:	58                   	pop    %eax
     679:	5a                   	pop    %edx
     67a:	68 02 02 00 00       	push   $0x202
     67f:	68 37 3f 00 00       	push   $0x3f37
     684:	e8 0a 32 00 00       	call   3893 <open>
  if(fd < 0){
     689:	83 c4 10             	add    $0x10,%esp
     68c:	85 c0                	test   %eax,%eax
     68e:	0f 88 61 01 00 00    	js     7f5 <writetest1+0x195>
     694:	89 c6                	mov    %eax,%esi
  for(i = 0; i < MAXFILE; i++){
     696:	31 db                	xor    %ebx,%ebx
     698:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     69f:	00 
    if(write(fd, buf, 512) != 512){
     6a0:	83 ec 04             	sub    $0x4,%esp
    ((int*)buf)[0] = i;
     6a3:	89 1d 20 85 00 00    	mov    %ebx,0x8520
    if(write(fd, buf, 512) != 512){
     6a9:	68 00 02 00 00       	push   $0x200
     6ae:	68 20 85 00 00       	push   $0x8520
     6b3:	56                   	push   %esi
     6b4:	e8 ba 31 00 00       	call   3873 <write>
     6b9:	83 c4 10             	add    $0x10,%esp
     6bc:	3d 00 02 00 00       	cmp    $0x200,%eax
     6c1:	0f 85 b3 00 00 00    	jne    77a <writetest1+0x11a>
  for(i = 0; i < MAXFILE; i++){
     6c7:	83 c3 01             	add    $0x1,%ebx
     6ca:	81 fb 8c 00 00 00    	cmp    $0x8c,%ebx
     6d0:	75 ce                	jne    6a0 <writetest1+0x40>
  close(fd);
     6d2:	83 ec 0c             	sub    $0xc,%esp
     6d5:	56                   	push   %esi
     6d6:	e8 a0 31 00 00       	call   387b <close>
  fd = open("big", O_RDONLY);
     6db:	5b                   	pop    %ebx
     6dc:	5e                   	pop    %esi
     6dd:	6a 00                	push   $0x0
     6df:	68 37 3f 00 00       	push   $0x3f37
     6e4:	e8 aa 31 00 00       	call   3893 <open>
  if(fd < 0){
     6e9:	83 c4 10             	add    $0x10,%esp
  fd = open("big", O_RDONLY);
     6ec:	89 c3                	mov    %eax,%ebx
  if(fd < 0){
     6ee:	85 c0                	test   %eax,%eax
     6f0:	0f 88 e8 00 00 00    	js     7de <writetest1+0x17e>
  n = 0;
     6f6:	31 f6                	xor    %esi,%esi
     6f8:	eb 1d                	jmp    717 <writetest1+0xb7>
     6fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    } else if(i != 512){
     700:	3d 00 02 00 00       	cmp    $0x200,%eax
     705:	0f 85 9f 00 00 00    	jne    7aa <writetest1+0x14a>
    if(((int*)buf)[0] != n){
     70b:	a1 20 85 00 00       	mov    0x8520,%eax
     710:	39 f0                	cmp    %esi,%eax
     712:	75 7f                	jne    793 <writetest1+0x133>
    n++;
     714:	83 c6 01             	add    $0x1,%esi
    i = read(fd, buf, 512);
     717:	83 ec 04             	sub    $0x4,%esp
     71a:	68 00 02 00 00       	push   $0x200
     71f:	68 20 85 00 00       	push   $0x8520
     724:	53                   	push   %ebx
     725:	e8 41 31 00 00       	call   386b <read>
    if(i == 0){
     72a:	83 c4 10             	add    $0x10,%esp
     72d:	85 c0                	test   %eax,%eax
     72f:	75 cf                	jne    700 <writetest1+0xa0>
      if(n == MAXFILE - 1){
     731:	81 fe 8b 00 00 00    	cmp    $0x8b,%esi
     737:	0f 84 86 00 00 00    	je     7c3 <writetest1+0x163>
  close(fd);
     73d:	83 ec 0c             	sub    $0xc,%esp
     740:	53                   	push   %ebx
     741:	e8 35 31 00 00       	call   387b <close>
  if(unlink("big") < 0){
     746:	c7 04 24 37 3f 00 00 	movl   $0x3f37,(%esp)
     74d:	e8 51 31 00 00       	call   38a3 <unlink>
     752:	83 c4 10             	add    $0x10,%esp
     755:	85 c0                	test   %eax,%eax
     757:	0f 88 af 00 00 00    	js     80c <writetest1+0x1ac>
  printf(stdout, "big files ok\n");
     75d:	83 ec 08             	sub    $0x8,%esp
     760:	68 5e 3f 00 00       	push   $0x3f5e
     765:	ff 35 40 5d 00 00    	push   0x5d40
     76b:	e8 30 32 00 00       	call   39a0 <printf>
}
     770:	83 c4 10             	add    $0x10,%esp
     773:	8d 65 f8             	lea    -0x8(%ebp),%esp
     776:	5b                   	pop    %ebx
     777:	5e                   	pop    %esi
     778:	5d                   	pop    %ebp
     779:	c3                   	ret
      printf(stdout, "error: write big file failed\n", i);
     77a:	83 ec 04             	sub    $0x4,%esp
     77d:	53                   	push   %ebx
     77e:	68 e7 3e 00 00       	push   $0x3ee7
     783:	ff 35 40 5d 00 00    	push   0x5d40
     789:	e8 12 32 00 00       	call   39a0 <printf>
      exit();
     78e:	e8 c0 30 00 00       	call   3853 <exit>
      printf(stdout, "read content of block %d is %d\n",
     793:	50                   	push   %eax
     794:	56                   	push   %esi
     795:	68 1c 4d 00 00       	push   $0x4d1c
     79a:	ff 35 40 5d 00 00    	push   0x5d40
     7a0:	e8 fb 31 00 00       	call   39a0 <printf>
      exit();
     7a5:	e8 a9 30 00 00       	call   3853 <exit>
      printf(stdout, "read failed %d\n", i);
     7aa:	83 ec 04             	sub    $0x4,%esp
     7ad:	50                   	push   %eax
     7ae:	68 3b 3f 00 00       	push   $0x3f3b
     7b3:	ff 35 40 5d 00 00    	push   0x5d40
     7b9:	e8 e2 31 00 00       	call   39a0 <printf>
      exit();
     7be:	e8 90 30 00 00       	call   3853 <exit>
        printf(stdout, "read only %d blocks from big", n);
     7c3:	52                   	push   %edx
     7c4:	68 8b 00 00 00       	push   $0x8b
     7c9:	68 1e 3f 00 00       	push   $0x3f1e
     7ce:	ff 35 40 5d 00 00    	push   0x5d40
     7d4:	e8 c7 31 00 00       	call   39a0 <printf>
        exit();
     7d9:	e8 75 30 00 00       	call   3853 <exit>
    printf(stdout, "error: open big failed!\n");
     7de:	51                   	push   %ecx
     7df:	51                   	push   %ecx
     7e0:	68 05 3f 00 00       	push   $0x3f05
     7e5:	ff 35 40 5d 00 00    	push   0x5d40
     7eb:	e8 b0 31 00 00       	call   39a0 <printf>
    exit();
     7f0:	e8 5e 30 00 00       	call   3853 <exit>
    printf(stdout, "error: creat big failed!\n");
     7f5:	50                   	push   %eax
     7f6:	50                   	push   %eax
     7f7:	68 cd 3e 00 00       	push   $0x3ecd
     7fc:	ff 35 40 5d 00 00    	push   0x5d40
     802:	e8 99 31 00 00       	call   39a0 <printf>
    exit();
     807:	e8 47 30 00 00       	call   3853 <exit>
    printf(stdout, "unlink big failed\n");
     80c:	50                   	push   %eax
     80d:	50                   	push   %eax
     80e:	68 4b 3f 00 00       	push   $0x3f4b
     813:	ff 35 40 5d 00 00    	push   0x5d40
     819:	e8 82 31 00 00       	call   39a0 <printf>
    exit();
     81e:	e8 30 30 00 00       	call   3853 <exit>
     823:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     82a:	00 
     82b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00000830 <createtest>:
{
     830:	55                   	push   %ebp
     831:	89 e5                	mov    %esp,%ebp
     833:	53                   	push   %ebx
  name[2] = '\0';
     834:	bb 30 00 00 00       	mov    $0x30,%ebx
{
     839:	83 ec 0c             	sub    $0xc,%esp
  printf(stdout, "many creates, followed by unlink test\n");
     83c:	68 3c 4d 00 00       	push   $0x4d3c
     841:	ff 35 40 5d 00 00    	push   0x5d40
     847:	e8 54 31 00 00       	call   39a0 <printf>
  name[0] = 'a';
     84c:	c6 05 20 a5 00 00 61 	movb   $0x61,0xa520
  name[2] = '\0';
     853:	83 c4 10             	add    $0x10,%esp
     856:	c6 05 22 a5 00 00 00 	movb   $0x0,0xa522
  for(i = 0; i < 52; i++){
     85d:	8d 76 00             	lea    0x0(%esi),%esi
    fd = open(name, O_CREATE|O_RDWR);
     860:	83 ec 08             	sub    $0x8,%esp
    name[1] = '0' + i;
     863:	88 1d 21 a5 00 00    	mov    %bl,0xa521
  for(i = 0; i < 52; i++){
     869:	83 c3 01             	add    $0x1,%ebx
    fd = open(name, O_CREATE|O_RDWR);
     86c:	68 02 02 00 00       	push   $0x202
     871:	68 20 a5 00 00       	push   $0xa520
     876:	e8 18 30 00 00       	call   3893 <open>
    close(fd);
     87b:	89 04 24             	mov    %eax,(%esp)
     87e:	e8 f8 2f 00 00       	call   387b <close>
  for(i = 0; i < 52; i++){
     883:	83 c4 10             	add    $0x10,%esp
     886:	80 fb 64             	cmp    $0x64,%bl
     889:	75 d5                	jne    860 <createtest+0x30>
  name[0] = 'a';
     88b:	c6 05 20 a5 00 00 61 	movb   $0x61,0xa520
  name[2] = '\0';
     892:	bb 30 00 00 00       	mov    $0x30,%ebx
     897:	c6 05 22 a5 00 00 00 	movb   $0x0,0xa522
  for(i = 0; i < 52; i++){
     89e:	66 90                	xchg   %ax,%ax
    unlink(name);
     8a0:	83 ec 0c             	sub    $0xc,%esp
    name[1] = '0' + i;
     8a3:	88 1d 21 a5 00 00    	mov    %bl,0xa521
  for(i = 0; i < 52; i++){
     8a9:	83 c3 01             	add    $0x1,%ebx
    unlink(name);
     8ac:	68 20 a5 00 00       	push   $0xa520
     8b1:	e8 ed 2f 00 00       	call   38a3 <unlink>
  for(i = 0; i < 52; i++){
     8b6:	83 c4 10             	add    $0x10,%esp
     8b9:	80 fb 64             	cmp    $0x64,%bl
     8bc:	75 e2                	jne    8a0 <createtest+0x70>
  printf(stdout, "many creates, followed by unlink; ok\n");
     8be:	83 ec 08             	sub    $0x8,%esp
     8c1:	68 68 4d 00 00       	push   $0x4d68
     8c6:	ff 35 40 5d 00 00    	push   0x5d40
     8cc:	e8 cf 30 00 00       	call   39a0 <printf>
}
     8d1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
     8d4:	83 c4 10             	add    $0x10,%esp
     8d7:	c9                   	leave
     8d8:	c3                   	ret
     8d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

000008e0 <dirtest>:
{
     8e0:	55                   	push   %ebp
     8e1:	89 e5                	mov    %esp,%ebp
     8e3:	83 ec 10             	sub    $0x10,%esp
  printf(stdout, "mkdir test\n");
     8e6:	68 6c 3f 00 00       	push   $0x3f6c
     8eb:	ff 35 40 5d 00 00    	push   0x5d40
     8f1:	e8 aa 30 00 00       	call   39a0 <printf>
  if(mkdir("dir0") < 0){
     8f6:	c7 04 24 78 3f 00 00 	movl   $0x3f78,(%esp)
     8fd:	e8 b9 2f 00 00       	call   38bb <mkdir>
     902:	83 c4 10             	add    $0x10,%esp
     905:	85 c0                	test   %eax,%eax
     907:	78 58                	js     961 <dirtest+0x81>
  if(chdir("dir0") < 0){
     909:	83 ec 0c             	sub    $0xc,%esp
     90c:	68 78 3f 00 00       	push   $0x3f78
     911:	e8 ad 2f 00 00       	call   38c3 <chdir>
     916:	83 c4 10             	add    $0x10,%esp
     919:	85 c0                	test   %eax,%eax
     91b:	0f 88 85 00 00 00    	js     9a6 <dirtest+0xc6>
  if(chdir("..") < 0){
     921:	83 ec 0c             	sub    $0xc,%esp
     924:	68 1d 45 00 00       	push   $0x451d
     929:	e8 95 2f 00 00       	call   38c3 <chdir>
     92e:	83 c4 10             	add    $0x10,%esp
     931:	85 c0                	test   %eax,%eax
     933:	78 5a                	js     98f <dirtest+0xaf>
  if(unlink("dir0") < 0){
     935:	83 ec 0c             	sub    $0xc,%esp
     938:	68 78 3f 00 00       	push   $0x3f78
     93d:	e8 61 2f 00 00       	call   38a3 <unlink>
     942:	83 c4 10             	add    $0x10,%esp
     945:	85 c0                	test   %eax,%eax
     947:	78 2f                	js     978 <dirtest+0x98>
  printf(stdout, "mkdir test ok\n");
     949:	83 ec 08             	sub    $0x8,%esp
     94c:	68 b5 3f 00 00       	push   $0x3fb5
     951:	ff 35 40 5d 00 00    	push   0x5d40
     957:	e8 44 30 00 00       	call   39a0 <printf>
}
     95c:	83 c4 10             	add    $0x10,%esp
     95f:	c9                   	leave
     960:	c3                   	ret
    printf(stdout, "mkdir failed\n");
     961:	50                   	push   %eax
     962:	50                   	push   %eax
     963:	68 a8 3c 00 00       	push   $0x3ca8
     968:	ff 35 40 5d 00 00    	push   0x5d40
     96e:	e8 2d 30 00 00       	call   39a0 <printf>
    exit();
     973:	e8 db 2e 00 00       	call   3853 <exit>
    printf(stdout, "unlink dir0 failed\n");
     978:	50                   	push   %eax
     979:	50                   	push   %eax
     97a:	68 a1 3f 00 00       	push   $0x3fa1
     97f:	ff 35 40 5d 00 00    	push   0x5d40
     985:	e8 16 30 00 00       	call   39a0 <printf>
    exit();
     98a:	e8 c4 2e 00 00       	call   3853 <exit>
    printf(stdout, "chdir .. failed\n");
     98f:	52                   	push   %edx
     990:	52                   	push   %edx
     991:	68 90 3f 00 00       	push   $0x3f90
     996:	ff 35 40 5d 00 00    	push   0x5d40
     99c:	e8 ff 2f 00 00       	call   39a0 <printf>
    exit();
     9a1:	e8 ad 2e 00 00       	call   3853 <exit>
    printf(stdout, "chdir dir0 failed\n");
     9a6:	51                   	push   %ecx
     9a7:	51                   	push   %ecx
     9a8:	68 7d 3f 00 00       	push   $0x3f7d
     9ad:	ff 35 40 5d 00 00    	push   0x5d40
     9b3:	e8 e8 2f 00 00       	call   39a0 <printf>
    exit();
     9b8:	e8 96 2e 00 00       	call   3853 <exit>
     9bd:	8d 76 00             	lea    0x0(%esi),%esi

000009c0 <exectest>:
{
     9c0:	55                   	push   %ebp
     9c1:	89 e5                	mov    %esp,%ebp
     9c3:	83 ec 10             	sub    $0x10,%esp
  printf(stdout, "exec test\n");
     9c6:	68 c4 3f 00 00       	push   $0x3fc4
     9cb:	ff 35 40 5d 00 00    	push   0x5d40
     9d1:	e8 ca 2f 00 00       	call   39a0 <printf>
  if(exec("echo", echoargv) < 0){
     9d6:	5a                   	pop    %edx
     9d7:	59                   	pop    %ecx
     9d8:	68 44 5d 00 00       	push   $0x5d44
     9dd:	68 8d 3d 00 00       	push   $0x3d8d
     9e2:	e8 a4 2e 00 00       	call   388b <exec>
     9e7:	83 c4 10             	add    $0x10,%esp
     9ea:	85 c0                	test   %eax,%eax
     9ec:	78 02                	js     9f0 <exectest+0x30>
}
     9ee:	c9                   	leave
     9ef:	c3                   	ret
    printf(stdout, "exec echo failed\n");
     9f0:	50                   	push   %eax
     9f1:	50                   	push   %eax
     9f2:	68 cf 3f 00 00       	push   $0x3fcf
     9f7:	ff 35 40 5d 00 00    	push   0x5d40
     9fd:	e8 9e 2f 00 00       	call   39a0 <printf>
    exit();
     a02:	e8 4c 2e 00 00       	call   3853 <exit>
     a07:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     a0e:	00 
     a0f:	90                   	nop

00000a10 <pipe1>:
{
     a10:	55                   	push   %ebp
     a11:	89 e5                	mov    %esp,%ebp
     a13:	57                   	push   %edi
     a14:	56                   	push   %esi
  if(pipe(fds) != 0){
     a15:	8d 45 e0             	lea    -0x20(%ebp),%eax
{
     a18:	53                   	push   %ebx
     a19:	83 ec 28             	sub    $0x28,%esp
  if(pipe(fds) != 0){
     a1c:	50                   	push   %eax
     a1d:	e8 41 2e 00 00       	call   3863 <pipe>
     a22:	83 c4 10             	add    $0x10,%esp
     a25:	85 c0                	test   %eax,%eax
     a27:	0f 85 41 01 00 00    	jne    b6e <pipe1+0x15e>
     a2d:	89 c6                	mov    %eax,%esi
  pid = fork();
     a2f:	e8 17 2e 00 00       	call   384b <fork>
  if(pid == 0){
     a34:	85 c0                	test   %eax,%eax
     a36:	0f 84 92 00 00 00    	je     ace <pipe1+0xbe>
  } else if(pid > 0){
     a3c:	0f 8e 3f 01 00 00    	jle    b81 <pipe1+0x171>
    close(fds[1]);
     a42:	83 ec 0c             	sub    $0xc,%esp
     a45:	ff 75 e4             	push   -0x1c(%ebp)
    total = 0;
     a48:	31 db                	xor    %ebx,%ebx
    cc = 1;
     a4a:	bf 01 00 00 00       	mov    $0x1,%edi
    close(fds[1]);
     a4f:	e8 27 2e 00 00       	call   387b <close>
    while((n = read(fds[0], buf, cc)) > 0){
     a54:	83 c4 10             	add    $0x10,%esp
     a57:	83 ec 04             	sub    $0x4,%esp
     a5a:	57                   	push   %edi
     a5b:	68 20 85 00 00       	push   $0x8520
     a60:	ff 75 e0             	push   -0x20(%ebp)
     a63:	e8 03 2e 00 00       	call   386b <read>
     a68:	83 c4 10             	add    $0x10,%esp
     a6b:	89 c1                	mov    %eax,%ecx
     a6d:	85 c0                	test   %eax,%eax
     a6f:	0f 8e b8 00 00 00    	jle    b2d <pipe1+0x11d>
        if((buf[i] & 0xff) != (seq++ & 0xff)){
     a75:	89 f0                	mov    %esi,%eax
     a77:	32 05 20 85 00 00    	xor    0x8520,%al
     a7d:	0f b6 c0             	movzbl %al,%eax
     a80:	85 c0                	test   %eax,%eax
     a82:	75 30                	jne    ab4 <pipe1+0xa4>
     a84:	83 c6 01             	add    $0x1,%esi
     a87:	eb 0f                	jmp    a98 <pipe1+0x88>
     a89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
     a90:	38 90 20 85 00 00    	cmp    %dl,0x8520(%eax)
     a96:	75 1c                	jne    ab4 <pipe1+0xa4>
     a98:	8d 14 06             	lea    (%esi,%eax,1),%edx
      for(i = 0; i < n; i++){
     a9b:	83 c0 01             	add    $0x1,%eax
     a9e:	39 c1                	cmp    %eax,%ecx
     aa0:	75 ee                	jne    a90 <pipe1+0x80>
      cc = cc * 2;
     aa2:	01 ff                	add    %edi,%edi
      if(cc > sizeof(buf))
     aa4:	b8 00 20 00 00       	mov    $0x2000,%eax
      total += n;
     aa9:	01 cb                	add    %ecx,%ebx
      if(cc > sizeof(buf))
     aab:	89 d6                	mov    %edx,%esi
     aad:	39 c7                	cmp    %eax,%edi
     aaf:	0f 4f f8             	cmovg  %eax,%edi
     ab2:	eb a3                	jmp    a57 <pipe1+0x47>
          printf(1, "pipe1 oops 2\n");
     ab4:	83 ec 08             	sub    $0x8,%esp
     ab7:	68 fe 3f 00 00       	push   $0x3ffe
     abc:	6a 01                	push   $0x1
     abe:	e8 dd 2e 00 00       	call   39a0 <printf>
     ac3:	83 c4 10             	add    $0x10,%esp
}
     ac6:	8d 65 f4             	lea    -0xc(%ebp),%esp
     ac9:	5b                   	pop    %ebx
     aca:	5e                   	pop    %esi
     acb:	5f                   	pop    %edi
     acc:	5d                   	pop    %ebp
     acd:	c3                   	ret
    close(fds[0]);
     ace:	83 ec 0c             	sub    $0xc,%esp
     ad1:	ff 75 e0             	push   -0x20(%ebp)
  seq = 0;
     ad4:	31 db                	xor    %ebx,%ebx
    close(fds[0]);
     ad6:	e8 a0 2d 00 00       	call   387b <close>
     adb:	83 c4 10             	add    $0x10,%esp
     ade:	66 90                	xchg   %ax,%ax
      for(i = 0; i < 1033; i++)
     ae0:	31 c0                	xor    %eax,%eax
     ae2:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
        buf[i] = seq++;
     ae8:	8d 14 03             	lea    (%ebx,%eax,1),%edx
      for(i = 0; i < 1033; i++)
     aeb:	83 c0 01             	add    $0x1,%eax
        buf[i] = seq++;
     aee:	88 90 1f 85 00 00    	mov    %dl,0x851f(%eax)
      for(i = 0; i < 1033; i++)
     af4:	3d 09 04 00 00       	cmp    $0x409,%eax
     af9:	75 ed                	jne    ae8 <pipe1+0xd8>
      if(write(fds[1], buf, 1033) != 1033){
     afb:	83 ec 04             	sub    $0x4,%esp
     afe:	81 c3 09 04 00 00    	add    $0x409,%ebx
     b04:	68 09 04 00 00       	push   $0x409
     b09:	68 20 85 00 00       	push   $0x8520
     b0e:	ff 75 e4             	push   -0x1c(%ebp)
     b11:	e8 5d 2d 00 00       	call   3873 <write>
     b16:	83 c4 10             	add    $0x10,%esp
     b19:	3d 09 04 00 00       	cmp    $0x409,%eax
     b1e:	75 74                	jne    b94 <pipe1+0x184>
    for(n = 0; n < 5; n++){
     b20:	81 fb 2d 14 00 00    	cmp    $0x142d,%ebx
     b26:	75 b8                	jne    ae0 <pipe1+0xd0>
    exit();
     b28:	e8 26 2d 00 00       	call   3853 <exit>
    if(total != 5 * 1033){
     b2d:	81 fb 2d 14 00 00    	cmp    $0x142d,%ebx
     b33:	75 26                	jne    b5b <pipe1+0x14b>
    close(fds[0]);
     b35:	83 ec 0c             	sub    $0xc,%esp
     b38:	ff 75 e0             	push   -0x20(%ebp)
     b3b:	e8 3b 2d 00 00       	call   387b <close>
    wait();
     b40:	e8 16 2d 00 00       	call   385b <wait>
  printf(1, "pipe1 ok\n");
     b45:	5a                   	pop    %edx
     b46:	59                   	pop    %ecx
     b47:	68 23 40 00 00       	push   $0x4023
     b4c:	6a 01                	push   $0x1
     b4e:	e8 4d 2e 00 00       	call   39a0 <printf>
     b53:	83 c4 10             	add    $0x10,%esp
     b56:	e9 6b ff ff ff       	jmp    ac6 <pipe1+0xb6>
      printf(1, "pipe1 oops 3 total %d\n", total);
     b5b:	56                   	push   %esi
     b5c:	53                   	push   %ebx
     b5d:	68 0c 40 00 00       	push   $0x400c
     b62:	6a 01                	push   $0x1
     b64:	e8 37 2e 00 00       	call   39a0 <printf>
      exit();
     b69:	e8 e5 2c 00 00       	call   3853 <exit>
    printf(1, "pipe() failed\n");
     b6e:	50                   	push   %eax
     b6f:	50                   	push   %eax
     b70:	68 e1 3f 00 00       	push   $0x3fe1
     b75:	6a 01                	push   $0x1
     b77:	e8 24 2e 00 00       	call   39a0 <printf>
    exit();
     b7c:	e8 d2 2c 00 00       	call   3853 <exit>
    printf(1, "fork() failed\n");
     b81:	50                   	push   %eax
     b82:	50                   	push   %eax
     b83:	68 2d 40 00 00       	push   $0x402d
     b88:	6a 01                	push   $0x1
     b8a:	e8 11 2e 00 00       	call   39a0 <printf>
    exit();
     b8f:	e8 bf 2c 00 00       	call   3853 <exit>
        printf(1, "pipe1 oops 1\n");
     b94:	57                   	push   %edi
     b95:	57                   	push   %edi
     b96:	68 f0 3f 00 00       	push   $0x3ff0
     b9b:	6a 01                	push   $0x1
     b9d:	e8 fe 2d 00 00       	call   39a0 <printf>
        exit();
     ba2:	e8 ac 2c 00 00       	call   3853 <exit>
     ba7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     bae:	00 
     baf:	90                   	nop

00000bb0 <preempt>:
{
     bb0:	55                   	push   %ebp
     bb1:	89 e5                	mov    %esp,%ebp
     bb3:	57                   	push   %edi
     bb4:	56                   	push   %esi
     bb5:	53                   	push   %ebx
     bb6:	83 ec 24             	sub    $0x24,%esp
  printf(1, "preempt: ");
     bb9:	68 3c 40 00 00       	push   $0x403c
     bbe:	6a 01                	push   $0x1
     bc0:	e8 db 2d 00 00       	call   39a0 <printf>
  pid1 = fork();
     bc5:	e8 81 2c 00 00       	call   384b <fork>
  if(pid1 == 0)
     bca:	83 c4 10             	add    $0x10,%esp
     bcd:	85 c0                	test   %eax,%eax
     bcf:	75 07                	jne    bd8 <preempt+0x28>
    for(;;)
     bd1:	eb fe                	jmp    bd1 <preempt+0x21>
     bd3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
     bd8:	89 c3                	mov    %eax,%ebx
  pid2 = fork();
     bda:	e8 6c 2c 00 00       	call   384b <fork>
     bdf:	89 c6                	mov    %eax,%esi
  if(pid2 == 0)
     be1:	85 c0                	test   %eax,%eax
     be3:	75 0b                	jne    bf0 <preempt+0x40>
    for(;;)
     be5:	eb fe                	jmp    be5 <preempt+0x35>
     be7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     bee:	00 
     bef:	90                   	nop
  pipe(pfds);
     bf0:	83 ec 0c             	sub    $0xc,%esp
     bf3:	8d 45 e0             	lea    -0x20(%ebp),%eax
     bf6:	50                   	push   %eax
     bf7:	e8 67 2c 00 00       	call   3863 <pipe>
  pid3 = fork();
     bfc:	e8 4a 2c 00 00       	call   384b <fork>
  if(pid3 == 0){
     c01:	83 c4 10             	add    $0x10,%esp
  pid3 = fork();
     c04:	89 c7                	mov    %eax,%edi
  if(pid3 == 0){
     c06:	85 c0                	test   %eax,%eax
     c08:	75 3e                	jne    c48 <preempt+0x98>
    close(pfds[0]);
     c0a:	83 ec 0c             	sub    $0xc,%esp
     c0d:	ff 75 e0             	push   -0x20(%ebp)
     c10:	e8 66 2c 00 00       	call   387b <close>
    if(write(pfds[1], "x", 1) != 1)
     c15:	83 c4 0c             	add    $0xc,%esp
     c18:	6a 01                	push   $0x1
     c1a:	68 01 46 00 00       	push   $0x4601
     c1f:	ff 75 e4             	push   -0x1c(%ebp)
     c22:	e8 4c 2c 00 00       	call   3873 <write>
     c27:	83 c4 10             	add    $0x10,%esp
     c2a:	83 f8 01             	cmp    $0x1,%eax
     c2d:	0f 85 b8 00 00 00    	jne    ceb <preempt+0x13b>
    close(pfds[1]);
     c33:	83 ec 0c             	sub    $0xc,%esp
     c36:	ff 75 e4             	push   -0x1c(%ebp)
     c39:	e8 3d 2c 00 00       	call   387b <close>
     c3e:	83 c4 10             	add    $0x10,%esp
    for(;;)
     c41:	eb fe                	jmp    c41 <preempt+0x91>
     c43:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  close(pfds[1]);
     c48:	83 ec 0c             	sub    $0xc,%esp
     c4b:	ff 75 e4             	push   -0x1c(%ebp)
     c4e:	e8 28 2c 00 00       	call   387b <close>
  if(read(pfds[0], buf, sizeof(buf)) != 1){
     c53:	83 c4 0c             	add    $0xc,%esp
     c56:	68 00 20 00 00       	push   $0x2000
     c5b:	68 20 85 00 00       	push   $0x8520
     c60:	ff 75 e0             	push   -0x20(%ebp)
     c63:	e8 03 2c 00 00       	call   386b <read>
     c68:	83 c4 10             	add    $0x10,%esp
     c6b:	83 f8 01             	cmp    $0x1,%eax
     c6e:	75 67                	jne    cd7 <preempt+0x127>
  close(pfds[0]);
     c70:	83 ec 0c             	sub    $0xc,%esp
     c73:	ff 75 e0             	push   -0x20(%ebp)
     c76:	e8 00 2c 00 00       	call   387b <close>
  printf(1, "kill... ");
     c7b:	58                   	pop    %eax
     c7c:	5a                   	pop    %edx
     c7d:	68 6d 40 00 00       	push   $0x406d
     c82:	6a 01                	push   $0x1
     c84:	e8 17 2d 00 00       	call   39a0 <printf>
  kill(pid1);
     c89:	89 1c 24             	mov    %ebx,(%esp)
     c8c:	e8 f2 2b 00 00       	call   3883 <kill>
  kill(pid2);
     c91:	89 34 24             	mov    %esi,(%esp)
     c94:	e8 ea 2b 00 00       	call   3883 <kill>
  kill(pid3);
     c99:	89 3c 24             	mov    %edi,(%esp)
     c9c:	e8 e2 2b 00 00       	call   3883 <kill>
  printf(1, "wait... ");
     ca1:	59                   	pop    %ecx
     ca2:	5b                   	pop    %ebx
     ca3:	68 76 40 00 00       	push   $0x4076
     ca8:	6a 01                	push   $0x1
     caa:	e8 f1 2c 00 00       	call   39a0 <printf>
  wait();
     caf:	e8 a7 2b 00 00       	call   385b <wait>
  wait();
     cb4:	e8 a2 2b 00 00       	call   385b <wait>
  wait();
     cb9:	e8 9d 2b 00 00       	call   385b <wait>
  printf(1, "preempt ok\n");
     cbe:	5e                   	pop    %esi
     cbf:	5f                   	pop    %edi
     cc0:	68 7f 40 00 00       	push   $0x407f
     cc5:	6a 01                	push   $0x1
     cc7:	e8 d4 2c 00 00       	call   39a0 <printf>
     ccc:	83 c4 10             	add    $0x10,%esp
}
     ccf:	8d 65 f4             	lea    -0xc(%ebp),%esp
     cd2:	5b                   	pop    %ebx
     cd3:	5e                   	pop    %esi
     cd4:	5f                   	pop    %edi
     cd5:	5d                   	pop    %ebp
     cd6:	c3                   	ret
    printf(1, "preempt read error");
     cd7:	83 ec 08             	sub    $0x8,%esp
     cda:	68 5a 40 00 00       	push   $0x405a
     cdf:	6a 01                	push   $0x1
     ce1:	e8 ba 2c 00 00       	call   39a0 <printf>
     ce6:	83 c4 10             	add    $0x10,%esp
     ce9:	eb e4                	jmp    ccf <preempt+0x11f>
      printf(1, "preempt write error");
     ceb:	83 ec 08             	sub    $0x8,%esp
     cee:	68 46 40 00 00       	push   $0x4046
     cf3:	6a 01                	push   $0x1
     cf5:	e8 a6 2c 00 00       	call   39a0 <printf>
     cfa:	83 c4 10             	add    $0x10,%esp
     cfd:	e9 31 ff ff ff       	jmp    c33 <preempt+0x83>
     d02:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     d09:	00 
     d0a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00000d10 <exitwait>:
{
     d10:	55                   	push   %ebp
     d11:	89 e5                	mov    %esp,%ebp
     d13:	56                   	push   %esi
     d14:	be 64 00 00 00       	mov    $0x64,%esi
     d19:	53                   	push   %ebx
     d1a:	eb 14                	jmp    d30 <exitwait+0x20>
     d1c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(pid){
     d20:	74 68                	je     d8a <exitwait+0x7a>
      if(wait() != pid){
     d22:	e8 34 2b 00 00       	call   385b <wait>
     d27:	39 d8                	cmp    %ebx,%eax
     d29:	75 2d                	jne    d58 <exitwait+0x48>
  for(i = 0; i < 100; i++){
     d2b:	83 ee 01             	sub    $0x1,%esi
     d2e:	74 41                	je     d71 <exitwait+0x61>
    pid = fork();
     d30:	e8 16 2b 00 00       	call   384b <fork>
     d35:	89 c3                	mov    %eax,%ebx
    if(pid < 0){
     d37:	85 c0                	test   %eax,%eax
     d39:	79 e5                	jns    d20 <exitwait+0x10>
      printf(1, "fork failed\n");
     d3b:	83 ec 08             	sub    $0x8,%esp
     d3e:	68 e9 4b 00 00       	push   $0x4be9
     d43:	6a 01                	push   $0x1
     d45:	e8 56 2c 00 00       	call   39a0 <printf>
      return;
     d4a:	83 c4 10             	add    $0x10,%esp
}
     d4d:	8d 65 f8             	lea    -0x8(%ebp),%esp
     d50:	5b                   	pop    %ebx
     d51:	5e                   	pop    %esi
     d52:	5d                   	pop    %ebp
     d53:	c3                   	ret
     d54:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        printf(1, "wait wrong pid\n");
     d58:	83 ec 08             	sub    $0x8,%esp
     d5b:	68 8b 40 00 00       	push   $0x408b
     d60:	6a 01                	push   $0x1
     d62:	e8 39 2c 00 00       	call   39a0 <printf>
        return;
     d67:	83 c4 10             	add    $0x10,%esp
}
     d6a:	8d 65 f8             	lea    -0x8(%ebp),%esp
     d6d:	5b                   	pop    %ebx
     d6e:	5e                   	pop    %esi
     d6f:	5d                   	pop    %ebp
     d70:	c3                   	ret
  printf(1, "exitwait ok\n");
     d71:	83 ec 08             	sub    $0x8,%esp
     d74:	68 9b 40 00 00       	push   $0x409b
     d79:	6a 01                	push   $0x1
     d7b:	e8 20 2c 00 00       	call   39a0 <printf>
     d80:	83 c4 10             	add    $0x10,%esp
}
     d83:	8d 65 f8             	lea    -0x8(%ebp),%esp
     d86:	5b                   	pop    %ebx
     d87:	5e                   	pop    %esi
     d88:	5d                   	pop    %ebp
     d89:	c3                   	ret
      exit();
     d8a:	e8 c4 2a 00 00       	call   3853 <exit>
     d8f:	90                   	nop

00000d90 <mem>:
{
     d90:	55                   	push   %ebp
     d91:	89 e5                	mov    %esp,%ebp
     d93:	56                   	push   %esi
     d94:	31 f6                	xor    %esi,%esi
     d96:	53                   	push   %ebx
  printf(1, "mem test\n");
     d97:	83 ec 08             	sub    $0x8,%esp
     d9a:	68 a8 40 00 00       	push   $0x40a8
     d9f:	6a 01                	push   $0x1
     da1:	e8 fa 2b 00 00       	call   39a0 <printf>
  ppid = getpid();
     da6:	e8 28 2b 00 00       	call   38d3 <getpid>
     dab:	89 c3                	mov    %eax,%ebx
  if((pid = fork()) == 0){
     dad:	e8 99 2a 00 00       	call   384b <fork>
     db2:	83 c4 10             	add    $0x10,%esp
     db5:	85 c0                	test   %eax,%eax
     db7:	74 0b                	je     dc4 <mem+0x34>
     db9:	e9 8a 00 00 00       	jmp    e48 <mem+0xb8>
     dbe:	66 90                	xchg   %ax,%ax
      *(char**)m2 = m1;
     dc0:	89 30                	mov    %esi,(%eax)
      m1 = m2;
     dc2:	89 c6                	mov    %eax,%esi
    while((m2 = malloc(10001)) != 0){
     dc4:	83 ec 0c             	sub    $0xc,%esp
     dc7:	68 11 27 00 00       	push   $0x2711
     dcc:	e8 ef 2d 00 00       	call   3bc0 <malloc>
     dd1:	83 c4 10             	add    $0x10,%esp
     dd4:	85 c0                	test   %eax,%eax
     dd6:	75 e8                	jne    dc0 <mem+0x30>
    while(m1){
     dd8:	85 f6                	test   %esi,%esi
     dda:	74 18                	je     df4 <mem+0x64>
     ddc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      m2 = *(char**)m1;
     de0:	89 f0                	mov    %esi,%eax
      free(m1);
     de2:	83 ec 0c             	sub    $0xc,%esp
      m2 = *(char**)m1;
     de5:	8b 36                	mov    (%esi),%esi
      free(m1);
     de7:	50                   	push   %eax
     de8:	e8 43 2d 00 00       	call   3b30 <free>
    while(m1){
     ded:	83 c4 10             	add    $0x10,%esp
     df0:	85 f6                	test   %esi,%esi
     df2:	75 ec                	jne    de0 <mem+0x50>
    m1 = malloc(1024*20);
     df4:	83 ec 0c             	sub    $0xc,%esp
     df7:	68 00 50 00 00       	push   $0x5000
     dfc:	e8 bf 2d 00 00       	call   3bc0 <malloc>
    if(m1 == 0){
     e01:	83 c4 10             	add    $0x10,%esp
     e04:	85 c0                	test   %eax,%eax
     e06:	74 20                	je     e28 <mem+0x98>
    free(m1);
     e08:	83 ec 0c             	sub    $0xc,%esp
     e0b:	50                   	push   %eax
     e0c:	e8 1f 2d 00 00       	call   3b30 <free>
    printf(1, "mem ok\n");
     e11:	58                   	pop    %eax
     e12:	5a                   	pop    %edx
     e13:	68 cc 40 00 00       	push   $0x40cc
     e18:	6a 01                	push   $0x1
     e1a:	e8 81 2b 00 00       	call   39a0 <printf>
    exit();
     e1f:	e8 2f 2a 00 00       	call   3853 <exit>
     e24:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      printf(1, "couldn't allocate mem?!!\n");
     e28:	83 ec 08             	sub    $0x8,%esp
     e2b:	68 b2 40 00 00       	push   $0x40b2
     e30:	6a 01                	push   $0x1
     e32:	e8 69 2b 00 00       	call   39a0 <printf>
      kill(ppid);
     e37:	89 1c 24             	mov    %ebx,(%esp)
     e3a:	e8 44 2a 00 00       	call   3883 <kill>
      exit();
     e3f:	e8 0f 2a 00 00       	call   3853 <exit>
     e44:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
}
     e48:	8d 65 f8             	lea    -0x8(%ebp),%esp
     e4b:	5b                   	pop    %ebx
     e4c:	5e                   	pop    %esi
     e4d:	5d                   	pop    %ebp
    wait();
     e4e:	e9 08 2a 00 00       	jmp    385b <wait>
     e53:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     e5a:	00 
     e5b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00000e60 <sharedfd>:
{
     e60:	55                   	push   %ebp
     e61:	89 e5                	mov    %esp,%ebp
     e63:	57                   	push   %edi
     e64:	56                   	push   %esi
     e65:	53                   	push   %ebx
     e66:	83 ec 34             	sub    $0x34,%esp
  printf(1, "sharedfd test\n");
     e69:	68 d4 40 00 00       	push   $0x40d4
     e6e:	6a 01                	push   $0x1
     e70:	e8 2b 2b 00 00       	call   39a0 <printf>
  unlink("sharedfd");
     e75:	c7 04 24 e3 40 00 00 	movl   $0x40e3,(%esp)
     e7c:	e8 22 2a 00 00       	call   38a3 <unlink>
  fd = open("sharedfd", O_CREATE|O_RDWR);
     e81:	5b                   	pop    %ebx
     e82:	5e                   	pop    %esi
     e83:	68 02 02 00 00       	push   $0x202
     e88:	68 e3 40 00 00       	push   $0x40e3
     e8d:	e8 01 2a 00 00       	call   3893 <open>
  if(fd < 0){
     e92:	83 c4 10             	add    $0x10,%esp
     e95:	85 c0                	test   %eax,%eax
     e97:	0f 88 2a 01 00 00    	js     fc7 <sharedfd+0x167>
     e9d:	89 c7                	mov    %eax,%edi
  memset(buf, pid==0?'c':'p', sizeof(buf));
     e9f:	8d 75 de             	lea    -0x22(%ebp),%esi
     ea2:	bb e8 03 00 00       	mov    $0x3e8,%ebx
  pid = fork();
     ea7:	e8 9f 29 00 00       	call   384b <fork>
  memset(buf, pid==0?'c':'p', sizeof(buf));
     eac:	83 f8 01             	cmp    $0x1,%eax
  pid = fork();
     eaf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  memset(buf, pid==0?'c':'p', sizeof(buf));
     eb2:	19 c0                	sbb    %eax,%eax
     eb4:	83 ec 04             	sub    $0x4,%esp
     eb7:	83 e0 f3             	and    $0xfffffff3,%eax
     eba:	6a 0a                	push   $0xa
     ebc:	83 c0 70             	add    $0x70,%eax
     ebf:	50                   	push   %eax
     ec0:	56                   	push   %esi
     ec1:	e8 0a 28 00 00       	call   36d0 <memset>
     ec6:	83 c4 10             	add    $0x10,%esp
     ec9:	eb 0a                	jmp    ed5 <sharedfd+0x75>
     ecb:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  for(i = 0; i < 1000; i++){
     ed0:	83 eb 01             	sub    $0x1,%ebx
     ed3:	74 26                	je     efb <sharedfd+0x9b>
    if(write(fd, buf, sizeof(buf)) != sizeof(buf)){
     ed5:	83 ec 04             	sub    $0x4,%esp
     ed8:	6a 0a                	push   $0xa
     eda:	56                   	push   %esi
     edb:	57                   	push   %edi
     edc:	e8 92 29 00 00       	call   3873 <write>
     ee1:	83 c4 10             	add    $0x10,%esp
     ee4:	83 f8 0a             	cmp    $0xa,%eax
     ee7:	74 e7                	je     ed0 <sharedfd+0x70>
      printf(1, "fstests: write sharedfd failed\n");
     ee9:	83 ec 08             	sub    $0x8,%esp
     eec:	68 bc 4d 00 00       	push   $0x4dbc
     ef1:	6a 01                	push   $0x1
     ef3:	e8 a8 2a 00 00       	call   39a0 <printf>
      break;
     ef8:	83 c4 10             	add    $0x10,%esp
  if(pid == 0)
     efb:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
     efe:	85 c9                	test   %ecx,%ecx
     f00:	0f 84 f5 00 00 00    	je     ffb <sharedfd+0x19b>
    wait();
     f06:	e8 50 29 00 00       	call   385b <wait>
  close(fd);
     f0b:	83 ec 0c             	sub    $0xc,%esp
  nc = np = 0;
     f0e:	31 db                	xor    %ebx,%ebx
  close(fd);
     f10:	57                   	push   %edi
     f11:	8d 7d e8             	lea    -0x18(%ebp),%edi
     f14:	e8 62 29 00 00       	call   387b <close>
  fd = open("sharedfd", 0);
     f19:	58                   	pop    %eax
     f1a:	5a                   	pop    %edx
     f1b:	6a 00                	push   $0x0
     f1d:	68 e3 40 00 00       	push   $0x40e3
     f22:	e8 6c 29 00 00       	call   3893 <open>
  if(fd < 0){
     f27:	83 c4 10             	add    $0x10,%esp
  nc = np = 0;
     f2a:	31 d2                	xor    %edx,%edx
  fd = open("sharedfd", 0);
     f2c:	89 45 d0             	mov    %eax,-0x30(%ebp)
  if(fd < 0){
     f2f:	85 c0                	test   %eax,%eax
     f31:	0f 88 aa 00 00 00    	js     fe1 <sharedfd+0x181>
     f37:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
     f3e:	00 
     f3f:	90                   	nop
  while((n = read(fd, buf, sizeof(buf))) > 0){
     f40:	83 ec 04             	sub    $0x4,%esp
     f43:	89 55 d4             	mov    %edx,-0x2c(%ebp)
     f46:	6a 0a                	push   $0xa
     f48:	56                   	push   %esi
     f49:	ff 75 d0             	push   -0x30(%ebp)
     f4c:	e8 1a 29 00 00       	call   386b <read>
     f51:	83 c4 10             	add    $0x10,%esp
     f54:	85 c0                	test   %eax,%eax
     f56:	7e 28                	jle    f80 <sharedfd+0x120>
     f58:	8b 55 d4             	mov    -0x2c(%ebp),%edx
     f5b:	89 f0                	mov    %esi,%eax
     f5d:	eb 13                	jmp    f72 <sharedfd+0x112>
     f5f:	90                   	nop
        np++;
     f60:	80 f9 70             	cmp    $0x70,%cl
     f63:	0f 94 c1             	sete   %cl
     f66:	0f b6 c9             	movzbl %cl,%ecx
     f69:	01 cb                	add    %ecx,%ebx
    for(i = 0; i < sizeof(buf); i++){
     f6b:	83 c0 01             	add    $0x1,%eax
     f6e:	39 c7                	cmp    %eax,%edi
     f70:	74 ce                	je     f40 <sharedfd+0xe0>
      if(buf[i] == 'c')
     f72:	0f b6 08             	movzbl (%eax),%ecx
     f75:	80 f9 63             	cmp    $0x63,%cl
     f78:	75 e6                	jne    f60 <sharedfd+0x100>
        nc++;
     f7a:	83 c2 01             	add    $0x1,%edx
      if(buf[i] == 'p')
     f7d:	eb ec                	jmp    f6b <sharedfd+0x10b>
     f7f:	90                   	nop
  close(fd);
     f80:	83 ec 0c             	sub    $0xc,%esp
     f83:	ff 75 d0             	push   -0x30(%ebp)
     f86:	e8 f0 28 00 00       	call   387b <close>
  unlink("sharedfd");
     f8b:	c7 04 24 e3 40 00 00 	movl   $0x40e3,(%esp)
     f92:	e8 0c 29 00 00       	call   38a3 <unlink>
  if(nc == 10000 && np == 10000){
     f97:	8b 55 d4             	mov    -0x2c(%ebp),%edx
     f9a:	83 c4 10             	add    $0x10,%esp
     f9d:	81 fa 10 27 00 00    	cmp    $0x2710,%edx
     fa3:	75 5b                	jne    1000 <sharedfd+0x1a0>
     fa5:	81 fb 10 27 00 00    	cmp    $0x2710,%ebx
     fab:	75 53                	jne    1000 <sharedfd+0x1a0>
    printf(1, "sharedfd ok\n");
     fad:	83 ec 08             	sub    $0x8,%esp
     fb0:	68 ec 40 00 00       	push   $0x40ec
     fb5:	6a 01                	push   $0x1
     fb7:	e8 e4 29 00 00       	call   39a0 <printf>
     fbc:	83 c4 10             	add    $0x10,%esp
}
     fbf:	8d 65 f4             	lea    -0xc(%ebp),%esp
     fc2:	5b                   	pop    %ebx
     fc3:	5e                   	pop    %esi
     fc4:	5f                   	pop    %edi
     fc5:	5d                   	pop    %ebp
     fc6:	c3                   	ret
    printf(1, "fstests: cannot open sharedfd for writing");
     fc7:	83 ec 08             	sub    $0x8,%esp
     fca:	68 90 4d 00 00       	push   $0x4d90
     fcf:	6a 01                	push   $0x1
     fd1:	e8 ca 29 00 00       	call   39a0 <printf>
    return;
     fd6:	83 c4 10             	add    $0x10,%esp
}
     fd9:	8d 65 f4             	lea    -0xc(%ebp),%esp
     fdc:	5b                   	pop    %ebx
     fdd:	5e                   	pop    %esi
     fde:	5f                   	pop    %edi
     fdf:	5d                   	pop    %ebp
     fe0:	c3                   	ret
    printf(1, "fstests: cannot open sharedfd for reading\n");
     fe1:	83 ec 08             	sub    $0x8,%esp
     fe4:	68 dc 4d 00 00       	push   $0x4ddc
     fe9:	6a 01                	push   $0x1
     feb:	e8 b0 29 00 00       	call   39a0 <printf>
    return;
     ff0:	83 c4 10             	add    $0x10,%esp
}
     ff3:	8d 65 f4             	lea    -0xc(%ebp),%esp
     ff6:	5b                   	pop    %ebx
     ff7:	5e                   	pop    %esi
     ff8:	5f                   	pop    %edi
     ff9:	5d                   	pop    %ebp
     ffa:	c3                   	ret
    exit();
     ffb:	e8 53 28 00 00       	call   3853 <exit>
    printf(1, "sharedfd oops %d %d\n", nc, np);
    1000:	53                   	push   %ebx
    1001:	52                   	push   %edx
    1002:	68 f9 40 00 00       	push   $0x40f9
    1007:	6a 01                	push   $0x1
    1009:	e8 92 29 00 00       	call   39a0 <printf>
    exit();
    100e:	e8 40 28 00 00       	call   3853 <exit>
    1013:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    101a:	00 
    101b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00001020 <fourfiles>:
{
    1020:	55                   	push   %ebp
    1021:	89 e5                	mov    %esp,%ebp
    1023:	57                   	push   %edi
    1024:	56                   	push   %esi
    1025:	53                   	push   %ebx
  for(pi = 0; pi < 4; pi++){
    1026:	31 db                	xor    %ebx,%ebx
{
    1028:	83 ec 34             	sub    $0x34,%esp
  char *names[] = { "f0", "f1", "f2", "f3" };
    102b:	c7 45 d8 0e 41 00 00 	movl   $0x410e,-0x28(%ebp)
    1032:	c7 45 dc 57 42 00 00 	movl   $0x4257,-0x24(%ebp)
    1039:	c7 45 e0 5b 42 00 00 	movl   $0x425b,-0x20(%ebp)
    1040:	c7 45 e4 11 41 00 00 	movl   $0x4111,-0x1c(%ebp)
  printf(1, "fourfiles test\n");
    1047:	68 14 41 00 00       	push   $0x4114
    104c:	6a 01                	push   $0x1
    104e:	e8 4d 29 00 00       	call   39a0 <printf>
    1053:	83 c4 10             	add    $0x10,%esp
    fname = names[pi];
    1056:	8b 74 9d d8          	mov    -0x28(%ebp,%ebx,4),%esi
    unlink(fname);
    105a:	83 ec 0c             	sub    $0xc,%esp
    105d:	56                   	push   %esi
    105e:	e8 40 28 00 00       	call   38a3 <unlink>
    pid = fork();
    1063:	e8 e3 27 00 00       	call   384b <fork>
    if(pid < 0){
    1068:	83 c4 10             	add    $0x10,%esp
    106b:	85 c0                	test   %eax,%eax
    106d:	0f 88 6d 01 00 00    	js     11e0 <fourfiles+0x1c0>
    if(pid == 0){
    1073:	0f 84 f0 00 00 00    	je     1169 <fourfiles+0x149>
  for(pi = 0; pi < 4; pi++){
    1079:	83 c3 01             	add    $0x1,%ebx
    107c:	83 fb 04             	cmp    $0x4,%ebx
    107f:	75 d5                	jne    1056 <fourfiles+0x36>
    wait();
    1081:	e8 d5 27 00 00       	call   385b <wait>
    1086:	31 f6                	xor    %esi,%esi
    1088:	e8 ce 27 00 00       	call   385b <wait>
    108d:	e8 c9 27 00 00       	call   385b <wait>
    1092:	e8 c4 27 00 00       	call   385b <wait>
    fname = names[i];
    1097:	8b 44 b5 d8          	mov    -0x28(%ebp,%esi,4),%eax
    fd = open(fname, 0);
    109b:	83 ec 08             	sub    $0x8,%esp
    109e:	89 f3                	mov    %esi,%ebx
    total = 0;
    10a0:	31 ff                	xor    %edi,%edi
    10a2:	83 f3 01             	xor    $0x1,%ebx
    fname = names[i];
    10a5:	89 45 d0             	mov    %eax,-0x30(%ebp)
    fd = open(fname, 0);
    10a8:	6a 00                	push   $0x0
    10aa:	50                   	push   %eax
    10ab:	e8 e3 27 00 00       	call   3893 <open>
    while((n = read(fd, buf, sizeof(buf))) > 0){
    10b0:	83 c4 10             	add    $0x10,%esp
    10b3:	89 75 cc             	mov    %esi,-0x34(%ebp)
    10b6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
    10b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    10c0:	83 ec 04             	sub    $0x4,%esp
    10c3:	68 00 20 00 00       	push   $0x2000
    10c8:	68 20 85 00 00       	push   $0x8520
    10cd:	ff 75 d4             	push   -0x2c(%ebp)
    10d0:	e8 96 27 00 00       	call   386b <read>
    10d5:	83 c4 10             	add    $0x10,%esp
    10d8:	89 c6                	mov    %eax,%esi
    10da:	85 c0                	test   %eax,%eax
    10dc:	7e 23                	jle    1101 <fourfiles+0xe1>
      for(j = 0; j < n; j++){
    10de:	31 d2                	xor    %edx,%edx
        if(buf[j] != '0'+i){
    10e0:	89 d8                	mov    %ebx,%eax
    10e2:	0f be 8a 20 85 00 00 	movsbl 0x8520(%edx),%ecx
    10e9:	c1 e0 1f             	shl    $0x1f,%eax
    10ec:	c1 f8 1f             	sar    $0x1f,%eax
    10ef:	83 c0 31             	add    $0x31,%eax
    10f2:	39 c1                	cmp    %eax,%ecx
    10f4:	75 5f                	jne    1155 <fourfiles+0x135>
      for(j = 0; j < n; j++){
    10f6:	83 c2 01             	add    $0x1,%edx
    10f9:	39 d6                	cmp    %edx,%esi
    10fb:	75 e3                	jne    10e0 <fourfiles+0xc0>
      total += n;
    10fd:	01 f7                	add    %esi,%edi
    10ff:	eb bf                	jmp    10c0 <fourfiles+0xa0>
    close(fd);
    1101:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
    1104:	83 ec 0c             	sub    $0xc,%esp
    1107:	8b 75 cc             	mov    -0x34(%ebp),%esi
    110a:	51                   	push   %ecx
    110b:	e8 6b 27 00 00       	call   387b <close>
    if(total != 12*500){
    1110:	83 c4 10             	add    $0x10,%esp
    1113:	81 ff 70 17 00 00    	cmp    $0x1770,%edi
    1119:	0f 85 d5 00 00 00    	jne    11f4 <fourfiles+0x1d4>
    unlink(fname);
    111f:	83 ec 0c             	sub    $0xc,%esp
    1122:	ff 75 d0             	push   -0x30(%ebp)
    1125:	e8 79 27 00 00       	call   38a3 <unlink>
  for(i = 0; i < 2; i++){
    112a:	83 c4 10             	add    $0x10,%esp
    112d:	85 f6                	test   %esi,%esi
    112f:	75 0a                	jne    113b <fourfiles+0x11b>
    1131:	be 01 00 00 00       	mov    $0x1,%esi
    1136:	e9 5c ff ff ff       	jmp    1097 <fourfiles+0x77>
  printf(1, "fourfiles ok\n");
    113b:	83 ec 08             	sub    $0x8,%esp
    113e:	68 52 41 00 00       	push   $0x4152
    1143:	6a 01                	push   $0x1
    1145:	e8 56 28 00 00       	call   39a0 <printf>
}
    114a:	83 c4 10             	add    $0x10,%esp
    114d:	8d 65 f4             	lea    -0xc(%ebp),%esp
    1150:	5b                   	pop    %ebx
    1151:	5e                   	pop    %esi
    1152:	5f                   	pop    %edi
    1153:	5d                   	pop    %ebp
    1154:	c3                   	ret
          printf(1, "wrong char\n");
    1155:	83 ec 08             	sub    $0x8,%esp
    1158:	68 35 41 00 00       	push   $0x4135
    115d:	6a 01                	push   $0x1
    115f:	e8 3c 28 00 00       	call   39a0 <printf>
          exit();
    1164:	e8 ea 26 00 00       	call   3853 <exit>
      fd = open(fname, O_CREATE | O_RDWR);
    1169:	83 ec 08             	sub    $0x8,%esp
    116c:	68 02 02 00 00       	push   $0x202
    1171:	56                   	push   %esi
    1172:	e8 1c 27 00 00       	call   3893 <open>
      if(fd < 0){
    1177:	83 c4 10             	add    $0x10,%esp
      fd = open(fname, O_CREATE | O_RDWR);
    117a:	89 c6                	mov    %eax,%esi
      if(fd < 0){
    117c:	85 c0                	test   %eax,%eax
    117e:	78 45                	js     11c5 <fourfiles+0x1a5>
      memset(buf, '0'+pi, 512);
    1180:	83 ec 04             	sub    $0x4,%esp
    1183:	83 c3 30             	add    $0x30,%ebx
    1186:	68 00 02 00 00       	push   $0x200
    118b:	53                   	push   %ebx
    118c:	bb 0c 00 00 00       	mov    $0xc,%ebx
    1191:	68 20 85 00 00       	push   $0x8520
    1196:	e8 35 25 00 00       	call   36d0 <memset>
    119b:	83 c4 10             	add    $0x10,%esp
        if((n = write(fd, buf, 500)) != 500){
    119e:	83 ec 04             	sub    $0x4,%esp
    11a1:	68 f4 01 00 00       	push   $0x1f4
    11a6:	68 20 85 00 00       	push   $0x8520
    11ab:	56                   	push   %esi
    11ac:	e8 c2 26 00 00       	call   3873 <write>
    11b1:	83 c4 10             	add    $0x10,%esp
    11b4:	3d f4 01 00 00       	cmp    $0x1f4,%eax
    11b9:	75 4c                	jne    1207 <fourfiles+0x1e7>
      for(i = 0; i < 12; i++){
    11bb:	83 eb 01             	sub    $0x1,%ebx
    11be:	75 de                	jne    119e <fourfiles+0x17e>
      exit();
    11c0:	e8 8e 26 00 00       	call   3853 <exit>
        printf(1, "create failed\n");
    11c5:	51                   	push   %ecx
    11c6:	51                   	push   %ecx
    11c7:	68 af 43 00 00       	push   $0x43af
    11cc:	6a 01                	push   $0x1
    11ce:	e8 cd 27 00 00       	call   39a0 <printf>
        exit();
    11d3:	e8 7b 26 00 00       	call   3853 <exit>
    11d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    11df:	00 
      printf(1, "fork failed\n");
    11e0:	83 ec 08             	sub    $0x8,%esp
    11e3:	68 e9 4b 00 00       	push   $0x4be9
    11e8:	6a 01                	push   $0x1
    11ea:	e8 b1 27 00 00       	call   39a0 <printf>
      exit();
    11ef:	e8 5f 26 00 00       	call   3853 <exit>
      printf(1, "wrong length %d\n", total);
    11f4:	50                   	push   %eax
    11f5:	57                   	push   %edi
    11f6:	68 41 41 00 00       	push   $0x4141
    11fb:	6a 01                	push   $0x1
    11fd:	e8 9e 27 00 00       	call   39a0 <printf>
      exit();
    1202:	e8 4c 26 00 00       	call   3853 <exit>
          printf(1, "write failed %d\n", n);
    1207:	52                   	push   %edx
    1208:	50                   	push   %eax
    1209:	68 24 41 00 00       	push   $0x4124
    120e:	6a 01                	push   $0x1
    1210:	e8 8b 27 00 00       	call   39a0 <printf>
          exit();
    1215:	e8 39 26 00 00       	call   3853 <exit>
    121a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00001220 <createdelete>:
{
    1220:	55                   	push   %ebp
    1221:	89 e5                	mov    %esp,%ebp
    1223:	57                   	push   %edi
    1224:	56                   	push   %esi
  for(pi = 0; pi < 4; pi++){
    1225:	31 f6                	xor    %esi,%esi
{
    1227:	53                   	push   %ebx
    1228:	83 ec 44             	sub    $0x44,%esp
  printf(1, "createdelete test\n");
    122b:	68 60 41 00 00       	push   $0x4160
    1230:	6a 01                	push   $0x1
    1232:	e8 69 27 00 00       	call   39a0 <printf>
    1237:	83 c4 10             	add    $0x10,%esp
    pid = fork();
    123a:	e8 0c 26 00 00       	call   384b <fork>
    123f:	89 c3                	mov    %eax,%ebx
    if(pid < 0){
    1241:	85 c0                	test   %eax,%eax
    1243:	0f 88 ac 01 00 00    	js     13f5 <createdelete+0x1d5>
    if(pid == 0){
    1249:	0f 84 01 01 00 00    	je     1350 <createdelete+0x130>
  for(pi = 0; pi < 4; pi++){
    124f:	83 c6 01             	add    $0x1,%esi
    1252:	83 fe 04             	cmp    $0x4,%esi
    1255:	75 e3                	jne    123a <createdelete+0x1a>
    wait();
    1257:	e8 ff 25 00 00       	call   385b <wait>
  for(i = 0; i < N; i++){
    125c:	31 ff                	xor    %edi,%edi
    125e:	8d 75 c8             	lea    -0x38(%ebp),%esi
    wait();
    1261:	e8 f5 25 00 00       	call   385b <wait>
    1266:	e8 f0 25 00 00       	call   385b <wait>
    126b:	e8 eb 25 00 00       	call   385b <wait>
  name[0] = name[1] = name[2] = 0;
    1270:	c6 45 ca 00          	movb   $0x0,-0x36(%ebp)
  for(i = 0; i < N; i++){
    1274:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      if((i == 0 || i >= N/2) && fd < 0){
    1278:	85 ff                	test   %edi,%edi
      name[1] = '0' + i;
    127a:	8d 47 30             	lea    0x30(%edi),%eax
      if((i == 0 || i >= N/2) && fd < 0){
    127d:	bb 70 00 00 00       	mov    $0x70,%ebx
    1282:	0f 94 c2             	sete   %dl
    1285:	83 ff 09             	cmp    $0x9,%edi
      name[1] = '0' + i;
    1288:	88 45 c6             	mov    %al,-0x3a(%ebp)
      if((i == 0 || i >= N/2) && fd < 0){
    128b:	0f 9f c0             	setg   %al
    128e:	09 c2                	or     %eax,%edx
    1290:	88 55 c7             	mov    %dl,-0x39(%ebp)
      name[1] = '0' + i;
    1293:	0f b6 45 c6          	movzbl -0x3a(%ebp),%eax
      fd = open(name, 0);
    1297:	83 ec 08             	sub    $0x8,%esp
      name[0] = 'p' + pi;
    129a:	88 5d c8             	mov    %bl,-0x38(%ebp)
      name[1] = '0' + i;
    129d:	88 45 c9             	mov    %al,-0x37(%ebp)
      fd = open(name, 0);
    12a0:	6a 00                	push   $0x0
    12a2:	56                   	push   %esi
    12a3:	e8 eb 25 00 00       	call   3893 <open>
      if((i == 0 || i >= N/2) && fd < 0){
    12a8:	83 c4 10             	add    $0x10,%esp
    12ab:	80 7d c7 00          	cmpb   $0x0,-0x39(%ebp)
    12af:	74 7f                	je     1330 <createdelete+0x110>
    12b1:	85 c0                	test   %eax,%eax
    12b3:	0f 88 27 01 00 00    	js     13e0 <createdelete+0x1c0>
        close(fd);
    12b9:	83 ec 0c             	sub    $0xc,%esp
    12bc:	50                   	push   %eax
    12bd:	e8 b9 25 00 00       	call   387b <close>
    12c2:	83 c4 10             	add    $0x10,%esp
    for(pi = 0; pi < 4; pi++){
    12c5:	83 c3 01             	add    $0x1,%ebx
    12c8:	80 fb 74             	cmp    $0x74,%bl
    12cb:	75 c6                	jne    1293 <createdelete+0x73>
  for(i = 0; i < N; i++){
    12cd:	83 c7 01             	add    $0x1,%edi
    12d0:	83 ff 14             	cmp    $0x14,%edi
    12d3:	75 a3                	jne    1278 <createdelete+0x58>
    12d5:	bf 70 00 00 00       	mov    $0x70,%edi
    12da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      name[1] = '0' + i;
    12e0:	8d 47 c0             	lea    -0x40(%edi),%eax
    12e3:	bb 04 00 00 00       	mov    $0x4,%ebx
    12e8:	88 45 c7             	mov    %al,-0x39(%ebp)
      name[0] = 'p' + i;
    12eb:	89 f8                	mov    %edi,%eax
      unlink(name);
    12ed:	83 ec 0c             	sub    $0xc,%esp
      name[0] = 'p' + i;
    12f0:	88 45 c8             	mov    %al,-0x38(%ebp)
      name[1] = '0' + i;
    12f3:	0f b6 45 c7          	movzbl -0x39(%ebp),%eax
    12f7:	88 45 c9             	mov    %al,-0x37(%ebp)
      unlink(name);
    12fa:	56                   	push   %esi
    12fb:	e8 a3 25 00 00       	call   38a3 <unlink>
    for(pi = 0; pi < 4; pi++){
    1300:	83 c4 10             	add    $0x10,%esp
    1303:	83 eb 01             	sub    $0x1,%ebx
    1306:	75 e3                	jne    12eb <createdelete+0xcb>
  for(i = 0; i < N; i++){
    1308:	83 c7 01             	add    $0x1,%edi
    130b:	89 f8                	mov    %edi,%eax
    130d:	3c 84                	cmp    $0x84,%al
    130f:	75 cf                	jne    12e0 <createdelete+0xc0>
  printf(1, "createdelete ok\n");
    1311:	83 ec 08             	sub    $0x8,%esp
    1314:	68 73 41 00 00       	push   $0x4173
    1319:	6a 01                	push   $0x1
    131b:	e8 80 26 00 00       	call   39a0 <printf>
}
    1320:	83 c4 10             	add    $0x10,%esp
    1323:	8d 65 f4             	lea    -0xc(%ebp),%esp
    1326:	5b                   	pop    %ebx
    1327:	5e                   	pop    %esi
    1328:	5f                   	pop    %edi
    1329:	5d                   	pop    %ebp
    132a:	c3                   	ret
    132b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      } else if((i >= 1 && i < N/2) && fd >= 0){
    1330:	85 c0                	test   %eax,%eax
    1332:	78 91                	js     12c5 <createdelete+0xa5>
        printf(1, "oops createdelete %s did exist\n", name);
    1334:	50                   	push   %eax
    1335:	56                   	push   %esi
    1336:	68 2c 4e 00 00       	push   $0x4e2c
    133b:	6a 01                	push   $0x1
    133d:	e8 5e 26 00 00       	call   39a0 <printf>
        exit();
    1342:	e8 0c 25 00 00       	call   3853 <exit>
    1347:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    134e:	00 
    134f:	90                   	nop
      name[0] = 'p' + pi;
    1350:	8d 46 70             	lea    0x70(%esi),%eax
      name[2] = '\0';
    1353:	c6 45 ca 00          	movb   $0x0,-0x36(%ebp)
    1357:	8d 75 c8             	lea    -0x38(%ebp),%esi
      name[0] = 'p' + pi;
    135a:	88 45 c8             	mov    %al,-0x38(%ebp)
      for(i = 0; i < N; i++){
    135d:	8d 76 00             	lea    0x0(%esi),%esi
        fd = open(name, O_CREATE | O_RDWR);
    1360:	83 ec 08             	sub    $0x8,%esp
        name[1] = '0' + i;
    1363:	8d 43 30             	lea    0x30(%ebx),%eax
    1366:	88 45 c9             	mov    %al,-0x37(%ebp)
        fd = open(name, O_CREATE | O_RDWR);
    1369:	68 02 02 00 00       	push   $0x202
    136e:	56                   	push   %esi
    136f:	e8 1f 25 00 00       	call   3893 <open>
        if(fd < 0){
    1374:	83 c4 10             	add    $0x10,%esp
    1377:	85 c0                	test   %eax,%eax
    1379:	0f 88 8a 00 00 00    	js     1409 <createdelete+0x1e9>
        close(fd);
    137f:	83 ec 0c             	sub    $0xc,%esp
    1382:	50                   	push   %eax
    1383:	e8 f3 24 00 00       	call   387b <close>
        if(i > 0 && (i % 2 ) == 0){
    1388:	83 c4 10             	add    $0x10,%esp
    138b:	85 db                	test   %ebx,%ebx
    138d:	74 19                	je     13a8 <createdelete+0x188>
    138f:	f6 c3 01             	test   $0x1,%bl
    1392:	74 1b                	je     13af <createdelete+0x18f>
      for(i = 0; i < N; i++){
    1394:	83 c3 01             	add    $0x1,%ebx
    1397:	83 fb 14             	cmp    $0x14,%ebx
    139a:	75 c4                	jne    1360 <createdelete+0x140>
      exit();
    139c:	e8 b2 24 00 00       	call   3853 <exit>
    13a1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
      for(i = 0; i < N; i++){
    13a8:	bb 01 00 00 00       	mov    $0x1,%ebx
    13ad:	eb b1                	jmp    1360 <createdelete+0x140>
          name[1] = '0' + (i / 2);
    13af:	89 d8                	mov    %ebx,%eax
          if(unlink(name) < 0){
    13b1:	83 ec 0c             	sub    $0xc,%esp
          name[1] = '0' + (i / 2);
    13b4:	d1 f8                	sar    $1,%eax
    13b6:	83 c0 30             	add    $0x30,%eax
    13b9:	88 45 c9             	mov    %al,-0x37(%ebp)
          if(unlink(name) < 0){
    13bc:	56                   	push   %esi
    13bd:	e8 e1 24 00 00       	call   38a3 <unlink>
    13c2:	83 c4 10             	add    $0x10,%esp
    13c5:	85 c0                	test   %eax,%eax
    13c7:	79 cb                	jns    1394 <createdelete+0x174>
            printf(1, "unlink failed\n");
    13c9:	52                   	push   %edx
    13ca:	52                   	push   %edx
    13cb:	68 61 3d 00 00       	push   $0x3d61
    13d0:	6a 01                	push   $0x1
    13d2:	e8 c9 25 00 00       	call   39a0 <printf>
            exit();
    13d7:	e8 77 24 00 00       	call   3853 <exit>
    13dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
        printf(1, "oops createdelete %s didn't exist\n", name);
    13e0:	83 ec 04             	sub    $0x4,%esp
    13e3:	56                   	push   %esi
    13e4:	68 08 4e 00 00       	push   $0x4e08
    13e9:	6a 01                	push   $0x1
    13eb:	e8 b0 25 00 00       	call   39a0 <printf>
        exit();
    13f0:	e8 5e 24 00 00       	call   3853 <exit>
      printf(1, "fork failed\n");
    13f5:	83 ec 08             	sub    $0x8,%esp
    13f8:	68 e9 4b 00 00       	push   $0x4be9
    13fd:	6a 01                	push   $0x1
    13ff:	e8 9c 25 00 00       	call   39a0 <printf>
      exit();
    1404:	e8 4a 24 00 00       	call   3853 <exit>
          printf(1, "create failed\n");
    1409:	83 ec 08             	sub    $0x8,%esp
    140c:	68 af 43 00 00       	push   $0x43af
    1411:	6a 01                	push   $0x1
    1413:	e8 88 25 00 00       	call   39a0 <printf>
          exit();
    1418:	e8 36 24 00 00       	call   3853 <exit>
    141d:	8d 76 00             	lea    0x0(%esi),%esi

00001420 <unlinkread>:
{
    1420:	55                   	push   %ebp
    1421:	89 e5                	mov    %esp,%ebp
    1423:	56                   	push   %esi
    1424:	53                   	push   %ebx
  printf(1, "unlinkread test\n");
    1425:	83 ec 08             	sub    $0x8,%esp
    1428:	68 84 41 00 00       	push   $0x4184
    142d:	6a 01                	push   $0x1
    142f:	e8 6c 25 00 00       	call   39a0 <printf>
  fd = open("unlinkread", O_CREATE | O_RDWR);
    1434:	5b                   	pop    %ebx
    1435:	5e                   	pop    %esi
    1436:	68 02 02 00 00       	push   $0x202
    143b:	68 95 41 00 00       	push   $0x4195
    1440:	e8 4e 24 00 00       	call   3893 <open>
  if(fd < 0){
    1445:	83 c4 10             	add    $0x10,%esp
    1448:	85 c0                	test   %eax,%eax
    144a:	0f 88 e6 00 00 00    	js     1536 <unlinkread+0x116>
  write(fd, "hello", 5);
    1450:	83 ec 04             	sub    $0x4,%esp
    1453:	89 c3                	mov    %eax,%ebx
    1455:	6a 05                	push   $0x5
    1457:	68 ba 41 00 00       	push   $0x41ba
    145c:	50                   	push   %eax
    145d:	e8 11 24 00 00       	call   3873 <write>
  close(fd);
    1462:	89 1c 24             	mov    %ebx,(%esp)
    1465:	e8 11 24 00 00       	call   387b <close>
  fd = open("unlinkread", O_RDWR);
    146a:	58                   	pop    %eax
    146b:	5a                   	pop    %edx
    146c:	6a 02                	push   $0x2
    146e:	68 95 41 00 00       	push   $0x4195
    1473:	e8 1b 24 00 00       	call   3893 <open>
  if(fd < 0){
    1478:	83 c4 10             	add    $0x10,%esp
  fd = open("unlinkread", O_RDWR);
    147b:	89 c3                	mov    %eax,%ebx
  if(fd < 0){
    147d:	85 c0                	test   %eax,%eax
    147f:	0f 88 10 01 00 00    	js     1595 <unlinkread+0x175>
  if(unlink("unlinkread") != 0){
    1485:	83 ec 0c             	sub    $0xc,%esp
    1488:	68 95 41 00 00       	push   $0x4195
    148d:	e8 11 24 00 00       	call   38a3 <unlink>
    1492:	83 c4 10             	add    $0x10,%esp
    1495:	85 c0                	test   %eax,%eax
    1497:	0f 85 e5 00 00 00    	jne    1582 <unlinkread+0x162>
  fd1 = open("unlinkread", O_CREATE | O_RDWR);
    149d:	83 ec 08             	sub    $0x8,%esp
    14a0:	68 02 02 00 00       	push   $0x202
    14a5:	68 95 41 00 00       	push   $0x4195
    14aa:	e8 e4 23 00 00       	call   3893 <open>
  write(fd1, "yyy", 3);
    14af:	83 c4 0c             	add    $0xc,%esp
    14b2:	6a 03                	push   $0x3
  fd1 = open("unlinkread", O_CREATE | O_RDWR);
    14b4:	89 c6                	mov    %eax,%esi
  write(fd1, "yyy", 3);
    14b6:	68 f2 41 00 00       	push   $0x41f2
    14bb:	50                   	push   %eax
    14bc:	e8 b2 23 00 00       	call   3873 <write>
  close(fd1);
    14c1:	89 34 24             	mov    %esi,(%esp)
    14c4:	e8 b2 23 00 00       	call   387b <close>
  if(read(fd, buf, sizeof(buf)) != 5){
    14c9:	83 c4 0c             	add    $0xc,%esp
    14cc:	68 00 20 00 00       	push   $0x2000
    14d1:	68 20 85 00 00       	push   $0x8520
    14d6:	53                   	push   %ebx
    14d7:	e8 8f 23 00 00       	call   386b <read>
    14dc:	83 c4 10             	add    $0x10,%esp
    14df:	83 f8 05             	cmp    $0x5,%eax
    14e2:	0f 85 87 00 00 00    	jne    156f <unlinkread+0x14f>
  if(buf[0] != 'h'){
    14e8:	80 3d 20 85 00 00 68 	cmpb   $0x68,0x8520
    14ef:	75 6b                	jne    155c <unlinkread+0x13c>
  if(write(fd, buf, 10) != 10){
    14f1:	83 ec 04             	sub    $0x4,%esp
    14f4:	6a 0a                	push   $0xa
    14f6:	68 20 85 00 00       	push   $0x8520
    14fb:	53                   	push   %ebx
    14fc:	e8 72 23 00 00       	call   3873 <write>
    1501:	83 c4 10             	add    $0x10,%esp
    1504:	83 f8 0a             	cmp    $0xa,%eax
    1507:	75 40                	jne    1549 <unlinkread+0x129>
  close(fd);
    1509:	83 ec 0c             	sub    $0xc,%esp
    150c:	53                   	push   %ebx
    150d:	e8 69 23 00 00       	call   387b <close>
  unlink("unlinkread");
    1512:	c7 04 24 95 41 00 00 	movl   $0x4195,(%esp)
    1519:	e8 85 23 00 00       	call   38a3 <unlink>
  printf(1, "unlinkread ok\n");
    151e:	58                   	pop    %eax
    151f:	5a                   	pop    %edx
    1520:	68 3d 42 00 00       	push   $0x423d
    1525:	6a 01                	push   $0x1
    1527:	e8 74 24 00 00       	call   39a0 <printf>
}
    152c:	83 c4 10             	add    $0x10,%esp
    152f:	8d 65 f8             	lea    -0x8(%ebp),%esp
    1532:	5b                   	pop    %ebx
    1533:	5e                   	pop    %esi
    1534:	5d                   	pop    %ebp
    1535:	c3                   	ret
    printf(1, "create unlinkread failed\n");
    1536:	51                   	push   %ecx
    1537:	51                   	push   %ecx
    1538:	68 a0 41 00 00       	push   $0x41a0
    153d:	6a 01                	push   $0x1
    153f:	e8 5c 24 00 00       	call   39a0 <printf>
    exit();
    1544:	e8 0a 23 00 00       	call   3853 <exit>
    printf(1, "unlinkread write failed\n");
    1549:	51                   	push   %ecx
    154a:	51                   	push   %ecx
    154b:	68 24 42 00 00       	push   $0x4224
    1550:	6a 01                	push   $0x1
    1552:	e8 49 24 00 00       	call   39a0 <printf>
    exit();
    1557:	e8 f7 22 00 00       	call   3853 <exit>
    printf(1, "unlinkread wrong data\n");
    155c:	53                   	push   %ebx
    155d:	53                   	push   %ebx
    155e:	68 0d 42 00 00       	push   $0x420d
    1563:	6a 01                	push   $0x1
    1565:	e8 36 24 00 00       	call   39a0 <printf>
    exit();
    156a:	e8 e4 22 00 00       	call   3853 <exit>
    printf(1, "unlinkread read failed");
    156f:	56                   	push   %esi
    1570:	56                   	push   %esi
    1571:	68 f6 41 00 00       	push   $0x41f6
    1576:	6a 01                	push   $0x1
    1578:	e8 23 24 00 00       	call   39a0 <printf>
    exit();
    157d:	e8 d1 22 00 00       	call   3853 <exit>
    printf(1, "unlink unlinkread failed\n");
    1582:	50                   	push   %eax
    1583:	50                   	push   %eax
    1584:	68 d8 41 00 00       	push   $0x41d8
    1589:	6a 01                	push   $0x1
    158b:	e8 10 24 00 00       	call   39a0 <printf>
    exit();
    1590:	e8 be 22 00 00       	call   3853 <exit>
    printf(1, "open unlinkread failed\n");
    1595:	50                   	push   %eax
    1596:	50                   	push   %eax
    1597:	68 c0 41 00 00       	push   $0x41c0
    159c:	6a 01                	push   $0x1
    159e:	e8 fd 23 00 00       	call   39a0 <printf>
    exit();
    15a3:	e8 ab 22 00 00       	call   3853 <exit>
    15a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    15af:	00 

000015b0 <linktest>:
{
    15b0:	55                   	push   %ebp
    15b1:	89 e5                	mov    %esp,%ebp
    15b3:	53                   	push   %ebx
    15b4:	83 ec 0c             	sub    $0xc,%esp
  printf(1, "linktest\n");
    15b7:	68 4c 42 00 00       	push   $0x424c
    15bc:	6a 01                	push   $0x1
    15be:	e8 dd 23 00 00       	call   39a0 <printf>
  unlink("lf1");
    15c3:	c7 04 24 56 42 00 00 	movl   $0x4256,(%esp)
    15ca:	e8 d4 22 00 00       	call   38a3 <unlink>
  unlink("lf2");
    15cf:	c7 04 24 5a 42 00 00 	movl   $0x425a,(%esp)
    15d6:	e8 c8 22 00 00       	call   38a3 <unlink>
  fd = open("lf1", O_CREATE|O_RDWR);
    15db:	58                   	pop    %eax
    15dc:	5a                   	pop    %edx
    15dd:	68 02 02 00 00       	push   $0x202
    15e2:	68 56 42 00 00       	push   $0x4256
    15e7:	e8 a7 22 00 00       	call   3893 <open>
  if(fd < 0){
    15ec:	83 c4 10             	add    $0x10,%esp
    15ef:	85 c0                	test   %eax,%eax
    15f1:	0f 88 1e 01 00 00    	js     1715 <linktest+0x165>
  if(write(fd, "hello", 5) != 5){
    15f7:	83 ec 04             	sub    $0x4,%esp
    15fa:	89 c3                	mov    %eax,%ebx
    15fc:	6a 05                	push   $0x5
    15fe:	68 ba 41 00 00       	push   $0x41ba
    1603:	50                   	push   %eax
    1604:	e8 6a 22 00 00       	call   3873 <write>
    1609:	83 c4 10             	add    $0x10,%esp
    160c:	83 f8 05             	cmp    $0x5,%eax
    160f:	0f 85 98 01 00 00    	jne    17ad <linktest+0x1fd>
  close(fd);
    1615:	83 ec 0c             	sub    $0xc,%esp
    1618:	53                   	push   %ebx
    1619:	e8 5d 22 00 00       	call   387b <close>
  if(link("lf1", "lf2") < 0){
    161e:	5b                   	pop    %ebx
    161f:	58                   	pop    %eax
    1620:	68 5a 42 00 00       	push   $0x425a
    1625:	68 56 42 00 00       	push   $0x4256
    162a:	e8 84 22 00 00       	call   38b3 <link>
    162f:	83 c4 10             	add    $0x10,%esp
    1632:	85 c0                	test   %eax,%eax
    1634:	0f 88 60 01 00 00    	js     179a <linktest+0x1ea>
  unlink("lf1");
    163a:	83 ec 0c             	sub    $0xc,%esp
    163d:	68 56 42 00 00       	push   $0x4256
    1642:	e8 5c 22 00 00       	call   38a3 <unlink>
  if(open("lf1", 0) >= 0){
    1647:	58                   	pop    %eax
    1648:	5a                   	pop    %edx
    1649:	6a 00                	push   $0x0
    164b:	68 56 42 00 00       	push   $0x4256
    1650:	e8 3e 22 00 00       	call   3893 <open>
    1655:	83 c4 10             	add    $0x10,%esp
    1658:	85 c0                	test   %eax,%eax
    165a:	0f 89 27 01 00 00    	jns    1787 <linktest+0x1d7>
  fd = open("lf2", 0);
    1660:	83 ec 08             	sub    $0x8,%esp
    1663:	6a 00                	push   $0x0
    1665:	68 5a 42 00 00       	push   $0x425a
    166a:	e8 24 22 00 00       	call   3893 <open>
  if(fd < 0){
    166f:	83 c4 10             	add    $0x10,%esp
  fd = open("lf2", 0);
    1672:	89 c3                	mov    %eax,%ebx
  if(fd < 0){
    1674:	85 c0                	test   %eax,%eax
    1676:	0f 88 f8 00 00 00    	js     1774 <linktest+0x1c4>
  if(read(fd, buf, sizeof(buf)) != 5){
    167c:	83 ec 04             	sub    $0x4,%esp
    167f:	68 00 20 00 00       	push   $0x2000
    1684:	68 20 85 00 00       	push   $0x8520
    1689:	50                   	push   %eax
    168a:	e8 dc 21 00 00       	call   386b <read>
    168f:	83 c4 10             	add    $0x10,%esp
    1692:	83 f8 05             	cmp    $0x5,%eax
    1695:	0f 85 c6 00 00 00    	jne    1761 <linktest+0x1b1>
  close(fd);
    169b:	83 ec 0c             	sub    $0xc,%esp
    169e:	53                   	push   %ebx
    169f:	e8 d7 21 00 00       	call   387b <close>
  if(link("lf2", "lf2") >= 0){
    16a4:	58                   	pop    %eax
    16a5:	5a                   	pop    %edx
    16a6:	68 5a 42 00 00       	push   $0x425a
    16ab:	68 5a 42 00 00       	push   $0x425a
    16b0:	e8 fe 21 00 00       	call   38b3 <link>
    16b5:	83 c4 10             	add    $0x10,%esp
    16b8:	85 c0                	test   %eax,%eax
    16ba:	0f 89 8e 00 00 00    	jns    174e <linktest+0x19e>
  unlink("lf2");
    16c0:	83 ec 0c             	sub    $0xc,%esp
    16c3:	68 5a 42 00 00       	push   $0x425a
    16c8:	e8 d6 21 00 00       	call   38a3 <unlink>
  if(link("lf2", "lf1") >= 0){
    16cd:	59                   	pop    %ecx
    16ce:	5b                   	pop    %ebx
    16cf:	68 56 42 00 00       	push   $0x4256
    16d4:	68 5a 42 00 00       	push   $0x425a
    16d9:	e8 d5 21 00 00       	call   38b3 <link>
    16de:	83 c4 10             	add    $0x10,%esp
    16e1:	85 c0                	test   %eax,%eax
    16e3:	79 56                	jns    173b <linktest+0x18b>
  if(link(".", "lf1") >= 0){
    16e5:	83 ec 08             	sub    $0x8,%esp
    16e8:	68 56 42 00 00       	push   $0x4256
    16ed:	68 1e 45 00 00       	push   $0x451e
    16f2:	e8 bc 21 00 00       	call   38b3 <link>
    16f7:	83 c4 10             	add    $0x10,%esp
    16fa:	85 c0                	test   %eax,%eax
    16fc:	79 2a                	jns    1728 <linktest+0x178>
  printf(1, "linktest ok\n");
    16fe:	83 ec 08             	sub    $0x8,%esp
    1701:	68 f4 42 00 00       	push   $0x42f4
    1706:	6a 01                	push   $0x1
    1708:	e8 93 22 00 00       	call   39a0 <printf>
}
    170d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    1710:	83 c4 10             	add    $0x10,%esp
    1713:	c9                   	leave
    1714:	c3                   	ret
    printf(1, "create lf1 failed\n");
    1715:	50                   	push   %eax
    1716:	50                   	push   %eax
    1717:	68 5e 42 00 00       	push   $0x425e
    171c:	6a 01                	push   $0x1
    171e:	e8 7d 22 00 00       	call   39a0 <printf>
    exit();
    1723:	e8 2b 21 00 00       	call   3853 <exit>
    printf(1, "link . lf1 succeeded! oops\n");
    1728:	50                   	push   %eax
    1729:	50                   	push   %eax
    172a:	68 d8 42 00 00       	push   $0x42d8
    172f:	6a 01                	push   $0x1
    1731:	e8 6a 22 00 00       	call   39a0 <printf>
    exit();
    1736:	e8 18 21 00 00       	call   3853 <exit>
    printf(1, "link non-existant succeeded! oops\n");
    173b:	52                   	push   %edx
    173c:	52                   	push   %edx
    173d:	68 74 4e 00 00       	push   $0x4e74
    1742:	6a 01                	push   $0x1
    1744:	e8 57 22 00 00       	call   39a0 <printf>
    exit();
    1749:	e8 05 21 00 00       	call   3853 <exit>
    printf(1, "link lf2 lf2 succeeded! oops\n");
    174e:	50                   	push   %eax
    174f:	50                   	push   %eax
    1750:	68 ba 42 00 00       	push   $0x42ba
    1755:	6a 01                	push   $0x1
    1757:	e8 44 22 00 00       	call   39a0 <printf>
    exit();
    175c:	e8 f2 20 00 00       	call   3853 <exit>
    printf(1, "read lf2 failed\n");
    1761:	51                   	push   %ecx
    1762:	51                   	push   %ecx
    1763:	68 a9 42 00 00       	push   $0x42a9
    1768:	6a 01                	push   $0x1
    176a:	e8 31 22 00 00       	call   39a0 <printf>
    exit();
    176f:	e8 df 20 00 00       	call   3853 <exit>
    printf(1, "open lf2 failed\n");
    1774:	53                   	push   %ebx
    1775:	53                   	push   %ebx
    1776:	68 98 42 00 00       	push   $0x4298
    177b:	6a 01                	push   $0x1
    177d:	e8 1e 22 00 00       	call   39a0 <printf>
    exit();
    1782:	e8 cc 20 00 00       	call   3853 <exit>
    printf(1, "unlinked lf1 but it is still there!\n");
    1787:	50                   	push   %eax
    1788:	50                   	push   %eax
    1789:	68 4c 4e 00 00       	push   $0x4e4c
    178e:	6a 01                	push   $0x1
    1790:	e8 0b 22 00 00       	call   39a0 <printf>
    exit();
    1795:	e8 b9 20 00 00       	call   3853 <exit>
    printf(1, "link lf1 lf2 failed\n");
    179a:	51                   	push   %ecx
    179b:	51                   	push   %ecx
    179c:	68 83 42 00 00       	push   $0x4283
    17a1:	6a 01                	push   $0x1
    17a3:	e8 f8 21 00 00       	call   39a0 <printf>
    exit();
    17a8:	e8 a6 20 00 00       	call   3853 <exit>
    printf(1, "write lf1 failed\n");
    17ad:	50                   	push   %eax
    17ae:	50                   	push   %eax
    17af:	68 71 42 00 00       	push   $0x4271
    17b4:	6a 01                	push   $0x1
    17b6:	e8 e5 21 00 00       	call   39a0 <printf>
    exit();
    17bb:	e8 93 20 00 00       	call   3853 <exit>

000017c0 <concreate>:
{
    17c0:	55                   	push   %ebp
    17c1:	89 e5                	mov    %esp,%ebp
    17c3:	57                   	push   %edi
    17c4:	56                   	push   %esi
  for(i = 0; i < 40; i++){
    17c5:	31 f6                	xor    %esi,%esi
{
    17c7:	53                   	push   %ebx
    17c8:	8d 5d ad             	lea    -0x53(%ebp),%ebx
    17cb:	83 ec 64             	sub    $0x64,%esp
  printf(1, "concreate test\n");
    17ce:	68 01 43 00 00       	push   $0x4301
    17d3:	6a 01                	push   $0x1
    17d5:	e8 c6 21 00 00       	call   39a0 <printf>
  file[0] = 'C';
    17da:	c6 45 ad 43          	movb   $0x43,-0x53(%ebp)
  file[2] = '\0';
    17de:	83 c4 10             	add    $0x10,%esp
    17e1:	c6 45 af 00          	movb   $0x0,-0x51(%ebp)
  for(i = 0; i < 40; i++){
    17e5:	eb 4c                	jmp    1833 <concreate+0x73>
    17e7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    17ee:	00 
    17ef:	90                   	nop
    17f0:	69 c6 ab aa aa aa    	imul   $0xaaaaaaab,%esi,%eax
    if(pid && (i % 3) == 1){
    17f6:	3d ab aa aa aa       	cmp    $0xaaaaaaab,%eax
    17fb:	0f 83 8f 00 00 00    	jae    1890 <concreate+0xd0>
      fd = open(file, O_CREATE | O_RDWR);
    1801:	83 ec 08             	sub    $0x8,%esp
    1804:	68 02 02 00 00       	push   $0x202
    1809:	53                   	push   %ebx
    180a:	e8 84 20 00 00       	call   3893 <open>
      if(fd < 0){
    180f:	83 c4 10             	add    $0x10,%esp
    1812:	85 c0                	test   %eax,%eax
    1814:	78 63                	js     1879 <concreate+0xb9>
      close(fd);
    1816:	83 ec 0c             	sub    $0xc,%esp
  for(i = 0; i < 40; i++){
    1819:	83 c6 01             	add    $0x1,%esi
      close(fd);
    181c:	50                   	push   %eax
    181d:	e8 59 20 00 00       	call   387b <close>
    1822:	83 c4 10             	add    $0x10,%esp
      wait();
    1825:	e8 31 20 00 00       	call   385b <wait>
  for(i = 0; i < 40; i++){
    182a:	83 fe 28             	cmp    $0x28,%esi
    182d:	0f 84 7f 00 00 00    	je     18b2 <concreate+0xf2>
    unlink(file);
    1833:	83 ec 0c             	sub    $0xc,%esp
    file[1] = '0' + i;
    1836:	8d 46 30             	lea    0x30(%esi),%eax
    1839:	88 45 ae             	mov    %al,-0x52(%ebp)
    unlink(file);
    183c:	53                   	push   %ebx
    183d:	e8 61 20 00 00       	call   38a3 <unlink>
    pid = fork();
    1842:	e8 04 20 00 00       	call   384b <fork>
    if(pid && (i % 3) == 1){
    1847:	83 c4 10             	add    $0x10,%esp
    184a:	85 c0                	test   %eax,%eax
    184c:	75 a2                	jne    17f0 <concreate+0x30>
      link("C0", file);
    184e:	69 f6 cd cc cc cc    	imul   $0xcccccccd,%esi,%esi
    } else if(pid == 0 && (i % 5) == 1){
    1854:	81 fe cd cc cc cc    	cmp    $0xcccccccd,%esi
    185a:	0f 83 d0 00 00 00    	jae    1930 <concreate+0x170>
      fd = open(file, O_CREATE | O_RDWR);
    1860:	83 ec 08             	sub    $0x8,%esp
    1863:	68 02 02 00 00       	push   $0x202
    1868:	53                   	push   %ebx
    1869:	e8 25 20 00 00       	call   3893 <open>
      if(fd < 0){
    186e:	83 c4 10             	add    $0x10,%esp
    1871:	85 c0                	test   %eax,%eax
    1873:	0f 89 ea 01 00 00    	jns    1a63 <concreate+0x2a3>
        printf(1, "concreate create %s failed\n", file);
    1879:	83 ec 04             	sub    $0x4,%esp
    187c:	53                   	push   %ebx
    187d:	68 14 43 00 00       	push   $0x4314
    1882:	6a 01                	push   $0x1
    1884:	e8 17 21 00 00       	call   39a0 <printf>
        exit();
    1889:	e8 c5 1f 00 00       	call   3853 <exit>
    188e:	66 90                	xchg   %ax,%ax
      link("C0", file);
    1890:	83 ec 08             	sub    $0x8,%esp
  for(i = 0; i < 40; i++){
    1893:	83 c6 01             	add    $0x1,%esi
      link("C0", file);
    1896:	53                   	push   %ebx
    1897:	68 11 43 00 00       	push   $0x4311
    189c:	e8 12 20 00 00       	call   38b3 <link>
    18a1:	83 c4 10             	add    $0x10,%esp
      wait();
    18a4:	e8 b2 1f 00 00       	call   385b <wait>
  for(i = 0; i < 40; i++){
    18a9:	83 fe 28             	cmp    $0x28,%esi
    18ac:	0f 85 81 ff ff ff    	jne    1833 <concreate+0x73>
  memset(fa, 0, sizeof(fa));
    18b2:	83 ec 04             	sub    $0x4,%esp
    18b5:	8d 45 c0             	lea    -0x40(%ebp),%eax
    18b8:	6a 28                	push   $0x28
    18ba:	6a 00                	push   $0x0
    18bc:	50                   	push   %eax
    18bd:	e8 0e 1e 00 00       	call   36d0 <memset>
  fd = open(".", 0);
    18c2:	5e                   	pop    %esi
    18c3:	5f                   	pop    %edi
    18c4:	6a 00                	push   $0x0
    18c6:	68 1e 45 00 00       	push   $0x451e
    18cb:	8d 7d b0             	lea    -0x50(%ebp),%edi
    18ce:	e8 c0 1f 00 00       	call   3893 <open>
  while(read(fd, &de, sizeof(de)) > 0){
    18d3:	83 c4 10             	add    $0x10,%esp
  n = 0;
    18d6:	c7 45 a4 00 00 00 00 	movl   $0x0,-0x5c(%ebp)
  fd = open(".", 0);
    18dd:	89 c6                	mov    %eax,%esi
  while(read(fd, &de, sizeof(de)) > 0){
    18df:	90                   	nop
    18e0:	83 ec 04             	sub    $0x4,%esp
    18e3:	6a 10                	push   $0x10
    18e5:	57                   	push   %edi
    18e6:	56                   	push   %esi
    18e7:	e8 7f 1f 00 00       	call   386b <read>
    18ec:	83 c4 10             	add    $0x10,%esp
    18ef:	85 c0                	test   %eax,%eax
    18f1:	7e 5d                	jle    1950 <concreate+0x190>
    if(de.inum == 0)
    18f3:	66 83 7d b0 00       	cmpw   $0x0,-0x50(%ebp)
    18f8:	74 e6                	je     18e0 <concreate+0x120>
    if(de.name[0] == 'C' && de.name[2] == '\0'){
    18fa:	80 7d b2 43          	cmpb   $0x43,-0x4e(%ebp)
    18fe:	75 e0                	jne    18e0 <concreate+0x120>
    1900:	80 7d b4 00          	cmpb   $0x0,-0x4c(%ebp)
    1904:	75 da                	jne    18e0 <concreate+0x120>
      i = de.name[1] - '0';
    1906:	0f be 45 b3          	movsbl -0x4d(%ebp),%eax
    190a:	83 e8 30             	sub    $0x30,%eax
      if(i < 0 || i >= sizeof(fa)){
    190d:	83 f8 27             	cmp    $0x27,%eax
    1910:	0f 87 5e 01 00 00    	ja     1a74 <concreate+0x2b4>
      if(fa[i]){
    1916:	80 7c 05 c0 00       	cmpb   $0x0,-0x40(%ebp,%eax,1)
    191b:	0f 85 7e 01 00 00    	jne    1a9f <concreate+0x2df>
      n++;
    1921:	83 45 a4 01          	addl   $0x1,-0x5c(%ebp)
      fa[i] = 1;
    1925:	c6 44 05 c0 01       	movb   $0x1,-0x40(%ebp,%eax,1)
      n++;
    192a:	eb b4                	jmp    18e0 <concreate+0x120>
    192c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
      link("C0", file);
    1930:	83 ec 08             	sub    $0x8,%esp
    1933:	53                   	push   %ebx
    1934:	68 11 43 00 00       	push   $0x4311
    1939:	e8 75 1f 00 00       	call   38b3 <link>
    193e:	83 c4 10             	add    $0x10,%esp
      exit();
    1941:	e8 0d 1f 00 00       	call   3853 <exit>
    1946:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    194d:	00 
    194e:	66 90                	xchg   %ax,%ax
  close(fd);
    1950:	83 ec 0c             	sub    $0xc,%esp
    1953:	56                   	push   %esi
    1954:	e8 22 1f 00 00       	call   387b <close>
  if(n != 40){
    1959:	83 c4 10             	add    $0x10,%esp
    195c:	83 7d a4 28          	cmpl   $0x28,-0x5c(%ebp)
    1960:	0f 85 26 01 00 00    	jne    1a8c <concreate+0x2cc>
  for(i = 0; i < 40; i++){
    1966:	31 f6                	xor    %esi,%esi
    1968:	eb 48                	jmp    19b2 <concreate+0x1f2>
    196a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
       ((i % 3) == 1 && pid != 0)){
    1970:	83 f8 01             	cmp    $0x1,%eax
    1973:	75 04                	jne    1979 <concreate+0x1b9>
    1975:	85 ff                	test   %edi,%edi
    1977:	75 68                	jne    19e1 <concreate+0x221>
      unlink(file);
    1979:	83 ec 0c             	sub    $0xc,%esp
    197c:	53                   	push   %ebx
    197d:	e8 21 1f 00 00       	call   38a3 <unlink>
      unlink(file);
    1982:	89 1c 24             	mov    %ebx,(%esp)
    1985:	e8 19 1f 00 00       	call   38a3 <unlink>
      unlink(file);
    198a:	89 1c 24             	mov    %ebx,(%esp)
    198d:	e8 11 1f 00 00       	call   38a3 <unlink>
      unlink(file);
    1992:	89 1c 24             	mov    %ebx,(%esp)
    1995:	e8 09 1f 00 00       	call   38a3 <unlink>
    199a:	83 c4 10             	add    $0x10,%esp
    if(pid == 0)
    199d:	85 ff                	test   %edi,%edi
    199f:	74 a0                	je     1941 <concreate+0x181>
      wait();
    19a1:	e8 b5 1e 00 00       	call   385b <wait>
  for(i = 0; i < 40; i++){
    19a6:	83 c6 01             	add    $0x1,%esi
    19a9:	83 fe 28             	cmp    $0x28,%esi
    19ac:	0f 84 86 00 00 00    	je     1a38 <concreate+0x278>
    file[1] = '0' + i;
    19b2:	8d 46 30             	lea    0x30(%esi),%eax
    19b5:	88 45 ae             	mov    %al,-0x52(%ebp)
    pid = fork();
    19b8:	e8 8e 1e 00 00       	call   384b <fork>
    19bd:	89 c7                	mov    %eax,%edi
    if(pid < 0){
    19bf:	85 c0                	test   %eax,%eax
    19c1:	0f 88 88 00 00 00    	js     1a4f <concreate+0x28f>
    if(((i % 3) == 0 && pid == 0) ||
    19c7:	b8 ab aa aa aa       	mov    $0xaaaaaaab,%eax
    19cc:	f7 e6                	mul    %esi
    19ce:	89 d0                	mov    %edx,%eax
    19d0:	83 e2 fe             	and    $0xfffffffe,%edx
    19d3:	d1 e8                	shr    $1,%eax
    19d5:	01 c2                	add    %eax,%edx
    19d7:	89 f0                	mov    %esi,%eax
    19d9:	29 d0                	sub    %edx,%eax
    19db:	89 c1                	mov    %eax,%ecx
    19dd:	09 f9                	or     %edi,%ecx
    19df:	75 8f                	jne    1970 <concreate+0x1b0>
      close(open(file, 0));
    19e1:	83 ec 08             	sub    $0x8,%esp
    19e4:	6a 00                	push   $0x0
    19e6:	53                   	push   %ebx
    19e7:	e8 a7 1e 00 00       	call   3893 <open>
    19ec:	89 04 24             	mov    %eax,(%esp)
    19ef:	e8 87 1e 00 00       	call   387b <close>
      close(open(file, 0));
    19f4:	58                   	pop    %eax
    19f5:	5a                   	pop    %edx
    19f6:	6a 00                	push   $0x0
    19f8:	53                   	push   %ebx
    19f9:	e8 95 1e 00 00       	call   3893 <open>
    19fe:	89 04 24             	mov    %eax,(%esp)
    1a01:	e8 75 1e 00 00       	call   387b <close>
      close(open(file, 0));
    1a06:	59                   	pop    %ecx
    1a07:	58                   	pop    %eax
    1a08:	6a 00                	push   $0x0
    1a0a:	53                   	push   %ebx
    1a0b:	e8 83 1e 00 00       	call   3893 <open>
    1a10:	89 04 24             	mov    %eax,(%esp)
    1a13:	e8 63 1e 00 00       	call   387b <close>
      close(open(file, 0));
    1a18:	58                   	pop    %eax
    1a19:	5a                   	pop    %edx
    1a1a:	6a 00                	push   $0x0
    1a1c:	53                   	push   %ebx
    1a1d:	e8 71 1e 00 00       	call   3893 <open>
    1a22:	89 04 24             	mov    %eax,(%esp)
    1a25:	e8 51 1e 00 00       	call   387b <close>
    1a2a:	83 c4 10             	add    $0x10,%esp
    1a2d:	e9 6b ff ff ff       	jmp    199d <concreate+0x1dd>
    1a32:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  printf(1, "concreate ok\n");
    1a38:	83 ec 08             	sub    $0x8,%esp
    1a3b:	68 66 43 00 00       	push   $0x4366
    1a40:	6a 01                	push   $0x1
    1a42:	e8 59 1f 00 00       	call   39a0 <printf>
}
    1a47:	8d 65 f4             	lea    -0xc(%ebp),%esp
    1a4a:	5b                   	pop    %ebx
    1a4b:	5e                   	pop    %esi
    1a4c:	5f                   	pop    %edi
    1a4d:	5d                   	pop    %ebp
    1a4e:	c3                   	ret
      printf(1, "fork failed\n");
    1a4f:	83 ec 08             	sub    $0x8,%esp
    1a52:	68 e9 4b 00 00       	push   $0x4be9
    1a57:	6a 01                	push   $0x1
    1a59:	e8 42 1f 00 00       	call   39a0 <printf>
      exit();
    1a5e:	e8 f0 1d 00 00       	call   3853 <exit>
      close(fd);
    1a63:	83 ec 0c             	sub    $0xc,%esp
    1a66:	50                   	push   %eax
    1a67:	e8 0f 1e 00 00       	call   387b <close>
    1a6c:	83 c4 10             	add    $0x10,%esp
    1a6f:	e9 cd fe ff ff       	jmp    1941 <concreate+0x181>
        printf(1, "concreate weird file %s\n", de.name);
    1a74:	83 ec 04             	sub    $0x4,%esp
    1a77:	8d 45 b2             	lea    -0x4e(%ebp),%eax
    1a7a:	50                   	push   %eax
    1a7b:	68 30 43 00 00       	push   $0x4330
    1a80:	6a 01                	push   $0x1
    1a82:	e8 19 1f 00 00       	call   39a0 <printf>
        exit();
    1a87:	e8 c7 1d 00 00       	call   3853 <exit>
    printf(1, "concreate not enough files in directory listing\n");
    1a8c:	51                   	push   %ecx
    1a8d:	51                   	push   %ecx
    1a8e:	68 98 4e 00 00       	push   $0x4e98
    1a93:	6a 01                	push   $0x1
    1a95:	e8 06 1f 00 00       	call   39a0 <printf>
    exit();
    1a9a:	e8 b4 1d 00 00       	call   3853 <exit>
        printf(1, "concreate duplicate file %s\n", de.name);
    1a9f:	83 ec 04             	sub    $0x4,%esp
    1aa2:	8d 45 b2             	lea    -0x4e(%ebp),%eax
    1aa5:	50                   	push   %eax
    1aa6:	68 49 43 00 00       	push   $0x4349
    1aab:	6a 01                	push   $0x1
    1aad:	e8 ee 1e 00 00       	call   39a0 <printf>
        exit();
    1ab2:	e8 9c 1d 00 00       	call   3853 <exit>
    1ab7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    1abe:	00 
    1abf:	90                   	nop

00001ac0 <linkunlink>:
{
    1ac0:	55                   	push   %ebp
    1ac1:	89 e5                	mov    %esp,%ebp
    1ac3:	57                   	push   %edi
    1ac4:	56                   	push   %esi
    1ac5:	53                   	push   %ebx
    1ac6:	83 ec 24             	sub    $0x24,%esp
  printf(1, "linkunlink test\n");
    1ac9:	68 74 43 00 00       	push   $0x4374
    1ace:	6a 01                	push   $0x1
    1ad0:	e8 cb 1e 00 00       	call   39a0 <printf>
  unlink("x");
    1ad5:	c7 04 24 01 46 00 00 	movl   $0x4601,(%esp)
    1adc:	e8 c2 1d 00 00       	call   38a3 <unlink>
  pid = fork();
    1ae1:	e8 65 1d 00 00       	call   384b <fork>
  if(pid < 0){
    1ae6:	83 c4 10             	add    $0x10,%esp
  pid = fork();
    1ae9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  if(pid < 0){
    1aec:	85 c0                	test   %eax,%eax
    1aee:	0f 88 b6 00 00 00    	js     1baa <linkunlink+0xea>
  unsigned int x = (pid ? 1 : 97);
    1af4:	83 7d e4 01          	cmpl   $0x1,-0x1c(%ebp)
    1af8:	bb 64 00 00 00       	mov    $0x64,%ebx
    if((x % 3) == 0){
    1afd:	be ab aa aa aa       	mov    $0xaaaaaaab,%esi
  unsigned int x = (pid ? 1 : 97);
    1b02:	19 ff                	sbb    %edi,%edi
    1b04:	83 e7 60             	and    $0x60,%edi
    1b07:	83 c7 01             	add    $0x1,%edi
    1b0a:	eb 1e                	jmp    1b2a <linkunlink+0x6a>
    1b0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    } else if((x % 3) == 1){
    1b10:	83 f8 01             	cmp    $0x1,%eax
    1b13:	74 7b                	je     1b90 <linkunlink+0xd0>
      unlink("x");
    1b15:	83 ec 0c             	sub    $0xc,%esp
    1b18:	68 01 46 00 00       	push   $0x4601
    1b1d:	e8 81 1d 00 00       	call   38a3 <unlink>
    1b22:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < 100; i++){
    1b25:	83 eb 01             	sub    $0x1,%ebx
    1b28:	74 41                	je     1b6b <linkunlink+0xab>
    x = x * 1103515245 + 12345;
    1b2a:	69 cf 6d 4e c6 41    	imul   $0x41c64e6d,%edi,%ecx
    1b30:	8d b9 39 30 00 00    	lea    0x3039(%ecx),%edi
    if((x % 3) == 0){
    1b36:	89 f8                	mov    %edi,%eax
    1b38:	f7 e6                	mul    %esi
    1b3a:	89 d0                	mov    %edx,%eax
    1b3c:	83 e2 fe             	and    $0xfffffffe,%edx
    1b3f:	d1 e8                	shr    $1,%eax
    1b41:	01 c2                	add    %eax,%edx
    1b43:	89 f8                	mov    %edi,%eax
    1b45:	29 d0                	sub    %edx,%eax
    1b47:	75 c7                	jne    1b10 <linkunlink+0x50>
      close(open("x", O_RDWR | O_CREATE));
    1b49:	83 ec 08             	sub    $0x8,%esp
    1b4c:	68 02 02 00 00       	push   $0x202
    1b51:	68 01 46 00 00       	push   $0x4601
    1b56:	e8 38 1d 00 00       	call   3893 <open>
    1b5b:	89 04 24             	mov    %eax,(%esp)
    1b5e:	e8 18 1d 00 00       	call   387b <close>
    1b63:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < 100; i++){
    1b66:	83 eb 01             	sub    $0x1,%ebx
    1b69:	75 bf                	jne    1b2a <linkunlink+0x6a>
  if(pid)
    1b6b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
    1b6e:	85 c0                	test   %eax,%eax
    1b70:	74 4b                	je     1bbd <linkunlink+0xfd>
    wait();
    1b72:	e8 e4 1c 00 00       	call   385b <wait>
  printf(1, "linkunlink ok\n");
    1b77:	83 ec 08             	sub    $0x8,%esp
    1b7a:	68 89 43 00 00       	push   $0x4389
    1b7f:	6a 01                	push   $0x1
    1b81:	e8 1a 1e 00 00       	call   39a0 <printf>
}
    1b86:	8d 65 f4             	lea    -0xc(%ebp),%esp
    1b89:	5b                   	pop    %ebx
    1b8a:	5e                   	pop    %esi
    1b8b:	5f                   	pop    %edi
    1b8c:	5d                   	pop    %ebp
    1b8d:	c3                   	ret
    1b8e:	66 90                	xchg   %ax,%ax
      link("cat", "x");
    1b90:	83 ec 08             	sub    $0x8,%esp
    1b93:	68 01 46 00 00       	push   $0x4601
    1b98:	68 85 43 00 00       	push   $0x4385
    1b9d:	e8 11 1d 00 00       	call   38b3 <link>
    1ba2:	83 c4 10             	add    $0x10,%esp
    1ba5:	e9 7b ff ff ff       	jmp    1b25 <linkunlink+0x65>
    printf(1, "fork failed\n");
    1baa:	52                   	push   %edx
    1bab:	52                   	push   %edx
    1bac:	68 e9 4b 00 00       	push   $0x4be9
    1bb1:	6a 01                	push   $0x1
    1bb3:	e8 e8 1d 00 00       	call   39a0 <printf>
    exit();
    1bb8:	e8 96 1c 00 00       	call   3853 <exit>
    exit();
    1bbd:	e8 91 1c 00 00       	call   3853 <exit>
    1bc2:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    1bc9:	00 
    1bca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00001bd0 <bigdir>:
{
    1bd0:	55                   	push   %ebp
    1bd1:	89 e5                	mov    %esp,%ebp
    1bd3:	57                   	push   %edi
    1bd4:	56                   	push   %esi
    1bd5:	53                   	push   %ebx
    1bd6:	83 ec 24             	sub    $0x24,%esp
  printf(1, "bigdir test\n");
    1bd9:	68 98 43 00 00       	push   $0x4398
    1bde:	6a 01                	push   $0x1
    1be0:	e8 bb 1d 00 00       	call   39a0 <printf>
  unlink("bd");
    1be5:	c7 04 24 a5 43 00 00 	movl   $0x43a5,(%esp)
    1bec:	e8 b2 1c 00 00       	call   38a3 <unlink>
  fd = open("bd", O_CREATE);
    1bf1:	5a                   	pop    %edx
    1bf2:	59                   	pop    %ecx
    1bf3:	68 00 02 00 00       	push   $0x200
    1bf8:	68 a5 43 00 00       	push   $0x43a5
    1bfd:	e8 91 1c 00 00       	call   3893 <open>
  if(fd < 0){
    1c02:	83 c4 10             	add    $0x10,%esp
    1c05:	85 c0                	test   %eax,%eax
    1c07:	0f 88 de 00 00 00    	js     1ceb <bigdir+0x11b>
  close(fd);
    1c0d:	83 ec 0c             	sub    $0xc,%esp
  for(i = 0; i < 500; i++){
    1c10:	31 f6                	xor    %esi,%esi
    1c12:	8d 7d de             	lea    -0x22(%ebp),%edi
  close(fd);
    1c15:	50                   	push   %eax
    1c16:	e8 60 1c 00 00       	call   387b <close>
    1c1b:	83 c4 10             	add    $0x10,%esp
    1c1e:	66 90                	xchg   %ax,%ax
    name[1] = '0' + (i / 64);
    1c20:	89 f0                	mov    %esi,%eax
    if(link("bd", name) != 0){
    1c22:	83 ec 08             	sub    $0x8,%esp
    name[0] = 'x';
    1c25:	c6 45 de 78          	movb   $0x78,-0x22(%ebp)
    name[1] = '0' + (i / 64);
    1c29:	c1 f8 06             	sar    $0x6,%eax
    name[3] = '\0';
    1c2c:	c6 45 e1 00          	movb   $0x0,-0x1f(%ebp)
    name[1] = '0' + (i / 64);
    1c30:	83 c0 30             	add    $0x30,%eax
    1c33:	88 45 df             	mov    %al,-0x21(%ebp)
    name[2] = '0' + (i % 64);
    1c36:	89 f0                	mov    %esi,%eax
    1c38:	83 e0 3f             	and    $0x3f,%eax
    1c3b:	83 c0 30             	add    $0x30,%eax
    1c3e:	88 45 e0             	mov    %al,-0x20(%ebp)
    if(link("bd", name) != 0){
    1c41:	57                   	push   %edi
    1c42:	68 a5 43 00 00       	push   $0x43a5
    1c47:	e8 67 1c 00 00       	call   38b3 <link>
    1c4c:	83 c4 10             	add    $0x10,%esp
    1c4f:	89 c3                	mov    %eax,%ebx
    1c51:	85 c0                	test   %eax,%eax
    1c53:	75 6e                	jne    1cc3 <bigdir+0xf3>
  for(i = 0; i < 500; i++){
    1c55:	83 c6 01             	add    $0x1,%esi
    1c58:	81 fe f4 01 00 00    	cmp    $0x1f4,%esi
    1c5e:	75 c0                	jne    1c20 <bigdir+0x50>
  unlink("bd");
    1c60:	83 ec 0c             	sub    $0xc,%esp
    1c63:	68 a5 43 00 00       	push   $0x43a5
    1c68:	e8 36 1c 00 00       	call   38a3 <unlink>
    1c6d:	83 c4 10             	add    $0x10,%esp
    name[1] = '0' + (i / 64);
    1c70:	89 d8                	mov    %ebx,%eax
    if(unlink(name) != 0){
    1c72:	83 ec 0c             	sub    $0xc,%esp
    name[0] = 'x';
    1c75:	c6 45 de 78          	movb   $0x78,-0x22(%ebp)
    name[1] = '0' + (i / 64);
    1c79:	c1 f8 06             	sar    $0x6,%eax
    name[3] = '\0';
    1c7c:	c6 45 e1 00          	movb   $0x0,-0x1f(%ebp)
    name[1] = '0' + (i / 64);
    1c80:	83 c0 30             	add    $0x30,%eax
    1c83:	88 45 df             	mov    %al,-0x21(%ebp)
    name[2] = '0' + (i % 64);
    1c86:	89 d8                	mov    %ebx,%eax
    1c88:	83 e0 3f             	and    $0x3f,%eax
    1c8b:	83 c0 30             	add    $0x30,%eax
    1c8e:	88 45 e0             	mov    %al,-0x20(%ebp)
    if(unlink(name) != 0){
    1c91:	57                   	push   %edi
    1c92:	e8 0c 1c 00 00       	call   38a3 <unlink>
    1c97:	83 c4 10             	add    $0x10,%esp
    1c9a:	85 c0                	test   %eax,%eax
    1c9c:	75 39                	jne    1cd7 <bigdir+0x107>
  for(i = 0; i < 500; i++){
    1c9e:	83 c3 01             	add    $0x1,%ebx
    1ca1:	81 fb f4 01 00 00    	cmp    $0x1f4,%ebx
    1ca7:	75 c7                	jne    1c70 <bigdir+0xa0>
  printf(1, "bigdir ok\n");
    1ca9:	83 ec 08             	sub    $0x8,%esp
    1cac:	68 e7 43 00 00       	push   $0x43e7
    1cb1:	6a 01                	push   $0x1
    1cb3:	e8 e8 1c 00 00       	call   39a0 <printf>
    1cb8:	83 c4 10             	add    $0x10,%esp
}
    1cbb:	8d 65 f4             	lea    -0xc(%ebp),%esp
    1cbe:	5b                   	pop    %ebx
    1cbf:	5e                   	pop    %esi
    1cc0:	5f                   	pop    %edi
    1cc1:	5d                   	pop    %ebp
    1cc2:	c3                   	ret
      printf(1, "bigdir link failed\n");
    1cc3:	83 ec 08             	sub    $0x8,%esp
    1cc6:	68 be 43 00 00       	push   $0x43be
    1ccb:	6a 01                	push   $0x1
    1ccd:	e8 ce 1c 00 00       	call   39a0 <printf>
      exit();
    1cd2:	e8 7c 1b 00 00       	call   3853 <exit>
      printf(1, "bigdir unlink failed");
    1cd7:	83 ec 08             	sub    $0x8,%esp
    1cda:	68 d2 43 00 00       	push   $0x43d2
    1cdf:	6a 01                	push   $0x1
    1ce1:	e8 ba 1c 00 00       	call   39a0 <printf>
      exit();
    1ce6:	e8 68 1b 00 00       	call   3853 <exit>
    printf(1, "bigdir create failed\n");
    1ceb:	50                   	push   %eax
    1cec:	50                   	push   %eax
    1ced:	68 a8 43 00 00       	push   $0x43a8
    1cf2:	6a 01                	push   $0x1
    1cf4:	e8 a7 1c 00 00       	call   39a0 <printf>
    exit();
    1cf9:	e8 55 1b 00 00       	call   3853 <exit>
    1cfe:	66 90                	xchg   %ax,%ax

00001d00 <subdir>:
{
    1d00:	55                   	push   %ebp
    1d01:	89 e5                	mov    %esp,%ebp
    1d03:	53                   	push   %ebx
    1d04:	83 ec 0c             	sub    $0xc,%esp
  printf(1, "subdir test\n");
    1d07:	68 f2 43 00 00       	push   $0x43f2
    1d0c:	6a 01                	push   $0x1
    1d0e:	e8 8d 1c 00 00       	call   39a0 <printf>
  unlink("ff");
    1d13:	c7 04 24 7b 44 00 00 	movl   $0x447b,(%esp)
    1d1a:	e8 84 1b 00 00       	call   38a3 <unlink>
  if(mkdir("dd") != 0){
    1d1f:	c7 04 24 18 45 00 00 	movl   $0x4518,(%esp)
    1d26:	e8 90 1b 00 00       	call   38bb <mkdir>
    1d2b:	83 c4 10             	add    $0x10,%esp
    1d2e:	85 c0                	test   %eax,%eax
    1d30:	0f 85 b3 05 00 00    	jne    22e9 <subdir+0x5e9>
  fd = open("dd/ff", O_CREATE | O_RDWR);
    1d36:	83 ec 08             	sub    $0x8,%esp
    1d39:	68 02 02 00 00       	push   $0x202
    1d3e:	68 51 44 00 00       	push   $0x4451
    1d43:	e8 4b 1b 00 00       	call   3893 <open>
  if(fd < 0){
    1d48:	83 c4 10             	add    $0x10,%esp
  fd = open("dd/ff", O_CREATE | O_RDWR);
    1d4b:	89 c3                	mov    %eax,%ebx
  if(fd < 0){
    1d4d:	85 c0                	test   %eax,%eax
    1d4f:	0f 88 81 05 00 00    	js     22d6 <subdir+0x5d6>
  write(fd, "ff", 2);
    1d55:	83 ec 04             	sub    $0x4,%esp
    1d58:	6a 02                	push   $0x2
    1d5a:	68 7b 44 00 00       	push   $0x447b
    1d5f:	50                   	push   %eax
    1d60:	e8 0e 1b 00 00       	call   3873 <write>
  close(fd);
    1d65:	89 1c 24             	mov    %ebx,(%esp)
    1d68:	e8 0e 1b 00 00       	call   387b <close>
  if(unlink("dd") >= 0){
    1d6d:	c7 04 24 18 45 00 00 	movl   $0x4518,(%esp)
    1d74:	e8 2a 1b 00 00       	call   38a3 <unlink>
    1d79:	83 c4 10             	add    $0x10,%esp
    1d7c:	85 c0                	test   %eax,%eax
    1d7e:	0f 89 3f 05 00 00    	jns    22c3 <subdir+0x5c3>
  if(mkdir("/dd/dd") != 0){
    1d84:	83 ec 0c             	sub    $0xc,%esp
    1d87:	68 2c 44 00 00       	push   $0x442c
    1d8c:	e8 2a 1b 00 00       	call   38bb <mkdir>
    1d91:	83 c4 10             	add    $0x10,%esp
    1d94:	85 c0                	test   %eax,%eax
    1d96:	0f 85 14 05 00 00    	jne    22b0 <subdir+0x5b0>
  fd = open("dd/dd/ff", O_CREATE | O_RDWR);
    1d9c:	83 ec 08             	sub    $0x8,%esp
    1d9f:	68 02 02 00 00       	push   $0x202
    1da4:	68 4e 44 00 00       	push   $0x444e
    1da9:	e8 e5 1a 00 00       	call   3893 <open>
  if(fd < 0){
    1dae:	83 c4 10             	add    $0x10,%esp
  fd = open("dd/dd/ff", O_CREATE | O_RDWR);
    1db1:	89 c3                	mov    %eax,%ebx
  if(fd < 0){
    1db3:	85 c0                	test   %eax,%eax
    1db5:	0f 88 24 04 00 00    	js     21df <subdir+0x4df>
  write(fd, "FF", 2);
    1dbb:	83 ec 04             	sub    $0x4,%esp
    1dbe:	6a 02                	push   $0x2
    1dc0:	68 6f 44 00 00       	push   $0x446f
    1dc5:	50                   	push   %eax
    1dc6:	e8 a8 1a 00 00       	call   3873 <write>
  close(fd);
    1dcb:	89 1c 24             	mov    %ebx,(%esp)
    1dce:	e8 a8 1a 00 00       	call   387b <close>
  fd = open("dd/dd/../ff", 0);
    1dd3:	58                   	pop    %eax
    1dd4:	5a                   	pop    %edx
    1dd5:	6a 00                	push   $0x0
    1dd7:	68 72 44 00 00       	push   $0x4472
    1ddc:	e8 b2 1a 00 00       	call   3893 <open>
  if(fd < 0){
    1de1:	83 c4 10             	add    $0x10,%esp
  fd = open("dd/dd/../ff", 0);
    1de4:	89 c3                	mov    %eax,%ebx
  if(fd < 0){
    1de6:	85 c0                	test   %eax,%eax
    1de8:	0f 88 de 03 00 00    	js     21cc <subdir+0x4cc>
  cc = read(fd, buf, sizeof(buf));
    1dee:	83 ec 04             	sub    $0x4,%esp
    1df1:	68 00 20 00 00       	push   $0x2000
    1df6:	68 20 85 00 00       	push   $0x8520
    1dfb:	50                   	push   %eax
    1dfc:	e8 6a 1a 00 00       	call   386b <read>
  if(cc != 2 || buf[0] != 'f'){
    1e01:	83 c4 10             	add    $0x10,%esp
    1e04:	83 f8 02             	cmp    $0x2,%eax
    1e07:	0f 85 3a 03 00 00    	jne    2147 <subdir+0x447>
    1e0d:	80 3d 20 85 00 00 66 	cmpb   $0x66,0x8520
    1e14:	0f 85 2d 03 00 00    	jne    2147 <subdir+0x447>
  close(fd);
    1e1a:	83 ec 0c             	sub    $0xc,%esp
    1e1d:	53                   	push   %ebx
    1e1e:	e8 58 1a 00 00       	call   387b <close>
  if(link("dd/dd/ff", "dd/dd/ffff") != 0){
    1e23:	59                   	pop    %ecx
    1e24:	5b                   	pop    %ebx
    1e25:	68 b2 44 00 00       	push   $0x44b2
    1e2a:	68 4e 44 00 00       	push   $0x444e
    1e2f:	e8 7f 1a 00 00       	call   38b3 <link>
    1e34:	83 c4 10             	add    $0x10,%esp
    1e37:	85 c0                	test   %eax,%eax
    1e39:	0f 85 c6 03 00 00    	jne    2205 <subdir+0x505>
  if(unlink("dd/dd/ff") != 0){
    1e3f:	83 ec 0c             	sub    $0xc,%esp
    1e42:	68 4e 44 00 00       	push   $0x444e
    1e47:	e8 57 1a 00 00       	call   38a3 <unlink>
    1e4c:	83 c4 10             	add    $0x10,%esp
    1e4f:	85 c0                	test   %eax,%eax
    1e51:	0f 85 16 03 00 00    	jne    216d <subdir+0x46d>
  if(open("dd/dd/ff", O_RDONLY) >= 0){
    1e57:	83 ec 08             	sub    $0x8,%esp
    1e5a:	6a 00                	push   $0x0
    1e5c:	68 4e 44 00 00       	push   $0x444e
    1e61:	e8 2d 1a 00 00       	call   3893 <open>
    1e66:	83 c4 10             	add    $0x10,%esp
    1e69:	85 c0                	test   %eax,%eax
    1e6b:	0f 89 2c 04 00 00    	jns    229d <subdir+0x59d>
  if(chdir("dd") != 0){
    1e71:	83 ec 0c             	sub    $0xc,%esp
    1e74:	68 18 45 00 00       	push   $0x4518
    1e79:	e8 45 1a 00 00       	call   38c3 <chdir>
    1e7e:	83 c4 10             	add    $0x10,%esp
    1e81:	85 c0                	test   %eax,%eax
    1e83:	0f 85 01 04 00 00    	jne    228a <subdir+0x58a>
  if(chdir("dd/../../dd") != 0){
    1e89:	83 ec 0c             	sub    $0xc,%esp
    1e8c:	68 e6 44 00 00       	push   $0x44e6
    1e91:	e8 2d 1a 00 00       	call   38c3 <chdir>
    1e96:	83 c4 10             	add    $0x10,%esp
    1e99:	85 c0                	test   %eax,%eax
    1e9b:	0f 85 b9 02 00 00    	jne    215a <subdir+0x45a>
  if(chdir("dd/../../../dd") != 0){
    1ea1:	83 ec 0c             	sub    $0xc,%esp
    1ea4:	68 0c 45 00 00       	push   $0x450c
    1ea9:	e8 15 1a 00 00       	call   38c3 <chdir>
    1eae:	83 c4 10             	add    $0x10,%esp
    1eb1:	85 c0                	test   %eax,%eax
    1eb3:	0f 85 a1 02 00 00    	jne    215a <subdir+0x45a>
  if(chdir("./..") != 0){
    1eb9:	83 ec 0c             	sub    $0xc,%esp
    1ebc:	68 1b 45 00 00       	push   $0x451b
    1ec1:	e8 fd 19 00 00       	call   38c3 <chdir>
    1ec6:	83 c4 10             	add    $0x10,%esp
    1ec9:	85 c0                	test   %eax,%eax
    1ecb:	0f 85 21 03 00 00    	jne    21f2 <subdir+0x4f2>
  fd = open("dd/dd/ffff", 0);
    1ed1:	83 ec 08             	sub    $0x8,%esp
    1ed4:	6a 00                	push   $0x0
    1ed6:	68 b2 44 00 00       	push   $0x44b2
    1edb:	e8 b3 19 00 00       	call   3893 <open>
  if(fd < 0){
    1ee0:	83 c4 10             	add    $0x10,%esp
  fd = open("dd/dd/ffff", 0);
    1ee3:	89 c3                	mov    %eax,%ebx
  if(fd < 0){
    1ee5:	85 c0                	test   %eax,%eax
    1ee7:	0f 88 e0 04 00 00    	js     23cd <subdir+0x6cd>
  if(read(fd, buf, sizeof(buf)) != 2){
    1eed:	83 ec 04             	sub    $0x4,%esp
    1ef0:	68 00 20 00 00       	push   $0x2000
    1ef5:	68 20 85 00 00       	push   $0x8520
    1efa:	50                   	push   %eax
    1efb:	e8 6b 19 00 00       	call   386b <read>
    1f00:	83 c4 10             	add    $0x10,%esp
    1f03:	83 f8 02             	cmp    $0x2,%eax
    1f06:	0f 85 ae 04 00 00    	jne    23ba <subdir+0x6ba>
  close(fd);
    1f0c:	83 ec 0c             	sub    $0xc,%esp
    1f0f:	53                   	push   %ebx
    1f10:	e8 66 19 00 00       	call   387b <close>
  if(open("dd/dd/ff", O_RDONLY) >= 0){
    1f15:	58                   	pop    %eax
    1f16:	5a                   	pop    %edx
    1f17:	6a 00                	push   $0x0
    1f19:	68 4e 44 00 00       	push   $0x444e
    1f1e:	e8 70 19 00 00       	call   3893 <open>
    1f23:	83 c4 10             	add    $0x10,%esp
    1f26:	85 c0                	test   %eax,%eax
    1f28:	0f 89 65 02 00 00    	jns    2193 <subdir+0x493>
  if(open("dd/ff/ff", O_CREATE|O_RDWR) >= 0){
    1f2e:	83 ec 08             	sub    $0x8,%esp
    1f31:	68 02 02 00 00       	push   $0x202
    1f36:	68 66 45 00 00       	push   $0x4566
    1f3b:	e8 53 19 00 00       	call   3893 <open>
    1f40:	83 c4 10             	add    $0x10,%esp
    1f43:	85 c0                	test   %eax,%eax
    1f45:	0f 89 35 02 00 00    	jns    2180 <subdir+0x480>
  if(open("dd/xx/ff", O_CREATE|O_RDWR) >= 0){
    1f4b:	83 ec 08             	sub    $0x8,%esp
    1f4e:	68 02 02 00 00       	push   $0x202
    1f53:	68 8b 45 00 00       	push   $0x458b
    1f58:	e8 36 19 00 00       	call   3893 <open>
    1f5d:	83 c4 10             	add    $0x10,%esp
    1f60:	85 c0                	test   %eax,%eax
    1f62:	0f 89 0f 03 00 00    	jns    2277 <subdir+0x577>
  if(open("dd", O_CREATE) >= 0){
    1f68:	83 ec 08             	sub    $0x8,%esp
    1f6b:	68 00 02 00 00       	push   $0x200
    1f70:	68 18 45 00 00       	push   $0x4518
    1f75:	e8 19 19 00 00       	call   3893 <open>
    1f7a:	83 c4 10             	add    $0x10,%esp
    1f7d:	85 c0                	test   %eax,%eax
    1f7f:	0f 89 df 02 00 00    	jns    2264 <subdir+0x564>
  if(open("dd", O_RDWR) >= 0){
    1f85:	83 ec 08             	sub    $0x8,%esp
    1f88:	6a 02                	push   $0x2
    1f8a:	68 18 45 00 00       	push   $0x4518
    1f8f:	e8 ff 18 00 00       	call   3893 <open>
    1f94:	83 c4 10             	add    $0x10,%esp
    1f97:	85 c0                	test   %eax,%eax
    1f99:	0f 89 b2 02 00 00    	jns    2251 <subdir+0x551>
  if(open("dd", O_WRONLY) >= 0){
    1f9f:	83 ec 08             	sub    $0x8,%esp
    1fa2:	6a 01                	push   $0x1
    1fa4:	68 18 45 00 00       	push   $0x4518
    1fa9:	e8 e5 18 00 00       	call   3893 <open>
    1fae:	83 c4 10             	add    $0x10,%esp
    1fb1:	85 c0                	test   %eax,%eax
    1fb3:	0f 89 85 02 00 00    	jns    223e <subdir+0x53e>
  if(link("dd/ff/ff", "dd/dd/xx") == 0){
    1fb9:	83 ec 08             	sub    $0x8,%esp
    1fbc:	68 fa 45 00 00       	push   $0x45fa
    1fc1:	68 66 45 00 00       	push   $0x4566
    1fc6:	e8 e8 18 00 00       	call   38b3 <link>
    1fcb:	83 c4 10             	add    $0x10,%esp
    1fce:	85 c0                	test   %eax,%eax
    1fd0:	0f 84 55 02 00 00    	je     222b <subdir+0x52b>
  if(link("dd/xx/ff", "dd/dd/xx") == 0){
    1fd6:	83 ec 08             	sub    $0x8,%esp
    1fd9:	68 fa 45 00 00       	push   $0x45fa
    1fde:	68 8b 45 00 00       	push   $0x458b
    1fe3:	e8 cb 18 00 00       	call   38b3 <link>
    1fe8:	83 c4 10             	add    $0x10,%esp
    1feb:	85 c0                	test   %eax,%eax
    1fed:	0f 84 25 02 00 00    	je     2218 <subdir+0x518>
  if(link("dd/ff", "dd/dd/ffff") == 0){
    1ff3:	83 ec 08             	sub    $0x8,%esp
    1ff6:	68 b2 44 00 00       	push   $0x44b2
    1ffb:	68 51 44 00 00       	push   $0x4451
    2000:	e8 ae 18 00 00       	call   38b3 <link>
    2005:	83 c4 10             	add    $0x10,%esp
    2008:	85 c0                	test   %eax,%eax
    200a:	0f 84 a9 01 00 00    	je     21b9 <subdir+0x4b9>
  if(mkdir("dd/ff/ff") == 0){
    2010:	83 ec 0c             	sub    $0xc,%esp
    2013:	68 66 45 00 00       	push   $0x4566
    2018:	e8 9e 18 00 00       	call   38bb <mkdir>
    201d:	83 c4 10             	add    $0x10,%esp
    2020:	85 c0                	test   %eax,%eax
    2022:	0f 84 7e 01 00 00    	je     21a6 <subdir+0x4a6>
  if(mkdir("dd/xx/ff") == 0){
    2028:	83 ec 0c             	sub    $0xc,%esp
    202b:	68 8b 45 00 00       	push   $0x458b
    2030:	e8 86 18 00 00       	call   38bb <mkdir>
    2035:	83 c4 10             	add    $0x10,%esp
    2038:	85 c0                	test   %eax,%eax
    203a:	0f 84 67 03 00 00    	je     23a7 <subdir+0x6a7>
  if(mkdir("dd/dd/ffff") == 0){
    2040:	83 ec 0c             	sub    $0xc,%esp
    2043:	68 b2 44 00 00       	push   $0x44b2
    2048:	e8 6e 18 00 00       	call   38bb <mkdir>
    204d:	83 c4 10             	add    $0x10,%esp
    2050:	85 c0                	test   %eax,%eax
    2052:	0f 84 3c 03 00 00    	je     2394 <subdir+0x694>
  if(unlink("dd/xx/ff") == 0){
    2058:	83 ec 0c             	sub    $0xc,%esp
    205b:	68 8b 45 00 00       	push   $0x458b
    2060:	e8 3e 18 00 00       	call   38a3 <unlink>
    2065:	83 c4 10             	add    $0x10,%esp
    2068:	85 c0                	test   %eax,%eax
    206a:	0f 84 11 03 00 00    	je     2381 <subdir+0x681>
  if(unlink("dd/ff/ff") == 0){
    2070:	83 ec 0c             	sub    $0xc,%esp
    2073:	68 66 45 00 00       	push   $0x4566
    2078:	e8 26 18 00 00       	call   38a3 <unlink>
    207d:	83 c4 10             	add    $0x10,%esp
    2080:	85 c0                	test   %eax,%eax
    2082:	0f 84 e6 02 00 00    	je     236e <subdir+0x66e>
  if(chdir("dd/ff") == 0){
    2088:	83 ec 0c             	sub    $0xc,%esp
    208b:	68 51 44 00 00       	push   $0x4451
    2090:	e8 2e 18 00 00       	call   38c3 <chdir>
    2095:	83 c4 10             	add    $0x10,%esp
    2098:	85 c0                	test   %eax,%eax
    209a:	0f 84 bb 02 00 00    	je     235b <subdir+0x65b>
  if(chdir("dd/xx") == 0){
    20a0:	83 ec 0c             	sub    $0xc,%esp
    20a3:	68 fd 45 00 00       	push   $0x45fd
    20a8:	e8 16 18 00 00       	call   38c3 <chdir>
    20ad:	83 c4 10             	add    $0x10,%esp
    20b0:	85 c0                	test   %eax,%eax
    20b2:	0f 84 90 02 00 00    	je     2348 <subdir+0x648>
  if(unlink("dd/dd/ffff") != 0){
    20b8:	83 ec 0c             	sub    $0xc,%esp
    20bb:	68 b2 44 00 00       	push   $0x44b2
    20c0:	e8 de 17 00 00       	call   38a3 <unlink>
    20c5:	83 c4 10             	add    $0x10,%esp
    20c8:	85 c0                	test   %eax,%eax
    20ca:	0f 85 9d 00 00 00    	jne    216d <subdir+0x46d>
  if(unlink("dd/ff") != 0){
    20d0:	83 ec 0c             	sub    $0xc,%esp
    20d3:	68 51 44 00 00       	push   $0x4451
    20d8:	e8 c6 17 00 00       	call   38a3 <unlink>
    20dd:	83 c4 10             	add    $0x10,%esp
    20e0:	85 c0                	test   %eax,%eax
    20e2:	0f 85 4d 02 00 00    	jne    2335 <subdir+0x635>
  if(unlink("dd") == 0){
    20e8:	83 ec 0c             	sub    $0xc,%esp
    20eb:	68 18 45 00 00       	push   $0x4518
    20f0:	e8 ae 17 00 00       	call   38a3 <unlink>
    20f5:	83 c4 10             	add    $0x10,%esp
    20f8:	85 c0                	test   %eax,%eax
    20fa:	0f 84 22 02 00 00    	je     2322 <subdir+0x622>
  if(unlink("dd/dd") < 0){
    2100:	83 ec 0c             	sub    $0xc,%esp
    2103:	68 2d 44 00 00       	push   $0x442d
    2108:	e8 96 17 00 00       	call   38a3 <unlink>
    210d:	83 c4 10             	add    $0x10,%esp
    2110:	85 c0                	test   %eax,%eax
    2112:	0f 88 f7 01 00 00    	js     230f <subdir+0x60f>
  if(unlink("dd") < 0){
    2118:	83 ec 0c             	sub    $0xc,%esp
    211b:	68 18 45 00 00       	push   $0x4518
    2120:	e8 7e 17 00 00       	call   38a3 <unlink>
    2125:	83 c4 10             	add    $0x10,%esp
    2128:	85 c0                	test   %eax,%eax
    212a:	0f 88 cc 01 00 00    	js     22fc <subdir+0x5fc>
  printf(1, "subdir ok\n");
    2130:	83 ec 08             	sub    $0x8,%esp
    2133:	68 fa 46 00 00       	push   $0x46fa
    2138:	6a 01                	push   $0x1
    213a:	e8 61 18 00 00       	call   39a0 <printf>
}
    213f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    2142:	83 c4 10             	add    $0x10,%esp
    2145:	c9                   	leave
    2146:	c3                   	ret
    printf(1, "dd/dd/../ff wrong content\n");
    2147:	50                   	push   %eax
    2148:	50                   	push   %eax
    2149:	68 97 44 00 00       	push   $0x4497
    214e:	6a 01                	push   $0x1
    2150:	e8 4b 18 00 00       	call   39a0 <printf>
    exit();
    2155:	e8 f9 16 00 00       	call   3853 <exit>
    printf(1, "chdir dd/../../dd failed\n");
    215a:	50                   	push   %eax
    215b:	50                   	push   %eax
    215c:	68 f2 44 00 00       	push   $0x44f2
    2161:	6a 01                	push   $0x1
    2163:	e8 38 18 00 00       	call   39a0 <printf>
    exit();
    2168:	e8 e6 16 00 00       	call   3853 <exit>
    printf(1, "unlink dd/dd/ff failed\n");
    216d:	50                   	push   %eax
    216e:	50                   	push   %eax
    216f:	68 bd 44 00 00       	push   $0x44bd
    2174:	6a 01                	push   $0x1
    2176:	e8 25 18 00 00       	call   39a0 <printf>
    exit();
    217b:	e8 d3 16 00 00       	call   3853 <exit>
    printf(1, "create dd/ff/ff succeeded!\n");
    2180:	51                   	push   %ecx
    2181:	51                   	push   %ecx
    2182:	68 6f 45 00 00       	push   $0x456f
    2187:	6a 01                	push   $0x1
    2189:	e8 12 18 00 00       	call   39a0 <printf>
    exit();
    218e:	e8 c0 16 00 00       	call   3853 <exit>
    printf(1, "open (unlinked) dd/dd/ff succeeded!\n");
    2193:	53                   	push   %ebx
    2194:	53                   	push   %ebx
    2195:	68 3c 4f 00 00       	push   $0x4f3c
    219a:	6a 01                	push   $0x1
    219c:	e8 ff 17 00 00       	call   39a0 <printf>
    exit();
    21a1:	e8 ad 16 00 00       	call   3853 <exit>
    printf(1, "mkdir dd/ff/ff succeeded!\n");
    21a6:	51                   	push   %ecx
    21a7:	51                   	push   %ecx
    21a8:	68 03 46 00 00       	push   $0x4603
    21ad:	6a 01                	push   $0x1
    21af:	e8 ec 17 00 00       	call   39a0 <printf>
    exit();
    21b4:	e8 9a 16 00 00       	call   3853 <exit>
    printf(1, "link dd/ff dd/dd/ffff succeeded!\n");
    21b9:	53                   	push   %ebx
    21ba:	53                   	push   %ebx
    21bb:	68 ac 4f 00 00       	push   $0x4fac
    21c0:	6a 01                	push   $0x1
    21c2:	e8 d9 17 00 00       	call   39a0 <printf>
    exit();
    21c7:	e8 87 16 00 00       	call   3853 <exit>
    printf(1, "open dd/dd/../ff failed\n");
    21cc:	50                   	push   %eax
    21cd:	50                   	push   %eax
    21ce:	68 7e 44 00 00       	push   $0x447e
    21d3:	6a 01                	push   $0x1
    21d5:	e8 c6 17 00 00       	call   39a0 <printf>
    exit();
    21da:	e8 74 16 00 00       	call   3853 <exit>
    printf(1, "create dd/dd/ff failed\n");
    21df:	51                   	push   %ecx
    21e0:	51                   	push   %ecx
    21e1:	68 57 44 00 00       	push   $0x4457
    21e6:	6a 01                	push   $0x1
    21e8:	e8 b3 17 00 00       	call   39a0 <printf>
    exit();
    21ed:	e8 61 16 00 00       	call   3853 <exit>
    printf(1, "chdir ./.. failed\n");
    21f2:	50                   	push   %eax
    21f3:	50                   	push   %eax
    21f4:	68 20 45 00 00       	push   $0x4520
    21f9:	6a 01                	push   $0x1
    21fb:	e8 a0 17 00 00       	call   39a0 <printf>
    exit();
    2200:	e8 4e 16 00 00       	call   3853 <exit>
    printf(1, "link dd/dd/ff dd/dd/ffff failed\n");
    2205:	52                   	push   %edx
    2206:	52                   	push   %edx
    2207:	68 f4 4e 00 00       	push   $0x4ef4
    220c:	6a 01                	push   $0x1
    220e:	e8 8d 17 00 00       	call   39a0 <printf>
    exit();
    2213:	e8 3b 16 00 00       	call   3853 <exit>
    printf(1, "link dd/xx/ff dd/dd/xx succeeded!\n");
    2218:	50                   	push   %eax
    2219:	50                   	push   %eax
    221a:	68 88 4f 00 00       	push   $0x4f88
    221f:	6a 01                	push   $0x1
    2221:	e8 7a 17 00 00       	call   39a0 <printf>
    exit();
    2226:	e8 28 16 00 00       	call   3853 <exit>
    printf(1, "link dd/ff/ff dd/dd/xx succeeded!\n");
    222b:	50                   	push   %eax
    222c:	50                   	push   %eax
    222d:	68 64 4f 00 00       	push   $0x4f64
    2232:	6a 01                	push   $0x1
    2234:	e8 67 17 00 00       	call   39a0 <printf>
    exit();
    2239:	e8 15 16 00 00       	call   3853 <exit>
    printf(1, "open dd wronly succeeded!\n");
    223e:	50                   	push   %eax
    223f:	50                   	push   %eax
    2240:	68 df 45 00 00       	push   $0x45df
    2245:	6a 01                	push   $0x1
    2247:	e8 54 17 00 00       	call   39a0 <printf>
    exit();
    224c:	e8 02 16 00 00       	call   3853 <exit>
    printf(1, "open dd rdwr succeeded!\n");
    2251:	50                   	push   %eax
    2252:	50                   	push   %eax
    2253:	68 c6 45 00 00       	push   $0x45c6
    2258:	6a 01                	push   $0x1
    225a:	e8 41 17 00 00       	call   39a0 <printf>
    exit();
    225f:	e8 ef 15 00 00       	call   3853 <exit>
    printf(1, "create dd succeeded!\n");
    2264:	50                   	push   %eax
    2265:	50                   	push   %eax
    2266:	68 b0 45 00 00       	push   $0x45b0
    226b:	6a 01                	push   $0x1
    226d:	e8 2e 17 00 00       	call   39a0 <printf>
    exit();
    2272:	e8 dc 15 00 00       	call   3853 <exit>
    printf(1, "create dd/xx/ff succeeded!\n");
    2277:	52                   	push   %edx
    2278:	52                   	push   %edx
    2279:	68 94 45 00 00       	push   $0x4594
    227e:	6a 01                	push   $0x1
    2280:	e8 1b 17 00 00       	call   39a0 <printf>
    exit();
    2285:	e8 c9 15 00 00       	call   3853 <exit>
    printf(1, "chdir dd failed\n");
    228a:	50                   	push   %eax
    228b:	50                   	push   %eax
    228c:	68 d5 44 00 00       	push   $0x44d5
    2291:	6a 01                	push   $0x1
    2293:	e8 08 17 00 00       	call   39a0 <printf>
    exit();
    2298:	e8 b6 15 00 00       	call   3853 <exit>
    printf(1, "open (unlinked) dd/dd/ff succeeded\n");
    229d:	50                   	push   %eax
    229e:	50                   	push   %eax
    229f:	68 18 4f 00 00       	push   $0x4f18
    22a4:	6a 01                	push   $0x1
    22a6:	e8 f5 16 00 00       	call   39a0 <printf>
    exit();
    22ab:	e8 a3 15 00 00       	call   3853 <exit>
    printf(1, "subdir mkdir dd/dd failed\n");
    22b0:	53                   	push   %ebx
    22b1:	53                   	push   %ebx
    22b2:	68 33 44 00 00       	push   $0x4433
    22b7:	6a 01                	push   $0x1
    22b9:	e8 e2 16 00 00       	call   39a0 <printf>
    exit();
    22be:	e8 90 15 00 00       	call   3853 <exit>
    printf(1, "unlink dd (non-empty dir) succeeded!\n");
    22c3:	50                   	push   %eax
    22c4:	50                   	push   %eax
    22c5:	68 cc 4e 00 00       	push   $0x4ecc
    22ca:	6a 01                	push   $0x1
    22cc:	e8 cf 16 00 00       	call   39a0 <printf>
    exit();
    22d1:	e8 7d 15 00 00       	call   3853 <exit>
    printf(1, "create dd/ff failed\n");
    22d6:	50                   	push   %eax
    22d7:	50                   	push   %eax
    22d8:	68 17 44 00 00       	push   $0x4417
    22dd:	6a 01                	push   $0x1
    22df:	e8 bc 16 00 00       	call   39a0 <printf>
    exit();
    22e4:	e8 6a 15 00 00       	call   3853 <exit>
    printf(1, "subdir mkdir dd failed\n");
    22e9:	50                   	push   %eax
    22ea:	50                   	push   %eax
    22eb:	68 ff 43 00 00       	push   $0x43ff
    22f0:	6a 01                	push   $0x1
    22f2:	e8 a9 16 00 00       	call   39a0 <printf>
    exit();
    22f7:	e8 57 15 00 00       	call   3853 <exit>
    printf(1, "unlink dd failed\n");
    22fc:	50                   	push   %eax
    22fd:	50                   	push   %eax
    22fe:	68 e8 46 00 00       	push   $0x46e8
    2303:	6a 01                	push   $0x1
    2305:	e8 96 16 00 00       	call   39a0 <printf>
    exit();
    230a:	e8 44 15 00 00       	call   3853 <exit>
    printf(1, "unlink dd/dd failed\n");
    230f:	52                   	push   %edx
    2310:	52                   	push   %edx
    2311:	68 d3 46 00 00       	push   $0x46d3
    2316:	6a 01                	push   $0x1
    2318:	e8 83 16 00 00       	call   39a0 <printf>
    exit();
    231d:	e8 31 15 00 00       	call   3853 <exit>
    printf(1, "unlink non-empty dd succeeded!\n");
    2322:	51                   	push   %ecx
    2323:	51                   	push   %ecx
    2324:	68 d0 4f 00 00       	push   $0x4fd0
    2329:	6a 01                	push   $0x1
    232b:	e8 70 16 00 00       	call   39a0 <printf>
    exit();
    2330:	e8 1e 15 00 00       	call   3853 <exit>
    printf(1, "unlink dd/ff failed\n");
    2335:	53                   	push   %ebx
    2336:	53                   	push   %ebx
    2337:	68 be 46 00 00       	push   $0x46be
    233c:	6a 01                	push   $0x1
    233e:	e8 5d 16 00 00       	call   39a0 <printf>
    exit();
    2343:	e8 0b 15 00 00       	call   3853 <exit>
    printf(1, "chdir dd/xx succeeded!\n");
    2348:	50                   	push   %eax
    2349:	50                   	push   %eax
    234a:	68 a6 46 00 00       	push   $0x46a6
    234f:	6a 01                	push   $0x1
    2351:	e8 4a 16 00 00       	call   39a0 <printf>
    exit();
    2356:	e8 f8 14 00 00       	call   3853 <exit>
    printf(1, "chdir dd/ff succeeded!\n");
    235b:	50                   	push   %eax
    235c:	50                   	push   %eax
    235d:	68 8e 46 00 00       	push   $0x468e
    2362:	6a 01                	push   $0x1
    2364:	e8 37 16 00 00       	call   39a0 <printf>
    exit();
    2369:	e8 e5 14 00 00       	call   3853 <exit>
    printf(1, "unlink dd/ff/ff succeeded!\n");
    236e:	50                   	push   %eax
    236f:	50                   	push   %eax
    2370:	68 72 46 00 00       	push   $0x4672
    2375:	6a 01                	push   $0x1
    2377:	e8 24 16 00 00       	call   39a0 <printf>
    exit();
    237c:	e8 d2 14 00 00       	call   3853 <exit>
    printf(1, "unlink dd/xx/ff succeeded!\n");
    2381:	50                   	push   %eax
    2382:	50                   	push   %eax
    2383:	68 56 46 00 00       	push   $0x4656
    2388:	6a 01                	push   $0x1
    238a:	e8 11 16 00 00       	call   39a0 <printf>
    exit();
    238f:	e8 bf 14 00 00       	call   3853 <exit>
    printf(1, "mkdir dd/dd/ffff succeeded!\n");
    2394:	50                   	push   %eax
    2395:	50                   	push   %eax
    2396:	68 39 46 00 00       	push   $0x4639
    239b:	6a 01                	push   $0x1
    239d:	e8 fe 15 00 00       	call   39a0 <printf>
    exit();
    23a2:	e8 ac 14 00 00       	call   3853 <exit>
    printf(1, "mkdir dd/xx/ff succeeded!\n");
    23a7:	52                   	push   %edx
    23a8:	52                   	push   %edx
    23a9:	68 1e 46 00 00       	push   $0x461e
    23ae:	6a 01                	push   $0x1
    23b0:	e8 eb 15 00 00       	call   39a0 <printf>
    exit();
    23b5:	e8 99 14 00 00       	call   3853 <exit>
    printf(1, "read dd/dd/ffff wrong len\n");
    23ba:	51                   	push   %ecx
    23bb:	51                   	push   %ecx
    23bc:	68 4b 45 00 00       	push   $0x454b
    23c1:	6a 01                	push   $0x1
    23c3:	e8 d8 15 00 00       	call   39a0 <printf>
    exit();
    23c8:	e8 86 14 00 00       	call   3853 <exit>
    printf(1, "open dd/dd/ffff failed\n");
    23cd:	53                   	push   %ebx
    23ce:	53                   	push   %ebx
    23cf:	68 33 45 00 00       	push   $0x4533
    23d4:	6a 01                	push   $0x1
    23d6:	e8 c5 15 00 00       	call   39a0 <printf>
    exit();
    23db:	e8 73 14 00 00       	call   3853 <exit>

000023e0 <bigwrite>:
{
    23e0:	55                   	push   %ebp
    23e1:	89 e5                	mov    %esp,%ebp
    23e3:	56                   	push   %esi
    23e4:	53                   	push   %ebx
  for(sz = 499; sz < 12*512; sz += 471){
    23e5:	bb f3 01 00 00       	mov    $0x1f3,%ebx
  printf(1, "bigwrite test\n");
    23ea:	83 ec 08             	sub    $0x8,%esp
    23ed:	68 05 47 00 00       	push   $0x4705
    23f2:	6a 01                	push   $0x1
    23f4:	e8 a7 15 00 00       	call   39a0 <printf>
  unlink("bigwrite");
    23f9:	c7 04 24 14 47 00 00 	movl   $0x4714,(%esp)
    2400:	e8 9e 14 00 00       	call   38a3 <unlink>
    2405:	83 c4 10             	add    $0x10,%esp
    2408:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    240f:	00 
    fd = open("bigwrite", O_CREATE | O_RDWR);
    2410:	83 ec 08             	sub    $0x8,%esp
    2413:	68 02 02 00 00       	push   $0x202
    2418:	68 14 47 00 00       	push   $0x4714
    241d:	e8 71 14 00 00       	call   3893 <open>
    if(fd < 0){
    2422:	83 c4 10             	add    $0x10,%esp
    fd = open("bigwrite", O_CREATE | O_RDWR);
    2425:	89 c6                	mov    %eax,%esi
    if(fd < 0){
    2427:	85 c0                	test   %eax,%eax
    2429:	78 7e                	js     24a9 <bigwrite+0xc9>
      int cc = write(fd, buf, sz);
    242b:	83 ec 04             	sub    $0x4,%esp
    242e:	53                   	push   %ebx
    242f:	68 20 85 00 00       	push   $0x8520
    2434:	50                   	push   %eax
    2435:	e8 39 14 00 00       	call   3873 <write>
      if(cc != sz){
    243a:	83 c4 10             	add    $0x10,%esp
    243d:	39 c3                	cmp    %eax,%ebx
    243f:	75 55                	jne    2496 <bigwrite+0xb6>
      int cc = write(fd, buf, sz);
    2441:	83 ec 04             	sub    $0x4,%esp
    2444:	53                   	push   %ebx
    2445:	68 20 85 00 00       	push   $0x8520
    244a:	56                   	push   %esi
    244b:	e8 23 14 00 00       	call   3873 <write>
      if(cc != sz){
    2450:	83 c4 10             	add    $0x10,%esp
    2453:	39 c3                	cmp    %eax,%ebx
    2455:	75 3f                	jne    2496 <bigwrite+0xb6>
    close(fd);
    2457:	83 ec 0c             	sub    $0xc,%esp
  for(sz = 499; sz < 12*512; sz += 471){
    245a:	81 c3 d7 01 00 00    	add    $0x1d7,%ebx
    close(fd);
    2460:	56                   	push   %esi
    2461:	e8 15 14 00 00       	call   387b <close>
    unlink("bigwrite");
    2466:	c7 04 24 14 47 00 00 	movl   $0x4714,(%esp)
    246d:	e8 31 14 00 00       	call   38a3 <unlink>
  for(sz = 499; sz < 12*512; sz += 471){
    2472:	83 c4 10             	add    $0x10,%esp
    2475:	81 fb 07 18 00 00    	cmp    $0x1807,%ebx
    247b:	75 93                	jne    2410 <bigwrite+0x30>
  printf(1, "bigwrite ok\n");
    247d:	83 ec 08             	sub    $0x8,%esp
    2480:	68 47 47 00 00       	push   $0x4747
    2485:	6a 01                	push   $0x1
    2487:	e8 14 15 00 00       	call   39a0 <printf>
}
    248c:	83 c4 10             	add    $0x10,%esp
    248f:	8d 65 f8             	lea    -0x8(%ebp),%esp
    2492:	5b                   	pop    %ebx
    2493:	5e                   	pop    %esi
    2494:	5d                   	pop    %ebp
    2495:	c3                   	ret
        printf(1, "write(%d) ret %d\n", sz, cc);
    2496:	50                   	push   %eax
    2497:	53                   	push   %ebx
    2498:	68 35 47 00 00       	push   $0x4735
    249d:	6a 01                	push   $0x1
    249f:	e8 fc 14 00 00       	call   39a0 <printf>
        exit();
    24a4:	e8 aa 13 00 00       	call   3853 <exit>
      printf(1, "cannot create bigwrite\n");
    24a9:	83 ec 08             	sub    $0x8,%esp
    24ac:	68 1d 47 00 00       	push   $0x471d
    24b1:	6a 01                	push   $0x1
    24b3:	e8 e8 14 00 00       	call   39a0 <printf>
      exit();
    24b8:	e8 96 13 00 00       	call   3853 <exit>
    24bd:	8d 76 00             	lea    0x0(%esi),%esi

000024c0 <bigfile>:
{
    24c0:	55                   	push   %ebp
    24c1:	89 e5                	mov    %esp,%ebp
    24c3:	57                   	push   %edi
    24c4:	56                   	push   %esi
    24c5:	53                   	push   %ebx
    24c6:	83 ec 14             	sub    $0x14,%esp
  printf(1, "bigfile test\n");
    24c9:	68 54 47 00 00       	push   $0x4754
    24ce:	6a 01                	push   $0x1
    24d0:	e8 cb 14 00 00       	call   39a0 <printf>
  unlink("bigfile");
    24d5:	c7 04 24 70 47 00 00 	movl   $0x4770,(%esp)
    24dc:	e8 c2 13 00 00       	call   38a3 <unlink>
  fd = open("bigfile", O_CREATE | O_RDWR);
    24e1:	58                   	pop    %eax
    24e2:	5a                   	pop    %edx
    24e3:	68 02 02 00 00       	push   $0x202
    24e8:	68 70 47 00 00       	push   $0x4770
    24ed:	e8 a1 13 00 00       	call   3893 <open>
  if(fd < 0){
    24f2:	83 c4 10             	add    $0x10,%esp
    24f5:	85 c0                	test   %eax,%eax
    24f7:	0f 88 5e 01 00 00    	js     265b <bigfile+0x19b>
    24fd:	89 c6                	mov    %eax,%esi
  for(i = 0; i < 20; i++){
    24ff:	31 db                	xor    %ebx,%ebx
    2501:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    memset(buf, i, 600);
    2508:	83 ec 04             	sub    $0x4,%esp
    250b:	68 58 02 00 00       	push   $0x258
    2510:	53                   	push   %ebx
    2511:	68 20 85 00 00       	push   $0x8520
    2516:	e8 b5 11 00 00       	call   36d0 <memset>
    if(write(fd, buf, 600) != 600){
    251b:	83 c4 0c             	add    $0xc,%esp
    251e:	68 58 02 00 00       	push   $0x258
    2523:	68 20 85 00 00       	push   $0x8520
    2528:	56                   	push   %esi
    2529:	e8 45 13 00 00       	call   3873 <write>
    252e:	83 c4 10             	add    $0x10,%esp
    2531:	3d 58 02 00 00       	cmp    $0x258,%eax
    2536:	0f 85 f8 00 00 00    	jne    2634 <bigfile+0x174>
  for(i = 0; i < 20; i++){
    253c:	83 c3 01             	add    $0x1,%ebx
    253f:	83 fb 14             	cmp    $0x14,%ebx
    2542:	75 c4                	jne    2508 <bigfile+0x48>
  close(fd);
    2544:	83 ec 0c             	sub    $0xc,%esp
    2547:	56                   	push   %esi
    2548:	e8 2e 13 00 00       	call   387b <close>
  fd = open("bigfile", 0);
    254d:	5e                   	pop    %esi
    254e:	5f                   	pop    %edi
    254f:	6a 00                	push   $0x0
    2551:	68 70 47 00 00       	push   $0x4770
    2556:	e8 38 13 00 00       	call   3893 <open>
  if(fd < 0){
    255b:	83 c4 10             	add    $0x10,%esp
  fd = open("bigfile", 0);
    255e:	89 c6                	mov    %eax,%esi
  if(fd < 0){
    2560:	85 c0                	test   %eax,%eax
    2562:	0f 88 e0 00 00 00    	js     2648 <bigfile+0x188>
  total = 0;
    2568:	31 db                	xor    %ebx,%ebx
  for(i = 0; ; i++){
    256a:	31 ff                	xor    %edi,%edi
    256c:	eb 30                	jmp    259e <bigfile+0xde>
    256e:	66 90                	xchg   %ax,%ax
    if(cc != 300){
    2570:	3d 2c 01 00 00       	cmp    $0x12c,%eax
    2575:	0f 85 91 00 00 00    	jne    260c <bigfile+0x14c>
    if(buf[0] != i/2 || buf[299] != i/2){
    257b:	89 fa                	mov    %edi,%edx
    257d:	0f be 05 20 85 00 00 	movsbl 0x8520,%eax
    2584:	d1 fa                	sar    $1,%edx
    2586:	39 d0                	cmp    %edx,%eax
    2588:	75 6e                	jne    25f8 <bigfile+0x138>
    258a:	0f be 15 4b 86 00 00 	movsbl 0x864b,%edx
    2591:	39 d0                	cmp    %edx,%eax
    2593:	75 63                	jne    25f8 <bigfile+0x138>
    total += cc;
    2595:	81 c3 2c 01 00 00    	add    $0x12c,%ebx
  for(i = 0; ; i++){
    259b:	83 c7 01             	add    $0x1,%edi
    cc = read(fd, buf, 300);
    259e:	83 ec 04             	sub    $0x4,%esp
    25a1:	68 2c 01 00 00       	push   $0x12c
    25a6:	68 20 85 00 00       	push   $0x8520
    25ab:	56                   	push   %esi
    25ac:	e8 ba 12 00 00       	call   386b <read>
    if(cc < 0){
    25b1:	83 c4 10             	add    $0x10,%esp
    25b4:	85 c0                	test   %eax,%eax
    25b6:	78 68                	js     2620 <bigfile+0x160>
    if(cc == 0)
    25b8:	75 b6                	jne    2570 <bigfile+0xb0>
  close(fd);
    25ba:	83 ec 0c             	sub    $0xc,%esp
    25bd:	56                   	push   %esi
    25be:	e8 b8 12 00 00       	call   387b <close>
  if(total != 20*600){
    25c3:	83 c4 10             	add    $0x10,%esp
    25c6:	81 fb e0 2e 00 00    	cmp    $0x2ee0,%ebx
    25cc:	0f 85 9c 00 00 00    	jne    266e <bigfile+0x1ae>
  unlink("bigfile");
    25d2:	83 ec 0c             	sub    $0xc,%esp
    25d5:	68 70 47 00 00       	push   $0x4770
    25da:	e8 c4 12 00 00       	call   38a3 <unlink>
  printf(1, "bigfile test ok\n");
    25df:	58                   	pop    %eax
    25e0:	5a                   	pop    %edx
    25e1:	68 ff 47 00 00       	push   $0x47ff
    25e6:	6a 01                	push   $0x1
    25e8:	e8 b3 13 00 00       	call   39a0 <printf>
}
    25ed:	83 c4 10             	add    $0x10,%esp
    25f0:	8d 65 f4             	lea    -0xc(%ebp),%esp
    25f3:	5b                   	pop    %ebx
    25f4:	5e                   	pop    %esi
    25f5:	5f                   	pop    %edi
    25f6:	5d                   	pop    %ebp
    25f7:	c3                   	ret
      printf(1, "read bigfile wrong data\n");
    25f8:	83 ec 08             	sub    $0x8,%esp
    25fb:	68 cc 47 00 00       	push   $0x47cc
    2600:	6a 01                	push   $0x1
    2602:	e8 99 13 00 00       	call   39a0 <printf>
      exit();
    2607:	e8 47 12 00 00       	call   3853 <exit>
      printf(1, "short read bigfile\n");
    260c:	83 ec 08             	sub    $0x8,%esp
    260f:	68 b8 47 00 00       	push   $0x47b8
    2614:	6a 01                	push   $0x1
    2616:	e8 85 13 00 00       	call   39a0 <printf>
      exit();
    261b:	e8 33 12 00 00       	call   3853 <exit>
      printf(1, "read bigfile failed\n");
    2620:	83 ec 08             	sub    $0x8,%esp
    2623:	68 a3 47 00 00       	push   $0x47a3
    2628:	6a 01                	push   $0x1
    262a:	e8 71 13 00 00       	call   39a0 <printf>
      exit();
    262f:	e8 1f 12 00 00       	call   3853 <exit>
      printf(1, "write bigfile failed\n");
    2634:	83 ec 08             	sub    $0x8,%esp
    2637:	68 78 47 00 00       	push   $0x4778
    263c:	6a 01                	push   $0x1
    263e:	e8 5d 13 00 00       	call   39a0 <printf>
      exit();
    2643:	e8 0b 12 00 00       	call   3853 <exit>
    printf(1, "cannot open bigfile\n");
    2648:	53                   	push   %ebx
    2649:	53                   	push   %ebx
    264a:	68 8e 47 00 00       	push   $0x478e
    264f:	6a 01                	push   $0x1
    2651:	e8 4a 13 00 00       	call   39a0 <printf>
    exit();
    2656:	e8 f8 11 00 00       	call   3853 <exit>
    printf(1, "cannot create bigfile");
    265b:	50                   	push   %eax
    265c:	50                   	push   %eax
    265d:	68 62 47 00 00       	push   $0x4762
    2662:	6a 01                	push   $0x1
    2664:	e8 37 13 00 00       	call   39a0 <printf>
    exit();
    2669:	e8 e5 11 00 00       	call   3853 <exit>
    printf(1, "read bigfile wrong total\n");
    266e:	51                   	push   %ecx
    266f:	51                   	push   %ecx
    2670:	68 e5 47 00 00       	push   $0x47e5
    2675:	6a 01                	push   $0x1
    2677:	e8 24 13 00 00       	call   39a0 <printf>
    exit();
    267c:	e8 d2 11 00 00       	call   3853 <exit>
    2681:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    2688:	00 
    2689:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00002690 <fourteen>:
{
    2690:	55                   	push   %ebp
    2691:	89 e5                	mov    %esp,%ebp
    2693:	83 ec 10             	sub    $0x10,%esp
  printf(1, "fourteen test\n");
    2696:	68 10 48 00 00       	push   $0x4810
    269b:	6a 01                	push   $0x1
    269d:	e8 fe 12 00 00       	call   39a0 <printf>
  if(mkdir("12345678901234") != 0){
    26a2:	c7 04 24 4b 48 00 00 	movl   $0x484b,(%esp)
    26a9:	e8 0d 12 00 00       	call   38bb <mkdir>
    26ae:	83 c4 10             	add    $0x10,%esp
    26b1:	85 c0                	test   %eax,%eax
    26b3:	0f 85 97 00 00 00    	jne    2750 <fourteen+0xc0>
  if(mkdir("12345678901234/123456789012345") != 0){
    26b9:	83 ec 0c             	sub    $0xc,%esp
    26bc:	68 f0 4f 00 00       	push   $0x4ff0
    26c1:	e8 f5 11 00 00       	call   38bb <mkdir>
    26c6:	83 c4 10             	add    $0x10,%esp
    26c9:	85 c0                	test   %eax,%eax
    26cb:	0f 85 de 00 00 00    	jne    27af <fourteen+0x11f>
  fd = open("123456789012345/123456789012345/123456789012345", O_CREATE);
    26d1:	83 ec 08             	sub    $0x8,%esp
    26d4:	68 00 02 00 00       	push   $0x200
    26d9:	68 40 50 00 00       	push   $0x5040
    26de:	e8 b0 11 00 00       	call   3893 <open>
  if(fd < 0){
    26e3:	83 c4 10             	add    $0x10,%esp
    26e6:	85 c0                	test   %eax,%eax
    26e8:	0f 88 ae 00 00 00    	js     279c <fourteen+0x10c>
  close(fd);
    26ee:	83 ec 0c             	sub    $0xc,%esp
    26f1:	50                   	push   %eax
    26f2:	e8 84 11 00 00       	call   387b <close>
  fd = open("12345678901234/12345678901234/12345678901234", 0);
    26f7:	58                   	pop    %eax
    26f8:	5a                   	pop    %edx
    26f9:	6a 00                	push   $0x0
    26fb:	68 b0 50 00 00       	push   $0x50b0
    2700:	e8 8e 11 00 00       	call   3893 <open>
  if(fd < 0){
    2705:	83 c4 10             	add    $0x10,%esp
    2708:	85 c0                	test   %eax,%eax
    270a:	78 7d                	js     2789 <fourteen+0xf9>
  close(fd);
    270c:	83 ec 0c             	sub    $0xc,%esp
    270f:	50                   	push   %eax
    2710:	e8 66 11 00 00       	call   387b <close>
  if(mkdir("12345678901234/12345678901234") == 0){
    2715:	c7 04 24 3c 48 00 00 	movl   $0x483c,(%esp)
    271c:	e8 9a 11 00 00       	call   38bb <mkdir>
    2721:	83 c4 10             	add    $0x10,%esp
    2724:	85 c0                	test   %eax,%eax
    2726:	74 4e                	je     2776 <fourteen+0xe6>
  if(mkdir("123456789012345/12345678901234") == 0){
    2728:	83 ec 0c             	sub    $0xc,%esp
    272b:	68 4c 51 00 00       	push   $0x514c
    2730:	e8 86 11 00 00       	call   38bb <mkdir>
    2735:	83 c4 10             	add    $0x10,%esp
    2738:	85 c0                	test   %eax,%eax
    273a:	74 27                	je     2763 <fourteen+0xd3>
  printf(1, "fourteen ok\n");
    273c:	83 ec 08             	sub    $0x8,%esp
    273f:	68 5a 48 00 00       	push   $0x485a
    2744:	6a 01                	push   $0x1
    2746:	e8 55 12 00 00       	call   39a0 <printf>
}
    274b:	83 c4 10             	add    $0x10,%esp
    274e:	c9                   	leave
    274f:	c3                   	ret
    printf(1, "mkdir 12345678901234 failed\n");
    2750:	50                   	push   %eax
    2751:	50                   	push   %eax
    2752:	68 1f 48 00 00       	push   $0x481f
    2757:	6a 01                	push   $0x1
    2759:	e8 42 12 00 00       	call   39a0 <printf>
    exit();
    275e:	e8 f0 10 00 00       	call   3853 <exit>
    printf(1, "mkdir 12345678901234/123456789012345 succeeded!\n");
    2763:	50                   	push   %eax
    2764:	50                   	push   %eax
    2765:	68 6c 51 00 00       	push   $0x516c
    276a:	6a 01                	push   $0x1
    276c:	e8 2f 12 00 00       	call   39a0 <printf>
    exit();
    2771:	e8 dd 10 00 00       	call   3853 <exit>
    printf(1, "mkdir 12345678901234/12345678901234 succeeded!\n");
    2776:	52                   	push   %edx
    2777:	52                   	push   %edx
    2778:	68 1c 51 00 00       	push   $0x511c
    277d:	6a 01                	push   $0x1
    277f:	e8 1c 12 00 00       	call   39a0 <printf>
    exit();
    2784:	e8 ca 10 00 00       	call   3853 <exit>
    printf(1, "open 12345678901234/12345678901234/12345678901234 failed\n");
    2789:	51                   	push   %ecx
    278a:	51                   	push   %ecx
    278b:	68 e0 50 00 00       	push   $0x50e0
    2790:	6a 01                	push   $0x1
    2792:	e8 09 12 00 00       	call   39a0 <printf>
    exit();
    2797:	e8 b7 10 00 00       	call   3853 <exit>
    printf(1, "create 123456789012345/123456789012345/123456789012345 failed\n");
    279c:	51                   	push   %ecx
    279d:	51                   	push   %ecx
    279e:	68 70 50 00 00       	push   $0x5070
    27a3:	6a 01                	push   $0x1
    27a5:	e8 f6 11 00 00       	call   39a0 <printf>
    exit();
    27aa:	e8 a4 10 00 00       	call   3853 <exit>
    printf(1, "mkdir 12345678901234/123456789012345 failed\n");
    27af:	50                   	push   %eax
    27b0:	50                   	push   %eax
    27b1:	68 10 50 00 00       	push   $0x5010
    27b6:	6a 01                	push   $0x1
    27b8:	e8 e3 11 00 00       	call   39a0 <printf>
    exit();
    27bd:	e8 91 10 00 00       	call   3853 <exit>
    27c2:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    27c9:	00 
    27ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

000027d0 <rmdot>:
{
    27d0:	55                   	push   %ebp
    27d1:	89 e5                	mov    %esp,%ebp
    27d3:	83 ec 10             	sub    $0x10,%esp
  printf(1, "rmdot test\n");
    27d6:	68 67 48 00 00       	push   $0x4867
    27db:	6a 01                	push   $0x1
    27dd:	e8 be 11 00 00       	call   39a0 <printf>
  if(mkdir("dots") != 0){
    27e2:	c7 04 24 73 48 00 00 	movl   $0x4873,(%esp)
    27e9:	e8 cd 10 00 00       	call   38bb <mkdir>
    27ee:	83 c4 10             	add    $0x10,%esp
    27f1:	85 c0                	test   %eax,%eax
    27f3:	0f 85 b0 00 00 00    	jne    28a9 <rmdot+0xd9>
  if(chdir("dots") != 0){
    27f9:	83 ec 0c             	sub    $0xc,%esp
    27fc:	68 73 48 00 00       	push   $0x4873
    2801:	e8 bd 10 00 00       	call   38c3 <chdir>
    2806:	83 c4 10             	add    $0x10,%esp
    2809:	85 c0                	test   %eax,%eax
    280b:	0f 85 1d 01 00 00    	jne    292e <rmdot+0x15e>
  if(unlink(".") == 0){
    2811:	83 ec 0c             	sub    $0xc,%esp
    2814:	68 1e 45 00 00       	push   $0x451e
    2819:	e8 85 10 00 00       	call   38a3 <unlink>
    281e:	83 c4 10             	add    $0x10,%esp
    2821:	85 c0                	test   %eax,%eax
    2823:	0f 84 f2 00 00 00    	je     291b <rmdot+0x14b>
  if(unlink("..") == 0){
    2829:	83 ec 0c             	sub    $0xc,%esp
    282c:	68 1d 45 00 00       	push   $0x451d
    2831:	e8 6d 10 00 00       	call   38a3 <unlink>
    2836:	83 c4 10             	add    $0x10,%esp
    2839:	85 c0                	test   %eax,%eax
    283b:	0f 84 c7 00 00 00    	je     2908 <rmdot+0x138>
  if(chdir("/") != 0){
    2841:	83 ec 0c             	sub    $0xc,%esp
    2844:	68 f1 3c 00 00       	push   $0x3cf1
    2849:	e8 75 10 00 00       	call   38c3 <chdir>
    284e:	83 c4 10             	add    $0x10,%esp
    2851:	85 c0                	test   %eax,%eax
    2853:	0f 85 9c 00 00 00    	jne    28f5 <rmdot+0x125>
  if(unlink("dots/.") == 0){
    2859:	83 ec 0c             	sub    $0xc,%esp
    285c:	68 bb 48 00 00       	push   $0x48bb
    2861:	e8 3d 10 00 00       	call   38a3 <unlink>
    2866:	83 c4 10             	add    $0x10,%esp
    2869:	85 c0                	test   %eax,%eax
    286b:	74 75                	je     28e2 <rmdot+0x112>
  if(unlink("dots/..") == 0){
    286d:	83 ec 0c             	sub    $0xc,%esp
    2870:	68 d9 48 00 00       	push   $0x48d9
    2875:	e8 29 10 00 00       	call   38a3 <unlink>
    287a:	83 c4 10             	add    $0x10,%esp
    287d:	85 c0                	test   %eax,%eax
    287f:	74 4e                	je     28cf <rmdot+0xff>
  if(unlink("dots") != 0){
    2881:	83 ec 0c             	sub    $0xc,%esp
    2884:	68 73 48 00 00       	push   $0x4873
    2889:	e8 15 10 00 00       	call   38a3 <unlink>
    288e:	83 c4 10             	add    $0x10,%esp
    2891:	85 c0                	test   %eax,%eax
    2893:	75 27                	jne    28bc <rmdot+0xec>
  printf(1, "rmdot ok\n");
    2895:	83 ec 08             	sub    $0x8,%esp
    2898:	68 0e 49 00 00       	push   $0x490e
    289d:	6a 01                	push   $0x1
    289f:	e8 fc 10 00 00       	call   39a0 <printf>
}
    28a4:	83 c4 10             	add    $0x10,%esp
    28a7:	c9                   	leave
    28a8:	c3                   	ret
    printf(1, "mkdir dots failed\n");
    28a9:	50                   	push   %eax
    28aa:	50                   	push   %eax
    28ab:	68 78 48 00 00       	push   $0x4878
    28b0:	6a 01                	push   $0x1
    28b2:	e8 e9 10 00 00       	call   39a0 <printf>
    exit();
    28b7:	e8 97 0f 00 00       	call   3853 <exit>
    printf(1, "unlink dots failed!\n");
    28bc:	50                   	push   %eax
    28bd:	50                   	push   %eax
    28be:	68 f9 48 00 00       	push   $0x48f9
    28c3:	6a 01                	push   $0x1
    28c5:	e8 d6 10 00 00       	call   39a0 <printf>
    exit();
    28ca:	e8 84 0f 00 00       	call   3853 <exit>
    printf(1, "unlink dots/.. worked!\n");
    28cf:	52                   	push   %edx
    28d0:	52                   	push   %edx
    28d1:	68 e1 48 00 00       	push   $0x48e1
    28d6:	6a 01                	push   $0x1
    28d8:	e8 c3 10 00 00       	call   39a0 <printf>
    exit();
    28dd:	e8 71 0f 00 00       	call   3853 <exit>
    printf(1, "unlink dots/. worked!\n");
    28e2:	51                   	push   %ecx
    28e3:	51                   	push   %ecx
    28e4:	68 c2 48 00 00       	push   $0x48c2
    28e9:	6a 01                	push   $0x1
    28eb:	e8 b0 10 00 00       	call   39a0 <printf>
    exit();
    28f0:	e8 5e 0f 00 00       	call   3853 <exit>
    printf(1, "chdir / failed\n");
    28f5:	50                   	push   %eax
    28f6:	50                   	push   %eax
    28f7:	68 f3 3c 00 00       	push   $0x3cf3
    28fc:	6a 01                	push   $0x1
    28fe:	e8 9d 10 00 00       	call   39a0 <printf>
    exit();
    2903:	e8 4b 0f 00 00       	call   3853 <exit>
    printf(1, "rm .. worked!\n");
    2908:	50                   	push   %eax
    2909:	50                   	push   %eax
    290a:	68 ac 48 00 00       	push   $0x48ac
    290f:	6a 01                	push   $0x1
    2911:	e8 8a 10 00 00       	call   39a0 <printf>
    exit();
    2916:	e8 38 0f 00 00       	call   3853 <exit>
    printf(1, "rm . worked!\n");
    291b:	50                   	push   %eax
    291c:	50                   	push   %eax
    291d:	68 9e 48 00 00       	push   $0x489e
    2922:	6a 01                	push   $0x1
    2924:	e8 77 10 00 00       	call   39a0 <printf>
    exit();
    2929:	e8 25 0f 00 00       	call   3853 <exit>
    printf(1, "chdir dots failed\n");
    292e:	50                   	push   %eax
    292f:	50                   	push   %eax
    2930:	68 8b 48 00 00       	push   $0x488b
    2935:	6a 01                	push   $0x1
    2937:	e8 64 10 00 00       	call   39a0 <printf>
    exit();
    293c:	e8 12 0f 00 00       	call   3853 <exit>
    2941:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    2948:	00 
    2949:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00002950 <dirfile>:
{
    2950:	55                   	push   %ebp
    2951:	89 e5                	mov    %esp,%ebp
    2953:	53                   	push   %ebx
    2954:	83 ec 0c             	sub    $0xc,%esp
  printf(1, "dir vs file\n");
    2957:	68 18 49 00 00       	push   $0x4918
    295c:	6a 01                	push   $0x1
    295e:	e8 3d 10 00 00       	call   39a0 <printf>
  fd = open("dirfile", O_CREATE);
    2963:	5b                   	pop    %ebx
    2964:	58                   	pop    %eax
    2965:	68 00 02 00 00       	push   $0x200
    296a:	68 25 49 00 00       	push   $0x4925
    296f:	e8 1f 0f 00 00       	call   3893 <open>
  if(fd < 0){
    2974:	83 c4 10             	add    $0x10,%esp
    2977:	85 c0                	test   %eax,%eax
    2979:	0f 88 43 01 00 00    	js     2ac2 <dirfile+0x172>
  close(fd);
    297f:	83 ec 0c             	sub    $0xc,%esp
    2982:	50                   	push   %eax
    2983:	e8 f3 0e 00 00       	call   387b <close>
  if(chdir("dirfile") == 0){
    2988:	c7 04 24 25 49 00 00 	movl   $0x4925,(%esp)
    298f:	e8 2f 0f 00 00       	call   38c3 <chdir>
    2994:	83 c4 10             	add    $0x10,%esp
    2997:	85 c0                	test   %eax,%eax
    2999:	0f 84 10 01 00 00    	je     2aaf <dirfile+0x15f>
  fd = open("dirfile/xx", 0);
    299f:	83 ec 08             	sub    $0x8,%esp
    29a2:	6a 00                	push   $0x0
    29a4:	68 5e 49 00 00       	push   $0x495e
    29a9:	e8 e5 0e 00 00       	call   3893 <open>
  if(fd >= 0){
    29ae:	83 c4 10             	add    $0x10,%esp
    29b1:	85 c0                	test   %eax,%eax
    29b3:	0f 89 e3 00 00 00    	jns    2a9c <dirfile+0x14c>
  fd = open("dirfile/xx", O_CREATE);
    29b9:	83 ec 08             	sub    $0x8,%esp
    29bc:	68 00 02 00 00       	push   $0x200
    29c1:	68 5e 49 00 00       	push   $0x495e
    29c6:	e8 c8 0e 00 00       	call   3893 <open>
  if(fd >= 0){
    29cb:	83 c4 10             	add    $0x10,%esp
    29ce:	85 c0                	test   %eax,%eax
    29d0:	0f 89 c6 00 00 00    	jns    2a9c <dirfile+0x14c>
  if(mkdir("dirfile/xx") == 0){
    29d6:	83 ec 0c             	sub    $0xc,%esp
    29d9:	68 5e 49 00 00       	push   $0x495e
    29de:	e8 d8 0e 00 00       	call   38bb <mkdir>
    29e3:	83 c4 10             	add    $0x10,%esp
    29e6:	85 c0                	test   %eax,%eax
    29e8:	0f 84 46 01 00 00    	je     2b34 <dirfile+0x1e4>
  if(unlink("dirfile/xx") == 0){
    29ee:	83 ec 0c             	sub    $0xc,%esp
    29f1:	68 5e 49 00 00       	push   $0x495e
    29f6:	e8 a8 0e 00 00       	call   38a3 <unlink>
    29fb:	83 c4 10             	add    $0x10,%esp
    29fe:	85 c0                	test   %eax,%eax
    2a00:	0f 84 1b 01 00 00    	je     2b21 <dirfile+0x1d1>
  if(link("README", "dirfile/xx") == 0){
    2a06:	83 ec 08             	sub    $0x8,%esp
    2a09:	68 5e 49 00 00       	push   $0x495e
    2a0e:	68 c2 49 00 00       	push   $0x49c2
    2a13:	e8 9b 0e 00 00       	call   38b3 <link>
    2a18:	83 c4 10             	add    $0x10,%esp
    2a1b:	85 c0                	test   %eax,%eax
    2a1d:	0f 84 eb 00 00 00    	je     2b0e <dirfile+0x1be>
  if(unlink("dirfile") != 0){
    2a23:	83 ec 0c             	sub    $0xc,%esp
    2a26:	68 25 49 00 00       	push   $0x4925
    2a2b:	e8 73 0e 00 00       	call   38a3 <unlink>
    2a30:	83 c4 10             	add    $0x10,%esp
    2a33:	85 c0                	test   %eax,%eax
    2a35:	0f 85 c0 00 00 00    	jne    2afb <dirfile+0x1ab>
  fd = open(".", O_RDWR);
    2a3b:	83 ec 08             	sub    $0x8,%esp
    2a3e:	6a 02                	push   $0x2
    2a40:	68 1e 45 00 00       	push   $0x451e
    2a45:	e8 49 0e 00 00       	call   3893 <open>
  if(fd >= 0){
    2a4a:	83 c4 10             	add    $0x10,%esp
    2a4d:	85 c0                	test   %eax,%eax
    2a4f:	0f 89 93 00 00 00    	jns    2ae8 <dirfile+0x198>
  fd = open(".", 0);
    2a55:	83 ec 08             	sub    $0x8,%esp
    2a58:	6a 00                	push   $0x0
    2a5a:	68 1e 45 00 00       	push   $0x451e
    2a5f:	e8 2f 0e 00 00       	call   3893 <open>
  if(write(fd, "x", 1) > 0){
    2a64:	83 c4 0c             	add    $0xc,%esp
    2a67:	6a 01                	push   $0x1
  fd = open(".", 0);
    2a69:	89 c3                	mov    %eax,%ebx
  if(write(fd, "x", 1) > 0){
    2a6b:	68 01 46 00 00       	push   $0x4601
    2a70:	50                   	push   %eax
    2a71:	e8 fd 0d 00 00       	call   3873 <write>
    2a76:	83 c4 10             	add    $0x10,%esp
    2a79:	85 c0                	test   %eax,%eax
    2a7b:	7f 58                	jg     2ad5 <dirfile+0x185>
  close(fd);
    2a7d:	83 ec 0c             	sub    $0xc,%esp
    2a80:	53                   	push   %ebx
    2a81:	e8 f5 0d 00 00       	call   387b <close>
  printf(1, "dir vs file OK\n");
    2a86:	58                   	pop    %eax
    2a87:	5a                   	pop    %edx
    2a88:	68 f5 49 00 00       	push   $0x49f5
    2a8d:	6a 01                	push   $0x1
    2a8f:	e8 0c 0f 00 00       	call   39a0 <printf>
}
    2a94:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    2a97:	83 c4 10             	add    $0x10,%esp
    2a9a:	c9                   	leave
    2a9b:	c3                   	ret
    printf(1, "create dirfile/xx succeeded!\n");
    2a9c:	50                   	push   %eax
    2a9d:	50                   	push   %eax
    2a9e:	68 69 49 00 00       	push   $0x4969
    2aa3:	6a 01                	push   $0x1
    2aa5:	e8 f6 0e 00 00       	call   39a0 <printf>
    exit();
    2aaa:	e8 a4 0d 00 00       	call   3853 <exit>
    printf(1, "chdir dirfile succeeded!\n");
    2aaf:	52                   	push   %edx
    2ab0:	52                   	push   %edx
    2ab1:	68 44 49 00 00       	push   $0x4944
    2ab6:	6a 01                	push   $0x1
    2ab8:	e8 e3 0e 00 00       	call   39a0 <printf>
    exit();
    2abd:	e8 91 0d 00 00       	call   3853 <exit>
    printf(1, "create dirfile failed\n");
    2ac2:	51                   	push   %ecx
    2ac3:	51                   	push   %ecx
    2ac4:	68 2d 49 00 00       	push   $0x492d
    2ac9:	6a 01                	push   $0x1
    2acb:	e8 d0 0e 00 00       	call   39a0 <printf>
    exit();
    2ad0:	e8 7e 0d 00 00       	call   3853 <exit>
    printf(1, "write . succeeded!\n");
    2ad5:	51                   	push   %ecx
    2ad6:	51                   	push   %ecx
    2ad7:	68 e1 49 00 00       	push   $0x49e1
    2adc:	6a 01                	push   $0x1
    2ade:	e8 bd 0e 00 00       	call   39a0 <printf>
    exit();
    2ae3:	e8 6b 0d 00 00       	call   3853 <exit>
    printf(1, "open . for writing succeeded!\n");
    2ae8:	53                   	push   %ebx
    2ae9:	53                   	push   %ebx
    2aea:	68 c0 51 00 00       	push   $0x51c0
    2aef:	6a 01                	push   $0x1
    2af1:	e8 aa 0e 00 00       	call   39a0 <printf>
    exit();
    2af6:	e8 58 0d 00 00       	call   3853 <exit>
    printf(1, "unlink dirfile failed!\n");
    2afb:	50                   	push   %eax
    2afc:	50                   	push   %eax
    2afd:	68 c9 49 00 00       	push   $0x49c9
    2b02:	6a 01                	push   $0x1
    2b04:	e8 97 0e 00 00       	call   39a0 <printf>
    exit();
    2b09:	e8 45 0d 00 00       	call   3853 <exit>
    printf(1, "link to dirfile/xx succeeded!\n");
    2b0e:	50                   	push   %eax
    2b0f:	50                   	push   %eax
    2b10:	68 a0 51 00 00       	push   $0x51a0
    2b15:	6a 01                	push   $0x1
    2b17:	e8 84 0e 00 00       	call   39a0 <printf>
    exit();
    2b1c:	e8 32 0d 00 00       	call   3853 <exit>
    printf(1, "unlink dirfile/xx succeeded!\n");
    2b21:	50                   	push   %eax
    2b22:	50                   	push   %eax
    2b23:	68 a4 49 00 00       	push   $0x49a4
    2b28:	6a 01                	push   $0x1
    2b2a:	e8 71 0e 00 00       	call   39a0 <printf>
    exit();
    2b2f:	e8 1f 0d 00 00       	call   3853 <exit>
    printf(1, "mkdir dirfile/xx succeeded!\n");
    2b34:	50                   	push   %eax
    2b35:	50                   	push   %eax
    2b36:	68 87 49 00 00       	push   $0x4987
    2b3b:	6a 01                	push   $0x1
    2b3d:	e8 5e 0e 00 00       	call   39a0 <printf>
    exit();
    2b42:	e8 0c 0d 00 00       	call   3853 <exit>
    2b47:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    2b4e:	00 
    2b4f:	90                   	nop

00002b50 <iref>:
{
    2b50:	55                   	push   %ebp
    2b51:	89 e5                	mov    %esp,%ebp
    2b53:	53                   	push   %ebx
  printf(1, "empty file name\n");
    2b54:	bb 33 00 00 00       	mov    $0x33,%ebx
{
    2b59:	83 ec 0c             	sub    $0xc,%esp
  printf(1, "empty file name\n");
    2b5c:	68 05 4a 00 00       	push   $0x4a05
    2b61:	6a 01                	push   $0x1
    2b63:	e8 38 0e 00 00       	call   39a0 <printf>
    2b68:	83 c4 10             	add    $0x10,%esp
    2b6b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(mkdir("irefd") != 0){
    2b70:	83 ec 0c             	sub    $0xc,%esp
    2b73:	68 16 4a 00 00       	push   $0x4a16
    2b78:	e8 3e 0d 00 00       	call   38bb <mkdir>
    2b7d:	83 c4 10             	add    $0x10,%esp
    2b80:	85 c0                	test   %eax,%eax
    2b82:	0f 85 bb 00 00 00    	jne    2c43 <iref+0xf3>
    if(chdir("irefd") != 0){
    2b88:	83 ec 0c             	sub    $0xc,%esp
    2b8b:	68 16 4a 00 00       	push   $0x4a16
    2b90:	e8 2e 0d 00 00       	call   38c3 <chdir>
    2b95:	83 c4 10             	add    $0x10,%esp
    2b98:	85 c0                	test   %eax,%eax
    2b9a:	0f 85 b7 00 00 00    	jne    2c57 <iref+0x107>
    mkdir("");
    2ba0:	83 ec 0c             	sub    $0xc,%esp
    2ba3:	68 cb 40 00 00       	push   $0x40cb
    2ba8:	e8 0e 0d 00 00       	call   38bb <mkdir>
    link("README", "");
    2bad:	59                   	pop    %ecx
    2bae:	58                   	pop    %eax
    2baf:	68 cb 40 00 00       	push   $0x40cb
    2bb4:	68 c2 49 00 00       	push   $0x49c2
    2bb9:	e8 f5 0c 00 00       	call   38b3 <link>
    fd = open("", O_CREATE);
    2bbe:	58                   	pop    %eax
    2bbf:	5a                   	pop    %edx
    2bc0:	68 00 02 00 00       	push   $0x200
    2bc5:	68 cb 40 00 00       	push   $0x40cb
    2bca:	e8 c4 0c 00 00       	call   3893 <open>
    if(fd >= 0)
    2bcf:	83 c4 10             	add    $0x10,%esp
    2bd2:	85 c0                	test   %eax,%eax
    2bd4:	78 0c                	js     2be2 <iref+0x92>
      close(fd);
    2bd6:	83 ec 0c             	sub    $0xc,%esp
    2bd9:	50                   	push   %eax
    2bda:	e8 9c 0c 00 00       	call   387b <close>
    2bdf:	83 c4 10             	add    $0x10,%esp
    fd = open("xx", O_CREATE);
    2be2:	83 ec 08             	sub    $0x8,%esp
    2be5:	68 00 02 00 00       	push   $0x200
    2bea:	68 00 46 00 00       	push   $0x4600
    2bef:	e8 9f 0c 00 00       	call   3893 <open>
    if(fd >= 0)
    2bf4:	83 c4 10             	add    $0x10,%esp
    2bf7:	85 c0                	test   %eax,%eax
    2bf9:	78 0c                	js     2c07 <iref+0xb7>
      close(fd);
    2bfb:	83 ec 0c             	sub    $0xc,%esp
    2bfe:	50                   	push   %eax
    2bff:	e8 77 0c 00 00       	call   387b <close>
    2c04:	83 c4 10             	add    $0x10,%esp
    unlink("xx");
    2c07:	83 ec 0c             	sub    $0xc,%esp
    2c0a:	68 00 46 00 00       	push   $0x4600
    2c0f:	e8 8f 0c 00 00       	call   38a3 <unlink>
  for(i = 0; i < 50 + 1; i++){
    2c14:	83 c4 10             	add    $0x10,%esp
    2c17:	83 eb 01             	sub    $0x1,%ebx
    2c1a:	0f 85 50 ff ff ff    	jne    2b70 <iref+0x20>
  chdir("/");
    2c20:	83 ec 0c             	sub    $0xc,%esp
    2c23:	68 f1 3c 00 00       	push   $0x3cf1
    2c28:	e8 96 0c 00 00       	call   38c3 <chdir>
  printf(1, "empty file name OK\n");
    2c2d:	58                   	pop    %eax
    2c2e:	5a                   	pop    %edx
    2c2f:	68 44 4a 00 00       	push   $0x4a44
    2c34:	6a 01                	push   $0x1
    2c36:	e8 65 0d 00 00       	call   39a0 <printf>
}
    2c3b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    2c3e:	83 c4 10             	add    $0x10,%esp
    2c41:	c9                   	leave
    2c42:	c3                   	ret
      printf(1, "mkdir irefd failed\n");
    2c43:	83 ec 08             	sub    $0x8,%esp
    2c46:	68 1c 4a 00 00       	push   $0x4a1c
    2c4b:	6a 01                	push   $0x1
    2c4d:	e8 4e 0d 00 00       	call   39a0 <printf>
      exit();
    2c52:	e8 fc 0b 00 00       	call   3853 <exit>
      printf(1, "chdir irefd failed\n");
    2c57:	83 ec 08             	sub    $0x8,%esp
    2c5a:	68 30 4a 00 00       	push   $0x4a30
    2c5f:	6a 01                	push   $0x1
    2c61:	e8 3a 0d 00 00       	call   39a0 <printf>
      exit();
    2c66:	e8 e8 0b 00 00       	call   3853 <exit>
    2c6b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00002c70 <forktest>:
{
    2c70:	55                   	push   %ebp
    2c71:	89 e5                	mov    %esp,%ebp
    2c73:	53                   	push   %ebx
  for(n=0; n<1000; n++){
    2c74:	31 db                	xor    %ebx,%ebx
{
    2c76:	83 ec 0c             	sub    $0xc,%esp
  printf(1, "fork test\n");
    2c79:	68 58 4a 00 00       	push   $0x4a58
    2c7e:	6a 01                	push   $0x1
    2c80:	e8 1b 0d 00 00       	call   39a0 <printf>
    2c85:	83 c4 10             	add    $0x10,%esp
    2c88:	eb 13                	jmp    2c9d <forktest+0x2d>
    2c8a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    if(pid == 0)
    2c90:	74 4a                	je     2cdc <forktest+0x6c>
  for(n=0; n<1000; n++){
    2c92:	83 c3 01             	add    $0x1,%ebx
    2c95:	81 fb e8 03 00 00    	cmp    $0x3e8,%ebx
    2c9b:	74 6b                	je     2d08 <forktest+0x98>
    pid = fork();
    2c9d:	e8 a9 0b 00 00       	call   384b <fork>
    if(pid < 0)
    2ca2:	85 c0                	test   %eax,%eax
    2ca4:	79 ea                	jns    2c90 <forktest+0x20>
  for(; n > 0; n--){
    2ca6:	85 db                	test   %ebx,%ebx
    2ca8:	74 14                	je     2cbe <forktest+0x4e>
    2caa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    if(wait() < 0){
    2cb0:	e8 a6 0b 00 00       	call   385b <wait>
    2cb5:	85 c0                	test   %eax,%eax
    2cb7:	78 28                	js     2ce1 <forktest+0x71>
  for(; n > 0; n--){
    2cb9:	83 eb 01             	sub    $0x1,%ebx
    2cbc:	75 f2                	jne    2cb0 <forktest+0x40>
  if(wait() != -1){
    2cbe:	e8 98 0b 00 00       	call   385b <wait>
    2cc3:	83 f8 ff             	cmp    $0xffffffff,%eax
    2cc6:	75 2d                	jne    2cf5 <forktest+0x85>
  printf(1, "fork test OK\n");
    2cc8:	83 ec 08             	sub    $0x8,%esp
    2ccb:	68 8a 4a 00 00       	push   $0x4a8a
    2cd0:	6a 01                	push   $0x1
    2cd2:	e8 c9 0c 00 00       	call   39a0 <printf>
}
    2cd7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    2cda:	c9                   	leave
    2cdb:	c3                   	ret
      exit();
    2cdc:	e8 72 0b 00 00       	call   3853 <exit>
      printf(1, "wait stopped early\n");
    2ce1:	83 ec 08             	sub    $0x8,%esp
    2ce4:	68 63 4a 00 00       	push   $0x4a63
    2ce9:	6a 01                	push   $0x1
    2ceb:	e8 b0 0c 00 00       	call   39a0 <printf>
      exit();
    2cf0:	e8 5e 0b 00 00       	call   3853 <exit>
    printf(1, "wait got too many\n");
    2cf5:	52                   	push   %edx
    2cf6:	52                   	push   %edx
    2cf7:	68 77 4a 00 00       	push   $0x4a77
    2cfc:	6a 01                	push   $0x1
    2cfe:	e8 9d 0c 00 00       	call   39a0 <printf>
    exit();
    2d03:	e8 4b 0b 00 00       	call   3853 <exit>
    printf(1, "fork claimed to work 1000 times!\n");
    2d08:	50                   	push   %eax
    2d09:	50                   	push   %eax
    2d0a:	68 e0 51 00 00       	push   $0x51e0
    2d0f:	6a 01                	push   $0x1
    2d11:	e8 8a 0c 00 00       	call   39a0 <printf>
    exit();
    2d16:	e8 38 0b 00 00       	call   3853 <exit>
    2d1b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00002d20 <sbrktest>:
{
    2d20:	55                   	push   %ebp
    2d21:	89 e5                	mov    %esp,%ebp
    2d23:	57                   	push   %edi
    2d24:	56                   	push   %esi
  for(i = 0; i < 5000; i++){
    2d25:	31 f6                	xor    %esi,%esi
{
    2d27:	53                   	push   %ebx
    2d28:	83 ec 64             	sub    $0x64,%esp
  printf(stdout, "sbrk test\n");
    2d2b:	68 98 4a 00 00       	push   $0x4a98
    2d30:	ff 35 40 5d 00 00    	push   0x5d40
    2d36:	e8 65 0c 00 00       	call   39a0 <printf>
  oldbrk = sbrk(0);
    2d3b:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
    2d42:	e8 94 0b 00 00       	call   38db <sbrk>
    2d47:	89 45 a4             	mov    %eax,-0x5c(%ebp)
  a = sbrk(0);
    2d4a:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
    2d51:	e8 85 0b 00 00       	call   38db <sbrk>
    2d56:	83 c4 10             	add    $0x10,%esp
    2d59:	89 c3                	mov    %eax,%ebx
  for(i = 0; i < 5000; i++){
    2d5b:	eb 05                	jmp    2d62 <sbrktest+0x42>
    2d5d:	8d 76 00             	lea    0x0(%esi),%esi
    2d60:	89 c3                	mov    %eax,%ebx
    b = sbrk(1);
    2d62:	83 ec 0c             	sub    $0xc,%esp
    2d65:	6a 01                	push   $0x1
    2d67:	e8 6f 0b 00 00       	call   38db <sbrk>
    if(b != a){
    2d6c:	83 c4 10             	add    $0x10,%esp
    2d6f:	39 d8                	cmp    %ebx,%eax
    2d71:	0f 85 9c 02 00 00    	jne    3013 <sbrktest+0x2f3>
  for(i = 0; i < 5000; i++){
    2d77:	83 c6 01             	add    $0x1,%esi
    *b = 1;
    2d7a:	c6 03 01             	movb   $0x1,(%ebx)
    a = b + 1;
    2d7d:	8d 43 01             	lea    0x1(%ebx),%eax
  for(i = 0; i < 5000; i++){
    2d80:	81 fe 88 13 00 00    	cmp    $0x1388,%esi
    2d86:	75 d8                	jne    2d60 <sbrktest+0x40>
  pid = fork();
    2d88:	e8 be 0a 00 00       	call   384b <fork>
    2d8d:	89 c6                	mov    %eax,%esi
  if(pid < 0){
    2d8f:	85 c0                	test   %eax,%eax
    2d91:	0f 88 02 03 00 00    	js     3099 <sbrktest+0x379>
  c = sbrk(1);
    2d97:	83 ec 0c             	sub    $0xc,%esp
  if(c != a + 1){
    2d9a:	83 c3 02             	add    $0x2,%ebx
  c = sbrk(1);
    2d9d:	6a 01                	push   $0x1
    2d9f:	e8 37 0b 00 00       	call   38db <sbrk>
  c = sbrk(1);
    2da4:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
    2dab:	e8 2b 0b 00 00       	call   38db <sbrk>
  if(c != a + 1){
    2db0:	83 c4 10             	add    $0x10,%esp
    2db3:	39 c3                	cmp    %eax,%ebx
    2db5:	0f 85 3b 03 00 00    	jne    30f6 <sbrktest+0x3d6>
  if(pid == 0)
    2dbb:	85 f6                	test   %esi,%esi
    2dbd:	0f 84 2e 03 00 00    	je     30f1 <sbrktest+0x3d1>
  wait();
    2dc3:	e8 93 0a 00 00       	call   385b <wait>
  a = sbrk(0);
    2dc8:	83 ec 0c             	sub    $0xc,%esp
    2dcb:	6a 00                	push   $0x0
    2dcd:	e8 09 0b 00 00       	call   38db <sbrk>
    2dd2:	89 c3                	mov    %eax,%ebx
  amt = (BIG) - (uint)a;
    2dd4:	b8 00 00 40 06       	mov    $0x6400000,%eax
    2dd9:	29 d8                	sub    %ebx,%eax
  p = sbrk(amt);
    2ddb:	89 04 24             	mov    %eax,(%esp)
    2dde:	e8 f8 0a 00 00       	call   38db <sbrk>
  if (p != a) {
    2de3:	83 c4 10             	add    $0x10,%esp
    2de6:	39 c3                	cmp    %eax,%ebx
    2de8:	0f 85 94 02 00 00    	jne    3082 <sbrktest+0x362>
  a = sbrk(0);
    2dee:	83 ec 0c             	sub    $0xc,%esp
  *lastaddr = 99;
    2df1:	c6 05 ff ff 3f 06 63 	movb   $0x63,0x63fffff
  a = sbrk(0);
    2df8:	6a 00                	push   $0x0
    2dfa:	e8 dc 0a 00 00       	call   38db <sbrk>
  c = sbrk(-4096);
    2dff:	c7 04 24 00 f0 ff ff 	movl   $0xfffff000,(%esp)
  a = sbrk(0);
    2e06:	89 c3                	mov    %eax,%ebx
  c = sbrk(-4096);
    2e08:	e8 ce 0a 00 00       	call   38db <sbrk>
  if(c == (char*)0xffffffff){
    2e0d:	83 c4 10             	add    $0x10,%esp
    2e10:	83 f8 ff             	cmp    $0xffffffff,%eax
    2e13:	0f 84 22 03 00 00    	je     313b <sbrktest+0x41b>
  c = sbrk(0);
    2e19:	83 ec 0c             	sub    $0xc,%esp
    2e1c:	6a 00                	push   $0x0
    2e1e:	e8 b8 0a 00 00       	call   38db <sbrk>
  if(c != a - 4096){
    2e23:	8d 93 00 f0 ff ff    	lea    -0x1000(%ebx),%edx
    2e29:	83 c4 10             	add    $0x10,%esp
    2e2c:	39 d0                	cmp    %edx,%eax
    2e2e:	0f 85 f0 02 00 00    	jne    3124 <sbrktest+0x404>
  a = sbrk(0);
    2e34:	83 ec 0c             	sub    $0xc,%esp
    2e37:	6a 00                	push   $0x0
    2e39:	e8 9d 0a 00 00       	call   38db <sbrk>
  c = sbrk(4096);
    2e3e:	c7 04 24 00 10 00 00 	movl   $0x1000,(%esp)
  a = sbrk(0);
    2e45:	89 c3                	mov    %eax,%ebx
  c = sbrk(4096);
    2e47:	e8 8f 0a 00 00       	call   38db <sbrk>
  if(c != a || sbrk(0) != a + 4096){
    2e4c:	83 c4 10             	add    $0x10,%esp
  c = sbrk(4096);
    2e4f:	89 c6                	mov    %eax,%esi
  if(c != a || sbrk(0) != a + 4096){
    2e51:	39 c3                	cmp    %eax,%ebx
    2e53:	0f 85 b4 02 00 00    	jne    310d <sbrktest+0x3ed>
    2e59:	83 ec 0c             	sub    $0xc,%esp
    2e5c:	6a 00                	push   $0x0
    2e5e:	e8 78 0a 00 00       	call   38db <sbrk>
    2e63:	8d 93 00 10 00 00    	lea    0x1000(%ebx),%edx
    2e69:	83 c4 10             	add    $0x10,%esp
    2e6c:	39 c2                	cmp    %eax,%edx
    2e6e:	0f 85 99 02 00 00    	jne    310d <sbrktest+0x3ed>
  if(*lastaddr == 99){
    2e74:	80 3d ff ff 3f 06 63 	cmpb   $0x63,0x63fffff
    2e7b:	0f 84 2f 02 00 00    	je     30b0 <sbrktest+0x390>
  a = sbrk(0);
    2e81:	83 ec 0c             	sub    $0xc,%esp
    2e84:	6a 00                	push   $0x0
    2e86:	e8 50 0a 00 00       	call   38db <sbrk>
  c = sbrk(-(sbrk(0) - oldbrk));
    2e8b:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
  a = sbrk(0);
    2e92:	89 c3                	mov    %eax,%ebx
  c = sbrk(-(sbrk(0) - oldbrk));
    2e94:	e8 42 0a 00 00       	call   38db <sbrk>
    2e99:	89 c2                	mov    %eax,%edx
    2e9b:	8b 45 a4             	mov    -0x5c(%ebp),%eax
    2e9e:	29 d0                	sub    %edx,%eax
    2ea0:	89 04 24             	mov    %eax,(%esp)
    2ea3:	e8 33 0a 00 00       	call   38db <sbrk>
  if(c != a){
    2ea8:	83 c4 10             	add    $0x10,%esp
    2eab:	39 c3                	cmp    %eax,%ebx
    2ead:	0f 85 b8 01 00 00    	jne    306b <sbrktest+0x34b>
  for(a = (char*)(KERNBASE); a < (char*) (KERNBASE+2000000); a += 50000){
    2eb3:	bb 00 00 00 80       	mov    $0x80000000,%ebx
    2eb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    2ebf:	00 
    ppid = getpid();
    2ec0:	e8 0e 0a 00 00       	call   38d3 <getpid>
    2ec5:	89 c6                	mov    %eax,%esi
    pid = fork();
    2ec7:	e8 7f 09 00 00       	call   384b <fork>
    if(pid < 0){
    2ecc:	85 c0                	test   %eax,%eax
    2ece:	0f 88 5d 01 00 00    	js     3031 <sbrktest+0x311>
    if(pid == 0){
    2ed4:	0f 84 6f 01 00 00    	je     3049 <sbrktest+0x329>
    wait();
    2eda:	e8 7c 09 00 00       	call   385b <wait>
  for(a = (char*)(KERNBASE); a < (char*) (KERNBASE+2000000); a += 50000){
    2edf:	81 c3 50 c3 00 00    	add    $0xc350,%ebx
    2ee5:	81 fb 80 84 1e 80    	cmp    $0x801e8480,%ebx
    2eeb:	75 d3                	jne    2ec0 <sbrktest+0x1a0>
  if(pipe(fds) != 0){
    2eed:	83 ec 0c             	sub    $0xc,%esp
    2ef0:	8d 45 b8             	lea    -0x48(%ebp),%eax
    2ef3:	50                   	push   %eax
    2ef4:	e8 6a 09 00 00       	call   3863 <pipe>
    2ef9:	83 c4 10             	add    $0x10,%esp
    2efc:	85 c0                	test   %eax,%eax
    2efe:	0f 85 da 01 00 00    	jne    30de <sbrktest+0x3be>
    2f04:	8d 5d c0             	lea    -0x40(%ebp),%ebx
    2f07:	8d 75 e8             	lea    -0x18(%ebp),%esi
    2f0a:	89 df                	mov    %ebx,%edi
    2f0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if((pids[i] = fork()) == 0){
    2f10:	e8 36 09 00 00       	call   384b <fork>
    2f15:	89 07                	mov    %eax,(%edi)
    2f17:	85 c0                	test   %eax,%eax
    2f19:	0f 84 91 00 00 00    	je     2fb0 <sbrktest+0x290>
    if(pids[i] != -1)
    2f1f:	83 f8 ff             	cmp    $0xffffffff,%eax
    2f22:	74 14                	je     2f38 <sbrktest+0x218>
      read(fds[0], &scratch, 1);
    2f24:	83 ec 04             	sub    $0x4,%esp
    2f27:	8d 45 b7             	lea    -0x49(%ebp),%eax
    2f2a:	6a 01                	push   $0x1
    2f2c:	50                   	push   %eax
    2f2d:	ff 75 b8             	push   -0x48(%ebp)
    2f30:	e8 36 09 00 00       	call   386b <read>
    2f35:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < sizeof(pids)/sizeof(pids[0]); i++){
    2f38:	83 c7 04             	add    $0x4,%edi
    2f3b:	39 f7                	cmp    %esi,%edi
    2f3d:	75 d1                	jne    2f10 <sbrktest+0x1f0>
  c = sbrk(4096);
    2f3f:	83 ec 0c             	sub    $0xc,%esp
    2f42:	68 00 10 00 00       	push   $0x1000
    2f47:	e8 8f 09 00 00       	call   38db <sbrk>
    2f4c:	83 c4 10             	add    $0x10,%esp
    2f4f:	89 c7                	mov    %eax,%edi
  for(i = 0; i < sizeof(pids)/sizeof(pids[0]); i++){
    2f51:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if(pids[i] == -1)
    2f58:	8b 03                	mov    (%ebx),%eax
    2f5a:	83 f8 ff             	cmp    $0xffffffff,%eax
    2f5d:	74 11                	je     2f70 <sbrktest+0x250>
    kill(pids[i]);
    2f5f:	83 ec 0c             	sub    $0xc,%esp
    2f62:	50                   	push   %eax
    2f63:	e8 1b 09 00 00       	call   3883 <kill>
    wait();
    2f68:	e8 ee 08 00 00       	call   385b <wait>
    2f6d:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < sizeof(pids)/sizeof(pids[0]); i++){
    2f70:	83 c3 04             	add    $0x4,%ebx
    2f73:	39 f3                	cmp    %esi,%ebx
    2f75:	75 e1                	jne    2f58 <sbrktest+0x238>
  if(c == (char*)0xffffffff){
    2f77:	83 ff ff             	cmp    $0xffffffff,%edi
    2f7a:	0f 84 47 01 00 00    	je     30c7 <sbrktest+0x3a7>
  if(sbrk(0) > oldbrk)
    2f80:	83 ec 0c             	sub    $0xc,%esp
    2f83:	6a 00                	push   $0x0
    2f85:	e8 51 09 00 00       	call   38db <sbrk>
    2f8a:	83 c4 10             	add    $0x10,%esp
    2f8d:	39 45 a4             	cmp    %eax,-0x5c(%ebp)
    2f90:	72 60                	jb     2ff2 <sbrktest+0x2d2>
  printf(stdout, "sbrk test OK\n");
    2f92:	83 ec 08             	sub    $0x8,%esp
    2f95:	68 40 4b 00 00       	push   $0x4b40
    2f9a:	ff 35 40 5d 00 00    	push   0x5d40
    2fa0:	e8 fb 09 00 00       	call   39a0 <printf>
}
    2fa5:	83 c4 10             	add    $0x10,%esp
    2fa8:	8d 65 f4             	lea    -0xc(%ebp),%esp
    2fab:	5b                   	pop    %ebx
    2fac:	5e                   	pop    %esi
    2fad:	5f                   	pop    %edi
    2fae:	5d                   	pop    %ebp
    2faf:	c3                   	ret
      sbrk(BIG - (uint)sbrk(0));
    2fb0:	83 ec 0c             	sub    $0xc,%esp
    2fb3:	6a 00                	push   $0x0
    2fb5:	e8 21 09 00 00       	call   38db <sbrk>
    2fba:	89 c2                	mov    %eax,%edx
    2fbc:	b8 00 00 40 06       	mov    $0x6400000,%eax
    2fc1:	29 d0                	sub    %edx,%eax
    2fc3:	89 04 24             	mov    %eax,(%esp)
    2fc6:	e8 10 09 00 00       	call   38db <sbrk>
      write(fds[1], "x", 1);
    2fcb:	83 c4 0c             	add    $0xc,%esp
    2fce:	6a 01                	push   $0x1
    2fd0:	68 01 46 00 00       	push   $0x4601
    2fd5:	ff 75 bc             	push   -0x44(%ebp)
    2fd8:	e8 96 08 00 00       	call   3873 <write>
    2fdd:	83 c4 10             	add    $0x10,%esp
      for(;;) sleep(1000);
    2fe0:	83 ec 0c             	sub    $0xc,%esp
    2fe3:	68 e8 03 00 00       	push   $0x3e8
    2fe8:	e8 f6 08 00 00       	call   38e3 <sleep>
    2fed:	83 c4 10             	add    $0x10,%esp
    2ff0:	eb ee                	jmp    2fe0 <sbrktest+0x2c0>
    sbrk(-(sbrk(0) - oldbrk));
    2ff2:	83 ec 0c             	sub    $0xc,%esp
    2ff5:	6a 00                	push   $0x0
    2ff7:	e8 df 08 00 00       	call   38db <sbrk>
    2ffc:	89 c2                	mov    %eax,%edx
    2ffe:	8b 45 a4             	mov    -0x5c(%ebp),%eax
    3001:	29 d0                	sub    %edx,%eax
    3003:	89 04 24             	mov    %eax,(%esp)
    3006:	e8 d0 08 00 00       	call   38db <sbrk>
    300b:	83 c4 10             	add    $0x10,%esp
    300e:	e9 7f ff ff ff       	jmp    2f92 <sbrktest+0x272>
      printf(stdout, "sbrk test failed %d %x %x\n", i, a, b);
    3013:	83 ec 0c             	sub    $0xc,%esp
    3016:	50                   	push   %eax
    3017:	53                   	push   %ebx
    3018:	56                   	push   %esi
    3019:	68 a3 4a 00 00       	push   $0x4aa3
    301e:	ff 35 40 5d 00 00    	push   0x5d40
    3024:	e8 77 09 00 00       	call   39a0 <printf>
      exit();
    3029:	83 c4 20             	add    $0x20,%esp
    302c:	e8 22 08 00 00       	call   3853 <exit>
      printf(stdout, "fork failed\n");
    3031:	83 ec 08             	sub    $0x8,%esp
    3034:	68 e9 4b 00 00       	push   $0x4be9
    3039:	ff 35 40 5d 00 00    	push   0x5d40
    303f:	e8 5c 09 00 00       	call   39a0 <printf>
      exit();
    3044:	e8 0a 08 00 00       	call   3853 <exit>
      printf(stdout, "oops could read %x = %x\n", a, *a);
    3049:	0f be 03             	movsbl (%ebx),%eax
    304c:	50                   	push   %eax
    304d:	53                   	push   %ebx
    304e:	68 0c 4b 00 00       	push   $0x4b0c
    3053:	ff 35 40 5d 00 00    	push   0x5d40
    3059:	e8 42 09 00 00       	call   39a0 <printf>
      kill(ppid);
    305e:	89 34 24             	mov    %esi,(%esp)
    3061:	e8 1d 08 00 00       	call   3883 <kill>
      exit();
    3066:	e8 e8 07 00 00       	call   3853 <exit>
    printf(stdout, "sbrk downsize failed, a %x c %x\n", a, c);
    306b:	50                   	push   %eax
    306c:	53                   	push   %ebx
    306d:	68 d4 52 00 00       	push   $0x52d4
    3072:	ff 35 40 5d 00 00    	push   0x5d40
    3078:	e8 23 09 00 00       	call   39a0 <printf>
    exit();
    307d:	e8 d1 07 00 00       	call   3853 <exit>
    printf(stdout, "sbrk test failed to grow big address space; enough phys mem?\n");
    3082:	56                   	push   %esi
    3083:	56                   	push   %esi
    3084:	68 04 52 00 00       	push   $0x5204
    3089:	ff 35 40 5d 00 00    	push   0x5d40
    308f:	e8 0c 09 00 00       	call   39a0 <printf>
    exit();
    3094:	e8 ba 07 00 00       	call   3853 <exit>
    printf(stdout, "sbrk test fork failed\n");
    3099:	50                   	push   %eax
    309a:	50                   	push   %eax
    309b:	68 be 4a 00 00       	push   $0x4abe
    30a0:	ff 35 40 5d 00 00    	push   0x5d40
    30a6:	e8 f5 08 00 00       	call   39a0 <printf>
    exit();
    30ab:	e8 a3 07 00 00       	call   3853 <exit>
    printf(stdout, "sbrk de-allocation didn't really deallocate\n");
    30b0:	51                   	push   %ecx
    30b1:	51                   	push   %ecx
    30b2:	68 a4 52 00 00       	push   $0x52a4
    30b7:	ff 35 40 5d 00 00    	push   0x5d40
    30bd:	e8 de 08 00 00       	call   39a0 <printf>
    exit();
    30c2:	e8 8c 07 00 00       	call   3853 <exit>
    printf(stdout, "failed sbrk leaked memory\n");
    30c7:	50                   	push   %eax
    30c8:	50                   	push   %eax
    30c9:	68 25 4b 00 00       	push   $0x4b25
    30ce:	ff 35 40 5d 00 00    	push   0x5d40
    30d4:	e8 c7 08 00 00       	call   39a0 <printf>
    exit();
    30d9:	e8 75 07 00 00       	call   3853 <exit>
    printf(1, "pipe() failed\n");
    30de:	52                   	push   %edx
    30df:	52                   	push   %edx
    30e0:	68 e1 3f 00 00       	push   $0x3fe1
    30e5:	6a 01                	push   $0x1
    30e7:	e8 b4 08 00 00       	call   39a0 <printf>
    exit();
    30ec:	e8 62 07 00 00       	call   3853 <exit>
    exit();
    30f1:	e8 5d 07 00 00       	call   3853 <exit>
    printf(stdout, "sbrk test failed post-fork\n");
    30f6:	57                   	push   %edi
    30f7:	57                   	push   %edi
    30f8:	68 d5 4a 00 00       	push   $0x4ad5
    30fd:	ff 35 40 5d 00 00    	push   0x5d40
    3103:	e8 98 08 00 00       	call   39a0 <printf>
    exit();
    3108:	e8 46 07 00 00       	call   3853 <exit>
    printf(stdout, "sbrk re-allocation failed, a %x c %x\n", a, c);
    310d:	56                   	push   %esi
    310e:	53                   	push   %ebx
    310f:	68 7c 52 00 00       	push   $0x527c
    3114:	ff 35 40 5d 00 00    	push   0x5d40
    311a:	e8 81 08 00 00       	call   39a0 <printf>
    exit();
    311f:	e8 2f 07 00 00       	call   3853 <exit>
    printf(stdout, "sbrk deallocation produced wrong address, a %x c %x\n", a, c);
    3124:	50                   	push   %eax
    3125:	53                   	push   %ebx
    3126:	68 44 52 00 00       	push   $0x5244
    312b:	ff 35 40 5d 00 00    	push   0x5d40
    3131:	e8 6a 08 00 00       	call   39a0 <printf>
    exit();
    3136:	e8 18 07 00 00       	call   3853 <exit>
    printf(stdout, "sbrk could not deallocate\n");
    313b:	53                   	push   %ebx
    313c:	53                   	push   %ebx
    313d:	68 f1 4a 00 00       	push   $0x4af1
    3142:	ff 35 40 5d 00 00    	push   0x5d40
    3148:	e8 53 08 00 00       	call   39a0 <printf>
    exit();
    314d:	e8 01 07 00 00       	call   3853 <exit>
    3152:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    3159:	00 
    315a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00003160 <validateint>:
}
    3160:	c3                   	ret
    3161:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    3168:	00 
    3169:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

00003170 <validatetest>:
{
    3170:	55                   	push   %ebp
    3171:	89 e5                	mov    %esp,%ebp
    3173:	56                   	push   %esi
  for(p = 0; p <= (uint)hi; p += 4096){
    3174:	31 f6                	xor    %esi,%esi
{
    3176:	53                   	push   %ebx
  printf(stdout, "validate test\n");
    3177:	83 ec 08             	sub    $0x8,%esp
    317a:	68 4e 4b 00 00       	push   $0x4b4e
    317f:	ff 35 40 5d 00 00    	push   0x5d40
    3185:	e8 16 08 00 00       	call   39a0 <printf>
    318a:	83 c4 10             	add    $0x10,%esp
    318d:	8d 76 00             	lea    0x0(%esi),%esi
    if((pid = fork()) == 0){
    3190:	e8 b6 06 00 00       	call   384b <fork>
    3195:	89 c3                	mov    %eax,%ebx
    3197:	85 c0                	test   %eax,%eax
    3199:	74 63                	je     31fe <validatetest+0x8e>
    sleep(0);
    319b:	83 ec 0c             	sub    $0xc,%esp
    319e:	6a 00                	push   $0x0
    31a0:	e8 3e 07 00 00       	call   38e3 <sleep>
    sleep(0);
    31a5:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
    31ac:	e8 32 07 00 00       	call   38e3 <sleep>
    kill(pid);
    31b1:	89 1c 24             	mov    %ebx,(%esp)
    31b4:	e8 ca 06 00 00       	call   3883 <kill>
    wait();
    31b9:	e8 9d 06 00 00       	call   385b <wait>
    if(link("nosuchfile", (char*)p) != -1){
    31be:	58                   	pop    %eax
    31bf:	5a                   	pop    %edx
    31c0:	56                   	push   %esi
    31c1:	68 5d 4b 00 00       	push   $0x4b5d
    31c6:	e8 e8 06 00 00       	call   38b3 <link>
    31cb:	83 c4 10             	add    $0x10,%esp
    31ce:	83 f8 ff             	cmp    $0xffffffff,%eax
    31d1:	75 30                	jne    3203 <validatetest+0x93>
  for(p = 0; p <= (uint)hi; p += 4096){
    31d3:	81 c6 00 10 00 00    	add    $0x1000,%esi
    31d9:	81 fe 00 40 11 00    	cmp    $0x114000,%esi
    31df:	75 af                	jne    3190 <validatetest+0x20>
  printf(stdout, "validate ok\n");
    31e1:	83 ec 08             	sub    $0x8,%esp
    31e4:	68 81 4b 00 00       	push   $0x4b81
    31e9:	ff 35 40 5d 00 00    	push   0x5d40
    31ef:	e8 ac 07 00 00       	call   39a0 <printf>
}
    31f4:	83 c4 10             	add    $0x10,%esp
    31f7:	8d 65 f8             	lea    -0x8(%ebp),%esp
    31fa:	5b                   	pop    %ebx
    31fb:	5e                   	pop    %esi
    31fc:	5d                   	pop    %ebp
    31fd:	c3                   	ret
      exit();
    31fe:	e8 50 06 00 00       	call   3853 <exit>
      printf(stdout, "link should not succeed\n");
    3203:	83 ec 08             	sub    $0x8,%esp
    3206:	68 68 4b 00 00       	push   $0x4b68
    320b:	ff 35 40 5d 00 00    	push   0x5d40
    3211:	e8 8a 07 00 00       	call   39a0 <printf>
      exit();
    3216:	e8 38 06 00 00       	call   3853 <exit>
    321b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00003220 <bsstest>:
{
    3220:	55                   	push   %ebp
    3221:	89 e5                	mov    %esp,%ebp
    3223:	83 ec 10             	sub    $0x10,%esp
  printf(stdout, "bss test\n");
    3226:	68 8e 4b 00 00       	push   $0x4b8e
    322b:	ff 35 40 5d 00 00    	push   0x5d40
    3231:	e8 6a 07 00 00       	call   39a0 <printf>
    3236:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < sizeof(uninit); i++){
    3239:	31 c0                	xor    %eax,%eax
    323b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    if(uninit[i] != '\0'){
    3240:	80 b8 00 5e 00 00 00 	cmpb   $0x0,0x5e00(%eax)
    3247:	75 22                	jne    326b <bsstest+0x4b>
  for(i = 0; i < sizeof(uninit); i++){
    3249:	83 c0 01             	add    $0x1,%eax
    324c:	3d 10 27 00 00       	cmp    $0x2710,%eax
    3251:	75 ed                	jne    3240 <bsstest+0x20>
  printf(stdout, "bss test ok\n");
    3253:	83 ec 08             	sub    $0x8,%esp
    3256:	68 a9 4b 00 00       	push   $0x4ba9
    325b:	ff 35 40 5d 00 00    	push   0x5d40
    3261:	e8 3a 07 00 00       	call   39a0 <printf>
}
    3266:	83 c4 10             	add    $0x10,%esp
    3269:	c9                   	leave
    326a:	c3                   	ret
      printf(stdout, "bss test failed\n");
    326b:	83 ec 08             	sub    $0x8,%esp
    326e:	68 98 4b 00 00       	push   $0x4b98
    3273:	ff 35 40 5d 00 00    	push   0x5d40
    3279:	e8 22 07 00 00       	call   39a0 <printf>
      exit();
    327e:	e8 d0 05 00 00       	call   3853 <exit>
    3283:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    328a:	00 
    328b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00003290 <bigargtest>:
{
    3290:	55                   	push   %ebp
    3291:	89 e5                	mov    %esp,%ebp
    3293:	83 ec 14             	sub    $0x14,%esp
  unlink("bigarg-ok");
    3296:	68 b6 4b 00 00       	push   $0x4bb6
    329b:	e8 03 06 00 00       	call   38a3 <unlink>
  pid = fork();
    32a0:	e8 a6 05 00 00       	call   384b <fork>
  if(pid == 0){
    32a5:	83 c4 10             	add    $0x10,%esp
    32a8:	85 c0                	test   %eax,%eax
    32aa:	74 3f                	je     32eb <bigargtest+0x5b>
  } else if(pid < 0){
    32ac:	0f 88 d9 00 00 00    	js     338b <bigargtest+0xfb>
  wait();
    32b2:	e8 a4 05 00 00       	call   385b <wait>
  fd = open("bigarg-ok", 0);
    32b7:	83 ec 08             	sub    $0x8,%esp
    32ba:	6a 00                	push   $0x0
    32bc:	68 b6 4b 00 00       	push   $0x4bb6
    32c1:	e8 cd 05 00 00       	call   3893 <open>
  if(fd < 0){
    32c6:	83 c4 10             	add    $0x10,%esp
    32c9:	85 c0                	test   %eax,%eax
    32cb:	0f 88 a3 00 00 00    	js     3374 <bigargtest+0xe4>
  close(fd);
    32d1:	83 ec 0c             	sub    $0xc,%esp
    32d4:	50                   	push   %eax
    32d5:	e8 a1 05 00 00       	call   387b <close>
  unlink("bigarg-ok");
    32da:	c7 04 24 b6 4b 00 00 	movl   $0x4bb6,(%esp)
    32e1:	e8 bd 05 00 00       	call   38a3 <unlink>
}
    32e6:	83 c4 10             	add    $0x10,%esp
    32e9:	c9                   	leave
    32ea:	c3                   	ret
      args[i] = "bigargs test: failed\n                                                                                                                                                                                                       ";
    32eb:	c7 04 85 60 5d 00 00 	movl   $0x52f8,0x5d60(,%eax,4)
    32f2:	f8 52 00 00 
    for(i = 0; i < MAXARG-1; i++)
    32f6:	b8 01 00 00 00       	mov    $0x1,%eax
      args[i] = "bigargs test: failed\n                                                                                                                                                                                                       ";
    32fb:	c7 04 85 60 5d 00 00 	movl   $0x52f8,0x5d60(,%eax,4)
    3302:	f8 52 00 00 
    3306:	c7 04 85 64 5d 00 00 	movl   $0x52f8,0x5d64(,%eax,4)
    330d:	f8 52 00 00 
    for(i = 0; i < MAXARG-1; i++)
    3311:	83 c0 02             	add    $0x2,%eax
    3314:	83 f8 1f             	cmp    $0x1f,%eax
    3317:	75 e2                	jne    32fb <bigargtest+0x6b>
    printf(stdout, "bigarg test\n");
    3319:	50                   	push   %eax
    args[MAXARG-1] = 0;
    331a:	31 c9                	xor    %ecx,%ecx
    printf(stdout, "bigarg test\n");
    331c:	50                   	push   %eax
    331d:	68 c0 4b 00 00       	push   $0x4bc0
    3322:	ff 35 40 5d 00 00    	push   0x5d40
    args[MAXARG-1] = 0;
    3328:	89 0d dc 5d 00 00    	mov    %ecx,0x5ddc
    printf(stdout, "bigarg test\n");
    332e:	e8 6d 06 00 00       	call   39a0 <printf>
    exec("echo", args);
    3333:	58                   	pop    %eax
    3334:	5a                   	pop    %edx
    3335:	68 60 5d 00 00       	push   $0x5d60
    333a:	68 8d 3d 00 00       	push   $0x3d8d
    333f:	e8 47 05 00 00       	call   388b <exec>
    printf(stdout, "bigarg test ok\n");
    3344:	59                   	pop    %ecx
    3345:	58                   	pop    %eax
    3346:	68 cd 4b 00 00       	push   $0x4bcd
    334b:	ff 35 40 5d 00 00    	push   0x5d40
    3351:	e8 4a 06 00 00       	call   39a0 <printf>
    fd = open("bigarg-ok", O_CREATE);
    3356:	58                   	pop    %eax
    3357:	5a                   	pop    %edx
    3358:	68 00 02 00 00       	push   $0x200
    335d:	68 b6 4b 00 00       	push   $0x4bb6
    3362:	e8 2c 05 00 00       	call   3893 <open>
    close(fd);
    3367:	89 04 24             	mov    %eax,(%esp)
    336a:	e8 0c 05 00 00       	call   387b <close>
    exit();
    336f:	e8 df 04 00 00       	call   3853 <exit>
    printf(stdout, "bigarg test failed!\n");
    3374:	50                   	push   %eax
    3375:	50                   	push   %eax
    3376:	68 f6 4b 00 00       	push   $0x4bf6
    337b:	ff 35 40 5d 00 00    	push   0x5d40
    3381:	e8 1a 06 00 00       	call   39a0 <printf>
    exit();
    3386:	e8 c8 04 00 00       	call   3853 <exit>
    printf(stdout, "bigargtest: fork failed\n");
    338b:	52                   	push   %edx
    338c:	52                   	push   %edx
    338d:	68 dd 4b 00 00       	push   $0x4bdd
    3392:	ff 35 40 5d 00 00    	push   0x5d40
    3398:	e8 03 06 00 00       	call   39a0 <printf>
    exit();
    339d:	e8 b1 04 00 00       	call   3853 <exit>
    33a2:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    33a9:	00 
    33aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

000033b0 <fsfull>:
{
    33b0:	55                   	push   %ebp
    33b1:	89 e5                	mov    %esp,%ebp
    33b3:	57                   	push   %edi
    33b4:	56                   	push   %esi
  for(nfiles = 0; ; nfiles++){
    33b5:	31 f6                	xor    %esi,%esi
{
    33b7:	53                   	push   %ebx
    33b8:	83 ec 54             	sub    $0x54,%esp
  printf(1, "fsfull test\n");
    33bb:	68 0b 4c 00 00       	push   $0x4c0b
    33c0:	6a 01                	push   $0x1
    33c2:	e8 d9 05 00 00       	call   39a0 <printf>
    33c7:	83 c4 10             	add    $0x10,%esp
    33ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    name[1] = '0' + nfiles / 1000;
    33d0:	b8 d3 4d 62 10       	mov    $0x10624dd3,%eax
    name[3] = '0' + (nfiles % 100) / 10;
    33d5:	b9 cd cc cc cc       	mov    $0xcccccccd,%ecx
    printf(1, "writing %s\n", name);
    33da:	83 ec 04             	sub    $0x4,%esp
    name[0] = 'f';
    33dd:	c6 45 a8 66          	movb   $0x66,-0x58(%ebp)
    name[1] = '0' + nfiles / 1000;
    33e1:	f7 e6                	mul    %esi
    name[5] = '\0';
    33e3:	c6 45 ad 00          	movb   $0x0,-0x53(%ebp)
    name[1] = '0' + nfiles / 1000;
    33e7:	c1 ea 06             	shr    $0x6,%edx
    33ea:	8d 42 30             	lea    0x30(%edx),%eax
    33ed:	88 45 a9             	mov    %al,-0x57(%ebp)
    name[2] = '0' + (nfiles % 1000) / 100;
    33f0:	69 c2 e8 03 00 00    	imul   $0x3e8,%edx,%eax
    33f6:	89 f2                	mov    %esi,%edx
    33f8:	29 c2                	sub    %eax,%edx
    33fa:	b8 1f 85 eb 51       	mov    $0x51eb851f,%eax
    33ff:	f7 e2                	mul    %edx
    name[3] = '0' + (nfiles % 100) / 10;
    3401:	b8 1f 85 eb 51       	mov    $0x51eb851f,%eax
    name[2] = '0' + (nfiles % 1000) / 100;
    3406:	c1 ea 05             	shr    $0x5,%edx
    3409:	83 c2 30             	add    $0x30,%edx
    340c:	88 55 aa             	mov    %dl,-0x56(%ebp)
    name[3] = '0' + (nfiles % 100) / 10;
    340f:	f7 e6                	mul    %esi
    3411:	c1 ea 05             	shr    $0x5,%edx
    3414:	6b c2 64             	imul   $0x64,%edx,%eax
    3417:	89 f2                	mov    %esi,%edx
    3419:	29 c2                	sub    %eax,%edx
    341b:	89 d0                	mov    %edx,%eax
    341d:	f7 e1                	mul    %ecx
    name[4] = '0' + (nfiles % 10);
    341f:	89 f0                	mov    %esi,%eax
    name[3] = '0' + (nfiles % 100) / 10;
    3421:	c1 ea 03             	shr    $0x3,%edx
    3424:	83 c2 30             	add    $0x30,%edx
    3427:	88 55 ab             	mov    %dl,-0x55(%ebp)
    name[4] = '0' + (nfiles % 10);
    342a:	f7 e1                	mul    %ecx
    342c:	89 f0                	mov    %esi,%eax
    342e:	c1 ea 03             	shr    $0x3,%edx
    3431:	8d 14 92             	lea    (%edx,%edx,4),%edx
    3434:	01 d2                	add    %edx,%edx
    3436:	29 d0                	sub    %edx,%eax
    3438:	83 c0 30             	add    $0x30,%eax
    343b:	88 45 ac             	mov    %al,-0x54(%ebp)
    printf(1, "writing %s\n", name);
    343e:	8d 45 a8             	lea    -0x58(%ebp),%eax
    3441:	50                   	push   %eax
    3442:	68 18 4c 00 00       	push   $0x4c18
    3447:	6a 01                	push   $0x1
    3449:	e8 52 05 00 00       	call   39a0 <printf>
    int fd = open(name, O_CREATE|O_RDWR);
    344e:	58                   	pop    %eax
    344f:	8d 45 a8             	lea    -0x58(%ebp),%eax
    3452:	5a                   	pop    %edx
    3453:	68 02 02 00 00       	push   $0x202
    3458:	50                   	push   %eax
    3459:	e8 35 04 00 00       	call   3893 <open>
    if(fd < 0){
    345e:	83 c4 10             	add    $0x10,%esp
    int fd = open(name, O_CREATE|O_RDWR);
    3461:	89 c7                	mov    %eax,%edi
    if(fd < 0){
    3463:	85 c0                	test   %eax,%eax
    3465:	78 4f                	js     34b6 <fsfull+0x106>
    int total = 0;
    3467:	31 db                	xor    %ebx,%ebx
    3469:	eb 07                	jmp    3472 <fsfull+0xc2>
    346b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
      total += cc;
    3470:	01 c3                	add    %eax,%ebx
      int cc = write(fd, buf, 512);
    3472:	83 ec 04             	sub    $0x4,%esp
    3475:	68 00 02 00 00       	push   $0x200
    347a:	68 20 85 00 00       	push   $0x8520
    347f:	57                   	push   %edi
    3480:	e8 ee 03 00 00       	call   3873 <write>
      if(cc < 512)
    3485:	83 c4 10             	add    $0x10,%esp
    3488:	3d ff 01 00 00       	cmp    $0x1ff,%eax
    348d:	7f e1                	jg     3470 <fsfull+0xc0>
    printf(1, "wrote %d bytes\n", total);
    348f:	83 ec 04             	sub    $0x4,%esp
    3492:	53                   	push   %ebx
    3493:	68 34 4c 00 00       	push   $0x4c34
    3498:	6a 01                	push   $0x1
    349a:	e8 01 05 00 00       	call   39a0 <printf>
    close(fd);
    349f:	89 3c 24             	mov    %edi,(%esp)
    34a2:	e8 d4 03 00 00       	call   387b <close>
    if(total == 0)
    34a7:	83 c4 10             	add    $0x10,%esp
    34aa:	85 db                	test   %ebx,%ebx
    34ac:	74 1e                	je     34cc <fsfull+0x11c>
  for(nfiles = 0; ; nfiles++){
    34ae:	83 c6 01             	add    $0x1,%esi
    34b1:	e9 1a ff ff ff       	jmp    33d0 <fsfull+0x20>
      printf(1, "open %s failed\n", name);
    34b6:	83 ec 04             	sub    $0x4,%esp
    34b9:	8d 45 a8             	lea    -0x58(%ebp),%eax
    34bc:	50                   	push   %eax
    34bd:	68 24 4c 00 00       	push   $0x4c24
    34c2:	6a 01                	push   $0x1
    34c4:	e8 d7 04 00 00       	call   39a0 <printf>
      break;
    34c9:	83 c4 10             	add    $0x10,%esp
    name[1] = '0' + nfiles / 1000;
    34cc:	bf d3 4d 62 10       	mov    $0x10624dd3,%edi
    name[2] = '0' + (nfiles % 1000) / 100;
    34d1:	bb 1f 85 eb 51       	mov    $0x51eb851f,%ebx
    34d6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    34dd:	00 
    34de:	66 90                	xchg   %ax,%ax
    name[1] = '0' + nfiles / 1000;
    34e0:	89 f0                	mov    %esi,%eax
    unlink(name);
    34e2:	83 ec 0c             	sub    $0xc,%esp
    name[0] = 'f';
    34e5:	c6 45 a8 66          	movb   $0x66,-0x58(%ebp)
    name[1] = '0' + nfiles / 1000;
    34e9:	f7 e7                	mul    %edi
    name[5] = '\0';
    34eb:	c6 45 ad 00          	movb   $0x0,-0x53(%ebp)
    name[1] = '0' + nfiles / 1000;
    34ef:	c1 ea 06             	shr    $0x6,%edx
    34f2:	8d 42 30             	lea    0x30(%edx),%eax
    34f5:	88 45 a9             	mov    %al,-0x57(%ebp)
    name[2] = '0' + (nfiles % 1000) / 100;
    34f8:	69 c2 e8 03 00 00    	imul   $0x3e8,%edx,%eax
    34fe:	89 f2                	mov    %esi,%edx
    3500:	29 c2                	sub    %eax,%edx
    3502:	89 d0                	mov    %edx,%eax
    3504:	f7 e3                	mul    %ebx
    name[3] = '0' + (nfiles % 100) / 10;
    3506:	89 f0                	mov    %esi,%eax
    name[2] = '0' + (nfiles % 1000) / 100;
    3508:	c1 ea 05             	shr    $0x5,%edx
    350b:	83 c2 30             	add    $0x30,%edx
    350e:	88 55 aa             	mov    %dl,-0x56(%ebp)
    name[3] = '0' + (nfiles % 100) / 10;
    3511:	f7 e3                	mul    %ebx
    3513:	c1 ea 05             	shr    $0x5,%edx
    3516:	6b ca 64             	imul   $0x64,%edx,%ecx
    3519:	89 f2                	mov    %esi,%edx
    351b:	29 ca                	sub    %ecx,%edx
    351d:	b9 cd cc cc cc       	mov    $0xcccccccd,%ecx
    3522:	89 d0                	mov    %edx,%eax
    3524:	f7 e1                	mul    %ecx
    name[4] = '0' + (nfiles % 10);
    3526:	89 f0                	mov    %esi,%eax
    name[3] = '0' + (nfiles % 100) / 10;
    3528:	c1 ea 03             	shr    $0x3,%edx
    352b:	83 c2 30             	add    $0x30,%edx
    352e:	88 55 ab             	mov    %dl,-0x55(%ebp)
    name[4] = '0' + (nfiles % 10);
    3531:	f7 e1                	mul    %ecx
    3533:	89 f0                	mov    %esi,%eax
    nfiles--;
    3535:	83 ee 01             	sub    $0x1,%esi
    name[4] = '0' + (nfiles % 10);
    3538:	c1 ea 03             	shr    $0x3,%edx
    353b:	8d 14 92             	lea    (%edx,%edx,4),%edx
    353e:	01 d2                	add    %edx,%edx
    3540:	29 d0                	sub    %edx,%eax
    3542:	83 c0 30             	add    $0x30,%eax
    3545:	88 45 ac             	mov    %al,-0x54(%ebp)
    unlink(name);
    3548:	8d 45 a8             	lea    -0x58(%ebp),%eax
    354b:	50                   	push   %eax
    354c:	e8 52 03 00 00       	call   38a3 <unlink>
  while(nfiles >= 0){
    3551:	83 c4 10             	add    $0x10,%esp
    3554:	83 fe ff             	cmp    $0xffffffff,%esi
    3557:	75 87                	jne    34e0 <fsfull+0x130>
  printf(1, "fsfull test finished\n");
    3559:	83 ec 08             	sub    $0x8,%esp
    355c:	68 44 4c 00 00       	push   $0x4c44
    3561:	6a 01                	push   $0x1
    3563:	e8 38 04 00 00       	call   39a0 <printf>
}
    3568:	83 c4 10             	add    $0x10,%esp
    356b:	8d 65 f4             	lea    -0xc(%ebp),%esp
    356e:	5b                   	pop    %ebx
    356f:	5e                   	pop    %esi
    3570:	5f                   	pop    %edi
    3571:	5d                   	pop    %ebp
    3572:	c3                   	ret
    3573:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    357a:	00 
    357b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi

00003580 <uio>:
{
    3580:	55                   	push   %ebp
    3581:	89 e5                	mov    %esp,%ebp
    3583:	83 ec 10             	sub    $0x10,%esp
  printf(1, "uio test\n");
    3586:	68 5a 4c 00 00       	push   $0x4c5a
    358b:	6a 01                	push   $0x1
    358d:	e8 0e 04 00 00       	call   39a0 <printf>
  pid = fork();
    3592:	e8 b4 02 00 00       	call   384b <fork>
  if(pid == 0){
    3597:	83 c4 10             	add    $0x10,%esp
    359a:	85 c0                	test   %eax,%eax
    359c:	74 1b                	je     35b9 <uio+0x39>
  } else if(pid < 0){
    359e:	78 3d                	js     35dd <uio+0x5d>
  wait();
    35a0:	e8 b6 02 00 00       	call   385b <wait>
  printf(1, "uio test done\n");
    35a5:	83 ec 08             	sub    $0x8,%esp
    35a8:	68 64 4c 00 00       	push   $0x4c64
    35ad:	6a 01                	push   $0x1
    35af:	e8 ec 03 00 00       	call   39a0 <printf>
}
    35b4:	83 c4 10             	add    $0x10,%esp
    35b7:	c9                   	leave
    35b8:	c3                   	ret
    asm volatile("outb %0,%1"::"a"(val), "d" (port));
    35b9:	b8 09 00 00 00       	mov    $0x9,%eax
    35be:	ba 70 00 00 00       	mov    $0x70,%edx
    35c3:	ee                   	out    %al,(%dx)
    asm volatile("inb %1,%0" : "=a" (val) : "d" (port));
    35c4:	ba 71 00 00 00       	mov    $0x71,%edx
    35c9:	ec                   	in     (%dx),%al
    printf(1, "uio: uio succeeded; test FAILED\n");
    35ca:	52                   	push   %edx
    35cb:	52                   	push   %edx
    35cc:	68 d8 53 00 00       	push   $0x53d8
    35d1:	6a 01                	push   $0x1
    35d3:	e8 c8 03 00 00       	call   39a0 <printf>
    exit();
    35d8:	e8 76 02 00 00       	call   3853 <exit>
    printf (1, "fork failed\n");
    35dd:	50                   	push   %eax
    35de:	50                   	push   %eax
    35df:	68 e9 4b 00 00       	push   $0x4be9
    35e4:	6a 01                	push   $0x1
    35e6:	e8 b5 03 00 00       	call   39a0 <printf>
    exit();
    35eb:	e8 63 02 00 00       	call   3853 <exit>

000035f0 <rand>:
  randstate = randstate * 1664525 + 1013904223;
    35f0:	69 05 3c 5d 00 00 0d 	imul   $0x19660d,0x5d3c,%eax
    35f7:	66 19 00 
    35fa:	05 5f f3 6e 3c       	add    $0x3c6ef35f,%eax
    35ff:	a3 3c 5d 00 00       	mov    %eax,0x5d3c
}
    3604:	c3                   	ret
    3605:	66 90                	xchg   %ax,%ax
    3607:	66 90                	xchg   %ax,%ax
    3609:	66 90                	xchg   %ax,%ax
    360b:	66 90                	xchg   %ax,%ax
    360d:	66 90                	xchg   %ax,%ax
    360f:	90                   	nop

00003610 <strcpy>:
#include "user.h"
#include "x86.h"

char*
strcpy(char *s, char *t)
{
    3610:	55                   	push   %ebp
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
    3611:	31 c0                	xor    %eax,%eax
{
    3613:	89 e5                	mov    %esp,%ebp
    3615:	53                   	push   %ebx
    3616:	8b 4d 08             	mov    0x8(%ebp),%ecx
    3619:	8b 5d 0c             	mov    0xc(%ebp),%ebx
    361c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  while((*s++ = *t++) != 0)
    3620:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
    3624:	88 14 01             	mov    %dl,(%ecx,%eax,1)
    3627:	83 c0 01             	add    $0x1,%eax
    362a:	84 d2                	test   %dl,%dl
    362c:	75 f2                	jne    3620 <strcpy+0x10>
    ;
  return os;
}
    362e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    3631:	89 c8                	mov    %ecx,%eax
    3633:	c9                   	leave
    3634:	c3                   	ret
    3635:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    363c:	00 
    363d:	8d 76 00             	lea    0x0(%esi),%esi

00003640 <strcmp>:

int
strcmp(const char *p, const char *q)
{
    3640:	55                   	push   %ebp
    3641:	89 e5                	mov    %esp,%ebp
    3643:	53                   	push   %ebx
    3644:	8b 55 08             	mov    0x8(%ebp),%edx
    3647:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  while(*p && *p == *q)
    364a:	0f b6 02             	movzbl (%edx),%eax
    364d:	84 c0                	test   %al,%al
    364f:	75 17                	jne    3668 <strcmp+0x28>
    3651:	eb 3a                	jmp    368d <strcmp+0x4d>
    3653:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    3658:	0f b6 42 01          	movzbl 0x1(%edx),%eax
    p++, q++;
    365c:	83 c2 01             	add    $0x1,%edx
    365f:	8d 59 01             	lea    0x1(%ecx),%ebx
  while(*p && *p == *q)
    3662:	84 c0                	test   %al,%al
    3664:	74 1a                	je     3680 <strcmp+0x40>
    3666:	89 d9                	mov    %ebx,%ecx
    3668:	0f b6 19             	movzbl (%ecx),%ebx
    366b:	38 c3                	cmp    %al,%bl
    366d:	74 e9                	je     3658 <strcmp+0x18>
  return (uchar)*p - (uchar)*q;
    366f:	29 d8                	sub    %ebx,%eax
}
    3671:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    3674:	c9                   	leave
    3675:	c3                   	ret
    3676:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    367d:	00 
    367e:	66 90                	xchg   %ax,%ax
  return (uchar)*p - (uchar)*q;
    3680:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
    3684:	31 c0                	xor    %eax,%eax
    3686:	29 d8                	sub    %ebx,%eax
}
    3688:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    368b:	c9                   	leave
    368c:	c3                   	ret
  return (uchar)*p - (uchar)*q;
    368d:	0f b6 19             	movzbl (%ecx),%ebx
    3690:	31 c0                	xor    %eax,%eax
    3692:	eb db                	jmp    366f <strcmp+0x2f>
    3694:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    369b:	00 
    369c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

000036a0 <strlen>:

uint
strlen(char *s)
{
    36a0:	55                   	push   %ebp
    36a1:	89 e5                	mov    %esp,%ebp
    36a3:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  for(n = 0; s[n]; n++)
    36a6:	80 3a 00             	cmpb   $0x0,(%edx)
    36a9:	74 15                	je     36c0 <strlen+0x20>
    36ab:	31 c0                	xor    %eax,%eax
    36ad:	8d 76 00             	lea    0x0(%esi),%esi
    36b0:	83 c0 01             	add    $0x1,%eax
    36b3:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
    36b7:	89 c1                	mov    %eax,%ecx
    36b9:	75 f5                	jne    36b0 <strlen+0x10>
    ;
  return n;
}
    36bb:	89 c8                	mov    %ecx,%eax
    36bd:	5d                   	pop    %ebp
    36be:	c3                   	ret
    36bf:	90                   	nop
  for(n = 0; s[n]; n++)
    36c0:	31 c9                	xor    %ecx,%ecx
}
    36c2:	5d                   	pop    %ebp
    36c3:	89 c8                	mov    %ecx,%eax
    36c5:	c3                   	ret
    36c6:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    36cd:	00 
    36ce:	66 90                	xchg   %ax,%ax

000036d0 <memset>:

void*
memset(void *dst, int c, uint n)
{
    36d0:	55                   	push   %ebp
    36d1:	89 e5                	mov    %esp,%ebp
    36d3:	57                   	push   %edi
    36d4:	8b 55 08             	mov    0x8(%ebp),%edx
}

static inline void
stosb(void *addr, int data, int cnt)
{
  asm volatile("cld; rep stosb" :
    36d7:	8b 4d 10             	mov    0x10(%ebp),%ecx
    36da:	8b 45 0c             	mov    0xc(%ebp),%eax
    36dd:	89 d7                	mov    %edx,%edi
    36df:	fc                   	cld
    36e0:	f3 aa                	rep stos %al,%es:(%edi)
  stosb(dst, c, n);
  return dst;
}
    36e2:	8b 7d fc             	mov    -0x4(%ebp),%edi
    36e5:	89 d0                	mov    %edx,%eax
    36e7:	c9                   	leave
    36e8:	c3                   	ret
    36e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

000036f0 <strchr>:

char*
strchr(const char *s, char c)
{
    36f0:	55                   	push   %ebp
    36f1:	89 e5                	mov    %esp,%ebp
    36f3:	8b 45 08             	mov    0x8(%ebp),%eax
    36f6:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  for(; *s; s++)
    36fa:	0f b6 10             	movzbl (%eax),%edx
    36fd:	84 d2                	test   %dl,%dl
    36ff:	75 12                	jne    3713 <strchr+0x23>
    3701:	eb 1d                	jmp    3720 <strchr+0x30>
    3703:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    3708:	0f b6 50 01          	movzbl 0x1(%eax),%edx
    370c:	83 c0 01             	add    $0x1,%eax
    370f:	84 d2                	test   %dl,%dl
    3711:	74 0d                	je     3720 <strchr+0x30>
    if(*s == c)
    3713:	38 d1                	cmp    %dl,%cl
    3715:	75 f1                	jne    3708 <strchr+0x18>
      return (char*)s;
  return 0;
}
    3717:	5d                   	pop    %ebp
    3718:	c3                   	ret
    3719:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  return 0;
    3720:	31 c0                	xor    %eax,%eax
}
    3722:	5d                   	pop    %ebp
    3723:	c3                   	ret
    3724:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    372b:	00 
    372c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00003730 <gets>:

char*
gets(char *buf, int max)
{
    3730:	55                   	push   %ebp
    3731:	89 e5                	mov    %esp,%ebp
    3733:	57                   	push   %edi
    3734:	56                   	push   %esi
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
    cc = read(0, &c, 1);
    3735:	8d 75 e7             	lea    -0x19(%ebp),%esi
{
    3738:	53                   	push   %ebx
  for(i=0; i+1 < max; ){
    3739:	31 db                	xor    %ebx,%ebx
{
    373b:	83 ec 1c             	sub    $0x1c,%esp
  for(i=0; i+1 < max; ){
    373e:	eb 27                	jmp    3767 <gets+0x37>
    cc = read(0, &c, 1);
    3740:	83 ec 04             	sub    $0x4,%esp
    3743:	6a 01                	push   $0x1
    3745:	56                   	push   %esi
    3746:	6a 00                	push   $0x0
    3748:	e8 1e 01 00 00       	call   386b <read>
    if(cc < 1)
    374d:	83 c4 10             	add    $0x10,%esp
    3750:	85 c0                	test   %eax,%eax
    3752:	7e 1d                	jle    3771 <gets+0x41>
      break;
    buf[i++] = c;
    3754:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
    3758:	8b 55 08             	mov    0x8(%ebp),%edx
    375b:	88 44 1a ff          	mov    %al,-0x1(%edx,%ebx,1)
    if(c == '\n' || c == '\r')
    375f:	3c 0a                	cmp    $0xa,%al
    3761:	74 10                	je     3773 <gets+0x43>
    3763:	3c 0d                	cmp    $0xd,%al
    3765:	74 0c                	je     3773 <gets+0x43>
  for(i=0; i+1 < max; ){
    3767:	89 df                	mov    %ebx,%edi
    3769:	83 c3 01             	add    $0x1,%ebx
    376c:	3b 5d 0c             	cmp    0xc(%ebp),%ebx
    376f:	7c cf                	jl     3740 <gets+0x10>
    3771:	89 fb                	mov    %edi,%ebx
      break;
  }
  buf[i] = '\0';
    3773:	8b 45 08             	mov    0x8(%ebp),%eax
    3776:	c6 04 18 00          	movb   $0x0,(%eax,%ebx,1)
  return buf;
}
    377a:	8d 65 f4             	lea    -0xc(%ebp),%esp
    377d:	5b                   	pop    %ebx
    377e:	5e                   	pop    %esi
    377f:	5f                   	pop    %edi
    3780:	5d                   	pop    %ebp
    3781:	c3                   	ret
    3782:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    3789:	00 
    378a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

00003790 <stat>:

int
stat(char *n, struct stat *st)
{
    3790:	55                   	push   %ebp
    3791:	89 e5                	mov    %esp,%ebp
    3793:	56                   	push   %esi
    3794:	53                   	push   %ebx
  int fd;
  int r;

  fd = open(n, O_RDONLY);
    3795:	83 ec 08             	sub    $0x8,%esp
    3798:	6a 00                	push   $0x0
    379a:	ff 75 08             	push   0x8(%ebp)
    379d:	e8 f1 00 00 00       	call   3893 <open>
  if(fd < 0)
    37a2:	83 c4 10             	add    $0x10,%esp
    37a5:	85 c0                	test   %eax,%eax
    37a7:	78 27                	js     37d0 <stat+0x40>
    return -1;
  r = fstat(fd, st);
    37a9:	83 ec 08             	sub    $0x8,%esp
    37ac:	ff 75 0c             	push   0xc(%ebp)
    37af:	89 c3                	mov    %eax,%ebx
    37b1:	50                   	push   %eax
    37b2:	e8 f4 00 00 00       	call   38ab <fstat>
  close(fd);
    37b7:	89 1c 24             	mov    %ebx,(%esp)
  r = fstat(fd, st);
    37ba:	89 c6                	mov    %eax,%esi
  close(fd);
    37bc:	e8 ba 00 00 00       	call   387b <close>
  return r;
    37c1:	83 c4 10             	add    $0x10,%esp
}
    37c4:	8d 65 f8             	lea    -0x8(%ebp),%esp
    37c7:	89 f0                	mov    %esi,%eax
    37c9:	5b                   	pop    %ebx
    37ca:	5e                   	pop    %esi
    37cb:	5d                   	pop    %ebp
    37cc:	c3                   	ret
    37cd:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
    37d0:	be ff ff ff ff       	mov    $0xffffffff,%esi
    37d5:	eb ed                	jmp    37c4 <stat+0x34>
    37d7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    37de:	00 
    37df:	90                   	nop

000037e0 <atoi>:

int
atoi(const char *s)
{
    37e0:	55                   	push   %ebp
    37e1:	89 e5                	mov    %esp,%ebp
    37e3:	53                   	push   %ebx
    37e4:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
    37e7:	0f be 02             	movsbl (%edx),%eax
    37ea:	8d 48 d0             	lea    -0x30(%eax),%ecx
    37ed:	80 f9 09             	cmp    $0x9,%cl
  n = 0;
    37f0:	b9 00 00 00 00       	mov    $0x0,%ecx
  while('0' <= *s && *s <= '9')
    37f5:	77 1e                	ja     3815 <atoi+0x35>
    37f7:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    37fe:	00 
    37ff:	90                   	nop
    n = n*10 + *s++ - '0';
    3800:	83 c2 01             	add    $0x1,%edx
    3803:	8d 0c 89             	lea    (%ecx,%ecx,4),%ecx
    3806:	8d 4c 48 d0          	lea    -0x30(%eax,%ecx,2),%ecx
  while('0' <= *s && *s <= '9')
    380a:	0f be 02             	movsbl (%edx),%eax
    380d:	8d 58 d0             	lea    -0x30(%eax),%ebx
    3810:	80 fb 09             	cmp    $0x9,%bl
    3813:	76 eb                	jbe    3800 <atoi+0x20>
  return n;
}
    3815:	8b 5d fc             	mov    -0x4(%ebp),%ebx
    3818:	89 c8                	mov    %ecx,%eax
    381a:	c9                   	leave
    381b:	c3                   	ret
    381c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00003820 <memmove>:

void*
memmove(void *vdst, void *vsrc, int n)
{
    3820:	55                   	push   %ebp
    3821:	89 e5                	mov    %esp,%ebp
    3823:	57                   	push   %edi
    3824:	8b 45 10             	mov    0x10(%ebp),%eax
    3827:	8b 55 08             	mov    0x8(%ebp),%edx
    382a:	56                   	push   %esi
    382b:	8b 75 0c             	mov    0xc(%ebp),%esi
  char *dst, *src;

  dst = vdst;
  src = vsrc;
  while(n-- > 0)
    382e:	85 c0                	test   %eax,%eax
    3830:	7e 13                	jle    3845 <memmove+0x25>
    3832:	01 d0                	add    %edx,%eax
  dst = vdst;
    3834:	89 d7                	mov    %edx,%edi
    3836:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    383d:	00 
    383e:	66 90                	xchg   %ax,%ax
    *dst++ = *src++;
    3840:	a4                   	movsb  %ds:(%esi),%es:(%edi)
  while(n-- > 0)
    3841:	39 f8                	cmp    %edi,%eax
    3843:	75 fb                	jne    3840 <memmove+0x20>
  return vdst;
}
    3845:	5e                   	pop    %esi
    3846:	89 d0                	mov    %edx,%eax
    3848:	5f                   	pop    %edi
    3849:	5d                   	pop    %ebp
    384a:	c3                   	ret

0000384b <fork>:
  name: \
    movl $SYS_ ## name, %eax; \
    int $T_SYSCALL; \
    ret

SYSCALL(fork)
    384b:	b8 01 00 00 00       	mov    $0x1,%eax
    3850:	cd 40                	int    $0x40
    3852:	c3                   	ret

00003853 <exit>:
SYSCALL(exit)
    3853:	b8 02 00 00 00       	mov    $0x2,%eax
    3858:	cd 40                	int    $0x40
    385a:	c3                   	ret

0000385b <wait>:
SYSCALL(wait)
    385b:	b8 03 00 00 00       	mov    $0x3,%eax
    3860:	cd 40                	int    $0x40
    3862:	c3                   	ret

00003863 <pipe>:
SYSCALL(pipe)
    3863:	b8 04 00 00 00       	mov    $0x4,%eax
    3868:	cd 40                	int    $0x40
    386a:	c3                   	ret

0000386b <read>:
SYSCALL(read)
    386b:	b8 05 00 00 00       	mov    $0x5,%eax
    3870:	cd 40                	int    $0x40
    3872:	c3                   	ret

00003873 <write>:
SYSCALL(write)
    3873:	b8 10 00 00 00       	mov    $0x10,%eax
    3878:	cd 40                	int    $0x40
    387a:	c3                   	ret

0000387b <close>:
SYSCALL(close)
    387b:	b8 15 00 00 00       	mov    $0x15,%eax
    3880:	cd 40                	int    $0x40
    3882:	c3                   	ret

00003883 <kill>:
SYSCALL(kill)
    3883:	b8 06 00 00 00       	mov    $0x6,%eax
    3888:	cd 40                	int    $0x40
    388a:	c3                   	ret

0000388b <exec>:
SYSCALL(exec)
    388b:	b8 07 00 00 00       	mov    $0x7,%eax
    3890:	cd 40                	int    $0x40
    3892:	c3                   	ret

00003893 <open>:
SYSCALL(open)
    3893:	b8 0f 00 00 00       	mov    $0xf,%eax
    3898:	cd 40                	int    $0x40
    389a:	c3                   	ret

0000389b <mknod>:
SYSCALL(mknod)
    389b:	b8 11 00 00 00       	mov    $0x11,%eax
    38a0:	cd 40                	int    $0x40
    38a2:	c3                   	ret

000038a3 <unlink>:
SYSCALL(unlink)
    38a3:	b8 12 00 00 00       	mov    $0x12,%eax
    38a8:	cd 40                	int    $0x40
    38aa:	c3                   	ret

000038ab <fstat>:
SYSCALL(fstat)
    38ab:	b8 08 00 00 00       	mov    $0x8,%eax
    38b0:	cd 40                	int    $0x40
    38b2:	c3                   	ret

000038b3 <link>:
SYSCALL(link)
    38b3:	b8 13 00 00 00       	mov    $0x13,%eax
    38b8:	cd 40                	int    $0x40
    38ba:	c3                   	ret

000038bb <mkdir>:
SYSCALL(mkdir)
    38bb:	b8 14 00 00 00       	mov    $0x14,%eax
    38c0:	cd 40                	int    $0x40
    38c2:	c3                   	ret

000038c3 <chdir>:
SYSCALL(chdir)
    38c3:	b8 09 00 00 00       	mov    $0x9,%eax
    38c8:	cd 40                	int    $0x40
    38ca:	c3                   	ret

000038cb <dup>:
SYSCALL(dup)
    38cb:	b8 0a 00 00 00       	mov    $0xa,%eax
    38d0:	cd 40                	int    $0x40
    38d2:	c3                   	ret

000038d3 <getpid>:
SYSCALL(getpid)
    38d3:	b8 0b 00 00 00       	mov    $0xb,%eax
    38d8:	cd 40                	int    $0x40
    38da:	c3                   	ret

000038db <sbrk>:
SYSCALL(sbrk)
    38db:	b8 0c 00 00 00       	mov    $0xc,%eax
    38e0:	cd 40                	int    $0x40
    38e2:	c3                   	ret

000038e3 <sleep>:
SYSCALL(sleep)
    38e3:	b8 0d 00 00 00       	mov    $0xd,%eax
    38e8:	cd 40                	int    $0x40
    38ea:	c3                   	ret

000038eb <uptime>:
SYSCALL(uptime)
    38eb:	b8 0e 00 00 00       	mov    $0xe,%eax
    38f0:	cd 40                	int    $0x40
    38f2:	c3                   	ret

000038f3 <getprocs>:
SYSCALL(getprocs)
    38f3:	b8 16 00 00 00       	mov    $0x16,%eax
    38f8:	cd 40                	int    $0x40
    38fa:	c3                   	ret
    38fb:	66 90                	xchg   %ax,%ax
    38fd:	66 90                	xchg   %ax,%ax
    38ff:	90                   	nop

00003900 <printint>:
  write(fd, &c, 1);
}

static void
printint(int fd, int xx, int base, int sgn)
{
    3900:	55                   	push   %ebp
    3901:	89 e5                	mov    %esp,%ebp
    3903:	57                   	push   %edi
    3904:	56                   	push   %esi
    3905:	53                   	push   %ebx
    3906:	89 cb                	mov    %ecx,%ebx
  uint x;

  neg = 0;
  if(sgn && xx < 0){
    neg = 1;
    x = -xx;
    3908:	89 d1                	mov    %edx,%ecx
{
    390a:	83 ec 3c             	sub    $0x3c,%esp
    390d:	89 45 c0             	mov    %eax,-0x40(%ebp)
  if(sgn && xx < 0){
    3910:	85 d2                	test   %edx,%edx
    3912:	0f 89 80 00 00 00    	jns    3998 <printint+0x98>
    3918:	f6 45 08 01          	testb  $0x1,0x8(%ebp)
    391c:	74 7a                	je     3998 <printint+0x98>
    x = -xx;
    391e:	f7 d9                	neg    %ecx
    neg = 1;
    3920:	b8 01 00 00 00       	mov    $0x1,%eax
  } else {
    x = xx;
  }

  i = 0;
    3925:	89 45 c4             	mov    %eax,-0x3c(%ebp)
    3928:	31 f6                	xor    %esi,%esi
    392a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  do{
    buf[i++] = digits[x % base];
    3930:	89 c8                	mov    %ecx,%eax
    3932:	31 d2                	xor    %edx,%edx
    3934:	89 f7                	mov    %esi,%edi
    3936:	f7 f3                	div    %ebx
    3938:	8d 76 01             	lea    0x1(%esi),%esi
    393b:	0f b6 92 80 54 00 00 	movzbl 0x5480(%edx),%edx
    3942:	88 54 35 d7          	mov    %dl,-0x29(%ebp,%esi,1)
  }while((x /= base) != 0);
    3946:	89 ca                	mov    %ecx,%edx
    3948:	89 c1                	mov    %eax,%ecx
    394a:	39 da                	cmp    %ebx,%edx
    394c:	73 e2                	jae    3930 <printint+0x30>
  if(neg)
    394e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
    3951:	85 c0                	test   %eax,%eax
    3953:	74 07                	je     395c <printint+0x5c>
    buf[i++] = '-';
    3955:	c6 44 35 d8 2d       	movb   $0x2d,-0x28(%ebp,%esi,1)

  while(--i >= 0)
    395a:	89 f7                	mov    %esi,%edi
    395c:	8d 5d d8             	lea    -0x28(%ebp),%ebx
    395f:	8b 75 c0             	mov    -0x40(%ebp),%esi
    3962:	01 df                	add    %ebx,%edi
    3964:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    putc(fd, buf[i]);
    3968:	0f b6 07             	movzbl (%edi),%eax
  write(fd, &c, 1);
    396b:	83 ec 04             	sub    $0x4,%esp
    396e:	88 45 d7             	mov    %al,-0x29(%ebp)
    3971:	8d 45 d7             	lea    -0x29(%ebp),%eax
    3974:	6a 01                	push   $0x1
    3976:	50                   	push   %eax
    3977:	56                   	push   %esi
    3978:	e8 f6 fe ff ff       	call   3873 <write>
  while(--i >= 0)
    397d:	89 f8                	mov    %edi,%eax
    397f:	83 c4 10             	add    $0x10,%esp
    3982:	83 ef 01             	sub    $0x1,%edi
    3985:	39 c3                	cmp    %eax,%ebx
    3987:	75 df                	jne    3968 <printint+0x68>
}
    3989:	8d 65 f4             	lea    -0xc(%ebp),%esp
    398c:	5b                   	pop    %ebx
    398d:	5e                   	pop    %esi
    398e:	5f                   	pop    %edi
    398f:	5d                   	pop    %ebp
    3990:	c3                   	ret
    3991:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  neg = 0;
    3998:	31 c0                	xor    %eax,%eax
    399a:	eb 89                	jmp    3925 <printint+0x25>
    399c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

000039a0 <printf>:

// Print to the given fd. Only understands %d, %x, %p, %s.
void
printf(int fd, char *fmt, ...)
{
    39a0:	55                   	push   %ebp
    39a1:	89 e5                	mov    %esp,%ebp
    39a3:	57                   	push   %edi
    39a4:	56                   	push   %esi
    39a5:	53                   	push   %ebx
    39a6:	83 ec 2c             	sub    $0x2c,%esp
  int c, i, state;
  uint *ap;

  state = 0;
  ap = (uint*)(void*)&fmt + 1;
  for(i = 0; fmt[i]; i++){
    39a9:	8b 75 0c             	mov    0xc(%ebp),%esi
{
    39ac:	8b 7d 08             	mov    0x8(%ebp),%edi
  for(i = 0; fmt[i]; i++){
    39af:	0f b6 1e             	movzbl (%esi),%ebx
    39b2:	83 c6 01             	add    $0x1,%esi
    39b5:	84 db                	test   %bl,%bl
    39b7:	74 67                	je     3a20 <printf+0x80>
    39b9:	8d 4d 10             	lea    0x10(%ebp),%ecx
    39bc:	31 d2                	xor    %edx,%edx
    39be:	89 4d d0             	mov    %ecx,-0x30(%ebp)
    39c1:	eb 34                	jmp    39f7 <printf+0x57>
    39c3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
    39c8:	89 55 d4             	mov    %edx,-0x2c(%ebp)
    c = fmt[i] & 0xff;
    if(state == 0){
      if(c == '%'){
        state = '%';
    39cb:	ba 25 00 00 00       	mov    $0x25,%edx
      if(c == '%'){
    39d0:	83 f8 25             	cmp    $0x25,%eax
    39d3:	74 18                	je     39ed <printf+0x4d>
  write(fd, &c, 1);
    39d5:	83 ec 04             	sub    $0x4,%esp
    39d8:	8d 45 e7             	lea    -0x19(%ebp),%eax
    39db:	88 5d e7             	mov    %bl,-0x19(%ebp)
    39de:	6a 01                	push   $0x1
    39e0:	50                   	push   %eax
    39e1:	57                   	push   %edi
    39e2:	e8 8c fe ff ff       	call   3873 <write>
    39e7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
      } else {
        putc(fd, c);
    39ea:	83 c4 10             	add    $0x10,%esp
  for(i = 0; fmt[i]; i++){
    39ed:	0f b6 1e             	movzbl (%esi),%ebx
    39f0:	83 c6 01             	add    $0x1,%esi
    39f3:	84 db                	test   %bl,%bl
    39f5:	74 29                	je     3a20 <printf+0x80>
    c = fmt[i] & 0xff;
    39f7:	0f b6 c3             	movzbl %bl,%eax
    if(state == 0){
    39fa:	85 d2                	test   %edx,%edx
    39fc:	74 ca                	je     39c8 <printf+0x28>
      }
    } else if(state == '%'){
    39fe:	83 fa 25             	cmp    $0x25,%edx
    3a01:	75 ea                	jne    39ed <printf+0x4d>
      if(c == 'd'){
    3a03:	83 f8 25             	cmp    $0x25,%eax
    3a06:	0f 84 04 01 00 00    	je     3b10 <printf+0x170>
    3a0c:	83 e8 63             	sub    $0x63,%eax
    3a0f:	83 f8 15             	cmp    $0x15,%eax
    3a12:	77 1c                	ja     3a30 <printf+0x90>
    3a14:	ff 24 85 28 54 00 00 	jmp    *0x5428(,%eax,4)
    3a1b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        putc(fd, c);
      }
      state = 0;
    }
  }
}
    3a20:	8d 65 f4             	lea    -0xc(%ebp),%esp
    3a23:	5b                   	pop    %ebx
    3a24:	5e                   	pop    %esi
    3a25:	5f                   	pop    %edi
    3a26:	5d                   	pop    %ebp
    3a27:	c3                   	ret
    3a28:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    3a2f:	00 
  write(fd, &c, 1);
    3a30:	83 ec 04             	sub    $0x4,%esp
    3a33:	8d 55 e7             	lea    -0x19(%ebp),%edx
    3a36:	c6 45 e7 25          	movb   $0x25,-0x19(%ebp)
    3a3a:	6a 01                	push   $0x1
    3a3c:	52                   	push   %edx
    3a3d:	89 55 d4             	mov    %edx,-0x2c(%ebp)
    3a40:	57                   	push   %edi
    3a41:	e8 2d fe ff ff       	call   3873 <write>
    3a46:	83 c4 0c             	add    $0xc,%esp
    3a49:	88 5d e7             	mov    %bl,-0x19(%ebp)
    3a4c:	6a 01                	push   $0x1
    3a4e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
    3a51:	52                   	push   %edx
    3a52:	57                   	push   %edi
    3a53:	e8 1b fe ff ff       	call   3873 <write>
        putc(fd, c);
    3a58:	83 c4 10             	add    $0x10,%esp
      state = 0;
    3a5b:	31 d2                	xor    %edx,%edx
    3a5d:	eb 8e                	jmp    39ed <printf+0x4d>
    3a5f:	90                   	nop
        printint(fd, *ap, 16, 0);
    3a60:	8b 5d d0             	mov    -0x30(%ebp),%ebx
    3a63:	83 ec 0c             	sub    $0xc,%esp
    3a66:	b9 10 00 00 00       	mov    $0x10,%ecx
    3a6b:	8b 13                	mov    (%ebx),%edx
    3a6d:	6a 00                	push   $0x0
    3a6f:	89 f8                	mov    %edi,%eax
        ap++;
    3a71:	83 c3 04             	add    $0x4,%ebx
        printint(fd, *ap, 16, 0);
    3a74:	e8 87 fe ff ff       	call   3900 <printint>
        ap++;
    3a79:	89 5d d0             	mov    %ebx,-0x30(%ebp)
    3a7c:	83 c4 10             	add    $0x10,%esp
      state = 0;
    3a7f:	31 d2                	xor    %edx,%edx
    3a81:	e9 67 ff ff ff       	jmp    39ed <printf+0x4d>
        s = (char*)*ap;
    3a86:	8b 45 d0             	mov    -0x30(%ebp),%eax
    3a89:	8b 18                	mov    (%eax),%ebx
        ap++;
    3a8b:	83 c0 04             	add    $0x4,%eax
    3a8e:	89 45 d0             	mov    %eax,-0x30(%ebp)
        if(s == 0)
    3a91:	85 db                	test   %ebx,%ebx
    3a93:	0f 84 87 00 00 00    	je     3b20 <printf+0x180>
        while(*s != 0){
    3a99:	0f b6 03             	movzbl (%ebx),%eax
      state = 0;
    3a9c:	31 d2                	xor    %edx,%edx
        while(*s != 0){
    3a9e:	84 c0                	test   %al,%al
    3aa0:	0f 84 47 ff ff ff    	je     39ed <printf+0x4d>
    3aa6:	8d 55 e7             	lea    -0x19(%ebp),%edx
    3aa9:	89 75 d4             	mov    %esi,-0x2c(%ebp)
    3aac:	89 de                	mov    %ebx,%esi
    3aae:	89 d3                	mov    %edx,%ebx
  write(fd, &c, 1);
    3ab0:	83 ec 04             	sub    $0x4,%esp
    3ab3:	88 45 e7             	mov    %al,-0x19(%ebp)
          s++;
    3ab6:	83 c6 01             	add    $0x1,%esi
  write(fd, &c, 1);
    3ab9:	6a 01                	push   $0x1
    3abb:	53                   	push   %ebx
    3abc:	57                   	push   %edi
    3abd:	e8 b1 fd ff ff       	call   3873 <write>
        while(*s != 0){
    3ac2:	0f b6 06             	movzbl (%esi),%eax
    3ac5:	83 c4 10             	add    $0x10,%esp
    3ac8:	84 c0                	test   %al,%al
    3aca:	75 e4                	jne    3ab0 <printf+0x110>
      state = 0;
    3acc:	8b 75 d4             	mov    -0x2c(%ebp),%esi
    3acf:	31 d2                	xor    %edx,%edx
    3ad1:	e9 17 ff ff ff       	jmp    39ed <printf+0x4d>
        printint(fd, *ap, 10, 1);
    3ad6:	8b 5d d0             	mov    -0x30(%ebp),%ebx
    3ad9:	83 ec 0c             	sub    $0xc,%esp
    3adc:	b9 0a 00 00 00       	mov    $0xa,%ecx
    3ae1:	8b 13                	mov    (%ebx),%edx
    3ae3:	6a 01                	push   $0x1
    3ae5:	eb 88                	jmp    3a6f <printf+0xcf>
        putc(fd, *ap);
    3ae7:	8b 5d d0             	mov    -0x30(%ebp),%ebx
  write(fd, &c, 1);
    3aea:	83 ec 04             	sub    $0x4,%esp
    3aed:	8d 55 e7             	lea    -0x19(%ebp),%edx
        putc(fd, *ap);
    3af0:	8b 03                	mov    (%ebx),%eax
        ap++;
    3af2:	83 c3 04             	add    $0x4,%ebx
        putc(fd, *ap);
    3af5:	88 45 e7             	mov    %al,-0x19(%ebp)
  write(fd, &c, 1);
    3af8:	6a 01                	push   $0x1
    3afa:	52                   	push   %edx
    3afb:	57                   	push   %edi
    3afc:	e8 72 fd ff ff       	call   3873 <write>
        ap++;
    3b01:	89 5d d0             	mov    %ebx,-0x30(%ebp)
    3b04:	83 c4 10             	add    $0x10,%esp
      state = 0;
    3b07:	31 d2                	xor    %edx,%edx
    3b09:	e9 df fe ff ff       	jmp    39ed <printf+0x4d>
    3b0e:	66 90                	xchg   %ax,%ax
  write(fd, &c, 1);
    3b10:	83 ec 04             	sub    $0x4,%esp
    3b13:	88 5d e7             	mov    %bl,-0x19(%ebp)
    3b16:	8d 55 e7             	lea    -0x19(%ebp),%edx
    3b19:	6a 01                	push   $0x1
    3b1b:	e9 31 ff ff ff       	jmp    3a51 <printf+0xb1>
    3b20:	b8 28 00 00 00       	mov    $0x28,%eax
          s = "(null)";
    3b25:	bb a6 4c 00 00       	mov    $0x4ca6,%ebx
    3b2a:	e9 77 ff ff ff       	jmp    3aa6 <printf+0x106>
    3b2f:	90                   	nop

00003b30 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    3b30:	55                   	push   %ebp
  Header *bp, *p;

  bp = (Header*)ap - 1;
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    3b31:	a1 e0 5d 00 00       	mov    0x5de0,%eax
{
    3b36:	89 e5                	mov    %esp,%ebp
    3b38:	57                   	push   %edi
    3b39:	56                   	push   %esi
    3b3a:	53                   	push   %ebx
    3b3b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  bp = (Header*)ap - 1;
    3b3e:	8d 4b f8             	lea    -0x8(%ebx),%ecx
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    3b41:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    3b48:	8b 10                	mov    (%eax),%edx
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    3b4a:	39 c8                	cmp    %ecx,%eax
    3b4c:	73 32                	jae    3b80 <free+0x50>
    3b4e:	39 d1                	cmp    %edx,%ecx
    3b50:	72 04                	jb     3b56 <free+0x26>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    3b52:	39 d0                	cmp    %edx,%eax
    3b54:	72 32                	jb     3b88 <free+0x58>
      break;
  if(bp + bp->s.size == p->s.ptr){
    3b56:	8b 73 fc             	mov    -0x4(%ebx),%esi
    3b59:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
    3b5c:	39 fa                	cmp    %edi,%edx
    3b5e:	74 30                	je     3b90 <free+0x60>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
    3b60:	89 53 f8             	mov    %edx,-0x8(%ebx)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
    3b63:	8b 50 04             	mov    0x4(%eax),%edx
    3b66:	8d 34 d0             	lea    (%eax,%edx,8),%esi
    3b69:	39 f1                	cmp    %esi,%ecx
    3b6b:	74 3a                	je     3ba7 <free+0x77>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
    3b6d:	89 08                	mov    %ecx,(%eax)
  } else
    p->s.ptr = bp;
  freep = p;
}
    3b6f:	5b                   	pop    %ebx
  freep = p;
    3b70:	a3 e0 5d 00 00       	mov    %eax,0x5de0
}
    3b75:	5e                   	pop    %esi
    3b76:	5f                   	pop    %edi
    3b77:	5d                   	pop    %ebp
    3b78:	c3                   	ret
    3b79:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    3b80:	39 d0                	cmp    %edx,%eax
    3b82:	72 04                	jb     3b88 <free+0x58>
    3b84:	39 d1                	cmp    %edx,%ecx
    3b86:	72 ce                	jb     3b56 <free+0x26>
{
    3b88:	89 d0                	mov    %edx,%eax
    3b8a:	eb bc                	jmp    3b48 <free+0x18>
    3b8c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    bp->s.size += p->s.ptr->s.size;
    3b90:	03 72 04             	add    0x4(%edx),%esi
    3b93:	89 73 fc             	mov    %esi,-0x4(%ebx)
    bp->s.ptr = p->s.ptr->s.ptr;
    3b96:	8b 10                	mov    (%eax),%edx
    3b98:	8b 12                	mov    (%edx),%edx
    3b9a:	89 53 f8             	mov    %edx,-0x8(%ebx)
  if(p + p->s.size == bp){
    3b9d:	8b 50 04             	mov    0x4(%eax),%edx
    3ba0:	8d 34 d0             	lea    (%eax,%edx,8),%esi
    3ba3:	39 f1                	cmp    %esi,%ecx
    3ba5:	75 c6                	jne    3b6d <free+0x3d>
    p->s.size += bp->s.size;
    3ba7:	03 53 fc             	add    -0x4(%ebx),%edx
  freep = p;
    3baa:	a3 e0 5d 00 00       	mov    %eax,0x5de0
    p->s.size += bp->s.size;
    3baf:	89 50 04             	mov    %edx,0x4(%eax)
    p->s.ptr = bp->s.ptr;
    3bb2:	8b 4b f8             	mov    -0x8(%ebx),%ecx
    3bb5:	89 08                	mov    %ecx,(%eax)
}
    3bb7:	5b                   	pop    %ebx
    3bb8:	5e                   	pop    %esi
    3bb9:	5f                   	pop    %edi
    3bba:	5d                   	pop    %ebp
    3bbb:	c3                   	ret
    3bbc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

00003bc0 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
    3bc0:	55                   	push   %ebp
    3bc1:	89 e5                	mov    %esp,%ebp
    3bc3:	57                   	push   %edi
    3bc4:	56                   	push   %esi
    3bc5:	53                   	push   %ebx
    3bc6:	83 ec 0c             	sub    $0xc,%esp
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    3bc9:	8b 45 08             	mov    0x8(%ebp),%eax
  if((prevp = freep) == 0){
    3bcc:	8b 15 e0 5d 00 00    	mov    0x5de0,%edx
  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
    3bd2:	8d 78 07             	lea    0x7(%eax),%edi
    3bd5:	c1 ef 03             	shr    $0x3,%edi
    3bd8:	83 c7 01             	add    $0x1,%edi
  if((prevp = freep) == 0){
    3bdb:	85 d2                	test   %edx,%edx
    3bdd:	0f 84 8d 00 00 00    	je     3c70 <malloc+0xb0>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    3be3:	8b 02                	mov    (%edx),%eax
    if(p->s.size >= nunits){
    3be5:	8b 48 04             	mov    0x4(%eax),%ecx
    3be8:	39 f9                	cmp    %edi,%ecx
    3bea:	73 64                	jae    3c50 <malloc+0x90>
  if(nu < 4096)
    3bec:	bb 00 10 00 00       	mov    $0x1000,%ebx
    3bf1:	39 df                	cmp    %ebx,%edi
    3bf3:	0f 43 df             	cmovae %edi,%ebx
  p = sbrk(nu * sizeof(Header));
    3bf6:	8d 34 dd 00 00 00 00 	lea    0x0(,%ebx,8),%esi
    3bfd:	eb 0a                	jmp    3c09 <malloc+0x49>
    3bff:	90                   	nop
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
    3c00:	8b 02                	mov    (%edx),%eax
    if(p->s.size >= nunits){
    3c02:	8b 48 04             	mov    0x4(%eax),%ecx
    3c05:	39 f9                	cmp    %edi,%ecx
    3c07:	73 47                	jae    3c50 <malloc+0x90>
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
    3c09:	89 c2                	mov    %eax,%edx
    3c0b:	3b 05 e0 5d 00 00    	cmp    0x5de0,%eax
    3c11:	75 ed                	jne    3c00 <malloc+0x40>
  p = sbrk(nu * sizeof(Header));
    3c13:	83 ec 0c             	sub    $0xc,%esp
    3c16:	56                   	push   %esi
    3c17:	e8 bf fc ff ff       	call   38db <sbrk>
  if(p == (char*)-1)
    3c1c:	83 c4 10             	add    $0x10,%esp
    3c1f:	83 f8 ff             	cmp    $0xffffffff,%eax
    3c22:	74 1c                	je     3c40 <malloc+0x80>
  hp->s.size = nu;
    3c24:	89 58 04             	mov    %ebx,0x4(%eax)
  free((void*)(hp + 1));
    3c27:	83 ec 0c             	sub    $0xc,%esp
    3c2a:	83 c0 08             	add    $0x8,%eax
    3c2d:	50                   	push   %eax
    3c2e:	e8 fd fe ff ff       	call   3b30 <free>
  return freep;
    3c33:	8b 15 e0 5d 00 00    	mov    0x5de0,%edx
      if((p = morecore(nunits)) == 0)
    3c39:	83 c4 10             	add    $0x10,%esp
    3c3c:	85 d2                	test   %edx,%edx
    3c3e:	75 c0                	jne    3c00 <malloc+0x40>
        return 0;
  }
}
    3c40:	8d 65 f4             	lea    -0xc(%ebp),%esp
        return 0;
    3c43:	31 c0                	xor    %eax,%eax
}
    3c45:	5b                   	pop    %ebx
    3c46:	5e                   	pop    %esi
    3c47:	5f                   	pop    %edi
    3c48:	5d                   	pop    %ebp
    3c49:	c3                   	ret
    3c4a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      if(p->s.size == nunits)
    3c50:	39 cf                	cmp    %ecx,%edi
    3c52:	74 4c                	je     3ca0 <malloc+0xe0>
        p->s.size -= nunits;
    3c54:	29 f9                	sub    %edi,%ecx
    3c56:	89 48 04             	mov    %ecx,0x4(%eax)
        p += p->s.size;
    3c59:	8d 04 c8             	lea    (%eax,%ecx,8),%eax
        p->s.size = nunits;
    3c5c:	89 78 04             	mov    %edi,0x4(%eax)
      freep = prevp;
    3c5f:	89 15 e0 5d 00 00    	mov    %edx,0x5de0
}
    3c65:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return (void*)(p + 1);
    3c68:	83 c0 08             	add    $0x8,%eax
}
    3c6b:	5b                   	pop    %ebx
    3c6c:	5e                   	pop    %esi
    3c6d:	5f                   	pop    %edi
    3c6e:	5d                   	pop    %ebp
    3c6f:	c3                   	ret
    base.s.ptr = freep = prevp = &base;
    3c70:	c7 05 e0 5d 00 00 e4 	movl   $0x5de4,0x5de0
    3c77:	5d 00 00 
    base.s.size = 0;
    3c7a:	b8 e4 5d 00 00       	mov    $0x5de4,%eax
    base.s.ptr = freep = prevp = &base;
    3c7f:	c7 05 e4 5d 00 00 e4 	movl   $0x5de4,0x5de4
    3c86:	5d 00 00 
    base.s.size = 0;
    3c89:	c7 05 e8 5d 00 00 00 	movl   $0x0,0x5de8
    3c90:	00 00 00 
    if(p->s.size >= nunits){
    3c93:	e9 54 ff ff ff       	jmp    3bec <malloc+0x2c>
    3c98:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
    3c9f:	00 
        prevp->s.ptr = p->s.ptr;
    3ca0:	8b 08                	mov    (%eax),%ecx
    3ca2:	89 0a                	mov    %ecx,(%edx)
    3ca4:	eb b9                	jmp    3c5f <malloc+0x9f>
