# System Profile

## Hardware and Operating System Specifications

| Component | Specification |
|---|---|
| CPU Model | Intel(R) Core(TM) 5 210H |
| CPU Cores | 6 Cores, 12 Threads |
| Architecture | x86_64 |
| Total RAM | 7.6 GiB |
| Available RAM | 7.0 GiB |
| Storage | 1 TB WSL-mounted virtual disk |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### 1. Decimal 75 to Binary

Repeated division by 2:

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Reading remainders from bottom to top:

75 (decimal) = 1001011 (binary)

### 2. Binary 110101 to Decimal

Using positional weights:

110101 = 1×2^5 + 1×2^4 + 0×2^3 + 1×2^2 + 0×2^1 + 1×2^0

= 32 + 16 + 0 + 4 + 0 + 1

= 53 (decimal)

### 3. Why Computers Use Binary

Computers use binary because digital electronic circuits can reliably represent two states, ON (1) and OFF (0).

## Linux Commands Used

- lscpu: Displays CPU information.
- free -h: Displays memory usage.
- lsblk: Lists block devices.
- uname -a: Displays kernel and system information.
- cat /etc/os-release: Displays operating system details.
