# Challenge 2: Leak It

- Difficulty: easy. Defenses: ASLR on, DEP on, no stack cookie.

- Environment: Windows 11 LTSC, x64.

- Files given: none required, challenge.exe is optional.

A network service listens on TCP port 4444 on the host you deployed the challenge to. Hidden inside the program is a function called `win()`: make the program call it and it will send you the flag over your open connection. Anything that can speak TCP is a valid tool, from Kali with Python and pwntools to plain PowerShell on Windows.

The friendly banner is gone and ASLR is on, so nothing stays where it was yesterday. But this service has a second flaw: it echoes your input through `snprintf` with your input as the format string. Dump what sits on its stack, find the live address of `win()`, then use the overflow from challenge 1 to land there.
