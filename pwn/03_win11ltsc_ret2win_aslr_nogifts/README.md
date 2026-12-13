# Challenge 03: No Gifts

- Difficulty: medium. Defenses: ASLR on, DEP on, no stack cookie.

- Environment: Windows 11 LTSC, x64.

- Files given: challenge.exe.

A network service listens on TCP port 4444 on the host you deployed the challenge to. Hidden inside the program is a function called `win()`: make the program call it and it will send you the flag over your open connection. Anything that can speak TCP is a valid tool, from Kali with Python and pwntools to plain PowerShell on Windows.

Same echo service, same overflow, but this time nobody left a table of pointers on the stack for you. Your leak dumps raw stack contents and nothing else. Somewhere in that dump is a pointer into the program itself. Recover the image base from it, derive the address of `win()`, and take the win like you did before.
