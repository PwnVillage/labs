# Challenge 5: Cookiemonster

- Difficulty: medium. Defenses: ASLR on, DEP on, stack cookie on.

- Environment: Windows 11 LTSC, x64.

- Files given: challenge.exe.

A network service listens on TCP port 4444 on the host you deployed the challenge to. Hidden inside the program is a function called `win()`: make the program call it and it will send you the flag over your open connection. Anything that can speak TCP is a valid tool, from Kali with Python and pwntools to plain PowerShell on Windows.

The training wheels are off: this build carries the full default mitigation set, including the stack cookie that guards the return address. Between the buffer you overflow and the return address you want sits a random value, and the program checks it before it returns. But the leak has one quirk: stage 1 reads your input into the very buffer that stage 2 overflows. Map the frame, leak the cookie, restore it, and take the win.
