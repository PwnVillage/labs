# Challenge 04: Write, Not Only Read

- Difficulty: medium. Defenses: ASLR on, DEP on, no stack cookie.

- Environment: Windows 11 LTSC, x64.

- Files given: challenge.exe.

A network service listens on TCP port 4444 on the host you deployed the challenge to. Hidden inside the program is a function called `win()`: make the program call it and it will send you the flag over your open connection. Anything that can speak TCP is a valid tool, from Kali with Python and pwntools to plain PowerShell on Windows.

This time there is no `memcpy` to save you, only the format string. The echo loop leaks the address of its own stack buffer in the banner, and the service re enables a `printf` feature that the compiler normally switches off. Read the docs on what `%n` does, then turn your read primitive into a write primitive: overwrite the saved return address of the handler directly with format string output, and make the function return to your chosen destination.
