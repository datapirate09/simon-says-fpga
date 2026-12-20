# Simon Says – FPGA Memory Game

A hardware implementation of the classic **Simon Says** memory game using SystemVerilog. The project focuses on RTL design, FSM-based control, memory management, input conditioning, and modular hardware integration.

The design is developed and verified through simulation using Questa. FPGA implementation on the **Sipeed Tang Nano 9K** is planned as the next step.

## Game Overview

The game generates a pseudo-random sequence of four colours. The player must reproduce the sequence in the correct order.

- Each colour is represented by a 2-bit code.
- A new colour is appended after every successful round.
- The player must reproduce the entire sequence from the beginning in each round.
- An incorrect input ends the game.
- The sequence is stored and retained across rounds.

### Colour Encoding

| Colour | Code |
|---|---|
| Red | `2'b00` |
| Blue | `2'b01` |
| Green | `2'b10` |
| Yellow | `2'b11` |

## Architecture

The design is divided into independent functional modules, coordinated by a central game controller.

### 1. Random Code Generator

An LFSR-based pseudo-random generator produces a 2-bit colour code.

The generator updates its output when requested by the game controller.

### 2. Code Storage

A memory-based sequence store maintains the generated colour sequence.

- Memory capacity: 64 entries.
- Each entry: 2 bits.
- Total storage: 128 bits.
- Independent read and write pointers.
- New colours are appended using the write pointer.
- The read pointer tracks the colour expected from the player.

The sequence read pointer is reset at the beginning of each round, allowing the player to reproduce the complete sequence.
The write pointer is reset when the user enters an incorrect colour.

### 3. Player Input Conditioning

Physical button inputs are asynchronous to the system clock. Each input passes through three stages:

1. **Synchronizer:** Two flip-flops synchronize the external input to the system clock.
2. **Debouncer:** Filters out mechanical button bounce. (For simulation we are configuring 10 cycles stability)
3. **Pulse Detector:** Generates a one-cycle pulse on a valid button press.

The conditioned inputs are used by the game controller and comparator.

### 4. Code Comparator

The comparator checks the player's button input against the currently expected colour from sequence memory.

It generates:
- `is_match`: The player pressed the expected button.
- `is_not_match`: The player pressed an incorrect button.

### 5. Game Controller

A finite state machine coordinates the complete game flow.

The main states are:

| State | Function |
|---|---|
| `IDLE` | Waits for the player to start a game |
| `GENERATE_CODE` | Requests a new pseudo-random colour |
| `LOAD_CODE` | Appends the generated colour to sequence memory |
| `WAIT_SEQ` | Waits for and evaluates player inputs |

The controller also generates status signals for successful and unsuccessful rounds.

## Verification

The RTL has been integrated and tested using **Questa Simulator**.

The testbench exercises the game flow, including:
- Starting a game.
- Generating and storing colour codes.
- Reproducing the sequence across successive rounds.
- Detecting incorrect player input.
- Generating successful and unsuccessful game status signals.

![Simulation Test](simulation-test.png)

The integrated RTL and testbench have been verified in simulation.
