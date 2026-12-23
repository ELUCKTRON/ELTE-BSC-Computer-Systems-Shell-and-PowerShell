# 01 - Introduction: Inside the Computer

> Summary of exercise sheet 01 of Computer Systems (Shell and PowerShell). Not official material.

## What the lab is about
The first lab is hands-on: a team opens a real PC, identifies the parts on the motherboard, and then collects background facts about processors. Nothing is programmed yet; the goal is to connect the words used later in the course (memory, processor, bus, ports) to physical components.

## Exercise 1 - Name the main parts
The task is to list what a desktop system is made of from the outside.

- **Peripherals:** monitor (output), keyboard and mouse (input), plus other I/O devices such as printers or speakers.
- **The computer itself:** the case holding the motherboard, power supply and drives.

> **Tip.** Sort every device by the direction of data: input (to the computer), output (from it), or both (storage, network card).

## Exercise 2 - Explore the motherboard
The team opens the case and locates the components below. Method: start at the biggest, most obvious part and work outwards.

| Part | How to recognise it | Role |
|---|---|---|
| CPU socket | square socket under the heatsink and fan | holds the processor |
| Chipset | one or two chips with small heatsinks | north bridge links CPU, RAM and graphics; south bridge handles slower I/O |
| DIMM slots | long slots with clips at both ends | hold the RAM modules |
| Flash ROM | small chip, often in a socket | non-volatile firmware (BIOS/UEFI) |
| Clock generator | crystal near the chipset | produces the timing signal |
| Expansion slots | PCI / PCIe slots | add graphics, network or sound cards |
| Ports | back panel | USB, serial, network, audio, video |

> **Example.** Removing RAM: power off and unplug, press the two clips at the ends of the slot outwards, lift the module straight up. To reinsert, align the notch with the key in the slot and press until both clips snap in.

> **Warning.** Always unplug the machine and discharge static (touch the metal case) before touching components; never pull the CPU without first removing the heatsink cleanly.

The deliverable is a short presentation with photos of each identified part.

## Exercise 3 - Research the processor
Collect facts about processor manufacturers and models, and about the internal units of a CPU.

> **Definition (CPU units).** The processor is built from a few cooperating blocks:

- **ALU:** does arithmetic and logic operations.
- **AGU:** computes memory addresses.
- **Control unit:** decodes instructions and drives the other units.
- **Registers:** tiny, very fast storage inside the CPU.
- **Bus controller:** manages traffic between CPU and memory/devices.
- **Cache:** fast buffer memory between registers and RAM.

> **Rule (instruction cycle).** The processor repeats: 1. fetch the instruction from memory, 2. decode it, 3. execute it, 4. store the result, 5. move on to the next instruction.

> **Example.** For an instruction like "add register B to register A": fetch reads the instruction word, decode recognises an addition on A and B, the ALU executes it, the sum is written back into A, and the program counter advances.

## Methods
- Classify devices by data direction (input / output / both).
- Identify motherboard parts by shape and position, then by role.
- Safe disassembly: unplug, ground yourself, remove heatsink before CPU, use the slot clips for RAM.
- Describe the CPU by its units and the fetch - decode - execute - store - next cycle.
