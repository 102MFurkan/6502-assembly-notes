# Week 2 - Array Copy

Copies the array elements from `$21-$25` to `$41-$45`.

| File | Description |
|------|-------------|
| `array_copy_backward.asm` | Highest to lowest address (`DEX` / `BNE`) |
| `array_copy_forward.asm` | Lowest to highest address (`INX` / `CPX` / `BNE`) |

## Memory map

| Address | Content |
|---------|---------|
| `$0020` | Array size (5) |
| `$0021-$0025` | Source: 10, 15, 20, 25, 30 |
| `$0040-$0045` | Destination (initially 0) |

**Expected:** `$0041-$0045 = 0A 0F 14 19 1E`. `$0040` stays 0
because the size byte is not copied.

## Notes

- Source and destination use the same index: `LDA $20,X` / `STA $40,X`.
- No `CLC` needed, there is no arithmetic.

## Limitations

- If the size is 0, the loop runs 256 times. Zero page indexed
  addressing wraps within page zero, so the writes overwrite
  zero page, including the source array.
