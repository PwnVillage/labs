# Challenge 01: Baby Overflow

- Difficulty: warmup. Defenses: ASLR off, DEP off, no stack cookie.

- Environment: Windows 11 LTSC, x64.

- Files given: none needed.

A network service listens on TCP port 4444 on the host you deployed the challenge to. Hidden inside the program is a function called `win()`: make the program call it and it will send you the flag over your open connection. Anything that can speak TCP is a valid tool, from Kali with Python and pwntools to plain PowerShell on Windows.

Connect to the service and read what it tells you, it is friendlier than it looks. Somewhere inside, the program calls `recv` and then `memcpy`, and it copies far more data into a small stack buffer than that buffer can hold. Smash the saved return address and steer execution into `win()`.
