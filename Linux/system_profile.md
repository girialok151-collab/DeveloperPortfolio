# System Profile

| Component | Specification |
|---|---|
| CPU model and number of cores | Intel(R) Xeon(R) CPU @ 2.20) |
| Total RAM | [7.8 GiB] |
| Available RAM | [7.1 GiB] |
| Primary storage | [125 GB PersistentDis] |
| Operating system and kernel | [Linux cs-86977523584-4de-1 6.18.55+ #1 SMP Wed Oct 28 16:16:25 UTC 2026 x86_64 x86_64 x86_64 GNU/Linux] |

## Binary Number Representation
### Convert decimal 75 to binary

Divide by 2 repeatedly and record each remainder:

- 75 ÷ 2 = 37 remainder **1**
- 37 ÷ 2 = 18 remainder **1**
- 18 ÷ 2 = 9 remainder **0**
- 9 ÷ 2 = 4 remainder **1**
- 4 ÷ 2 = 2 remainder **0**
- 2 ÷ 2 = 1 remainder **0**
- 1 ÷ 2 = 0 remainder **1**

Read the remainders from bottom to top: **75 in decimal = 1001011 in binary**.

### Convert binary 110101 to decimal

Each digit has a place value that is a power of 2:

| Binary digit | 1 | 1 | 0 | 1 | 0 | 1 |
|---|---:|---:|---:|---:|---:|---:|
| Place value | 32 | 16 | 8 | 4 | 2 | 1 |

Multiply each digit by its place value and add:

**(1 × 32) + (1 × 16) + (0 × 8) + (1 × 4) + (0 × 2) + (1 × 1) = 53**

So **110101 in binary = 53 in decimal**.

Computers use binary internally because their electronic circuits can reliably represent two states, such as on/off.
