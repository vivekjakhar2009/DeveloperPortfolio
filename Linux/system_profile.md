# System Profile

Collected on my own workstation using `lscpu`, `free -h`, `lsblk` and `uname -a`.

## Hardware and OS

| Component | Specification |
|-----------|---------------|
| CPU Model | FILL_IN (from `lscpu`, "Model name") |
| CPU Cores | FILL_IN (from `lscpu`, "CPU(s)") |
| Total RAM | FILL_IN (from `free -h`) |
| Available RAM | FILL_IN (from `free -h`, "available" column) |
| Primary Storage | FILL_IN size and type (from `lsblk`; ROTA 0 = SSD, 1 = HDD) |
| Operating System | FILL_IN (from `cat /etc/os-release`) |
| Kernel Version | FILL_IN (from `uname -a`) |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|------|----------|----------|-----------|
| 1 | 75 / 2 | 37 | 1 |
| 2 | 37 / 2 | 18 | 1 |
| 3 | 18 / 2 | 9 | 0 |
| 4 | 9 / 2 | 4 | 1 |
| 5 | 4 / 2 | 2 | 0 |
| 6 | 2 / 2 | 1 | 0 |
| 7 | 1 / 2 | 0 | 1 |

Reading the remainders from bottom to top gives **1001011**.

Check: 64 + 8 + 2 + 1 = 75.

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|-----|---|---|---|---|---|---|
| Weight | 2^5 = 32 | 2^4 = 16 | 2^3 = 8 | 2^2 = 4 | 2^1 = 2 | 2^0 = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why binary?

Computers use binary because their circuits only have two reliable states, on and off, which map directly to 1 and 0.
