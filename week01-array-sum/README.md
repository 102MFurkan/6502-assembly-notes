# Week 1 - Array Sum

Sums a 5-element array stored in zero page and stores the result at `$40`.

| File | Description |
|------|-------------|
| `array_sum_backward.asm` | Highest to lowest address (`DEX` / `BNE`) |
| `array_sum_forward.asm` | Lowest to highest address (`INX` / `CPX` / `BNE`) |

## Memory map

| Address | Content |
|---------|---------|
| `$0020` | Array size (5) |
| `$0021-$0025` | Elements: 10, 15, 20, 25, 30 |
| `$0040` | Result |

**Expected:** `$0040 = $64` (100)

## Notes

- Both versions use zero page indexed addressing (`ADC $20,X`). Since
  `$20` holds the size, `X = 1..size` hits the elements.
- `CLC` runs every iteration, so carries are never propagated.
  In the forward version this is required anyway because `CPX`
  modifies the carry flag.

## Limitations

- The sum is 8-bit: totals above 255 wrap around.
- If the size is 0, the loop runs 256 times.
