Welcome to My Lab_1 File

Registers are very important in CPUs, especially for understanding how assembly works, since the code you write, like Python, Java, C++, etc., needs to get translated into instructions that the CPU can execute

First, these high-level programming languages get interpreted into lower-level instructions (Binary), which is something the CPU can actually understand and is able to execute

Unfortenetly for us binary isint something that we are able to easily (unless your brain is just that good) so instead we use assembly language as a more readable way to understand the instructions the CPU executiong and how it performs its operations

In this lab, we will focus on the 64-bit registers; a register is just a 64-bit storage unit where the data is located in the CPU.

Each Register actually has a purpose which I will list below (this is pretty cool)

X0 - X7 Function Arguments/Results

X8 Result, if a pointer

X9 - X15 Volotile Temporaries

X16 - X17 Linker scratch registers

X18 Platform register

X19 - X27 Temporaries (saved across calls)

X28 STack Pointer

X29 Frame Pointer

X30 Return Adress

X31 Always 0
