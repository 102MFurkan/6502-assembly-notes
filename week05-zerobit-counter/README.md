# Week 5 - Count Zero Bits in an Array

Counts the 0 bits across all array elements and appends the total to the
end of the array.

| File | Description |
|------|-------------|
| `bit_count_backward.asm` | Outer loop from highest to lowest address (`DEX` / `BNE`) |
| `bit_count_forward.asm` | Outer loop from lowest to highest address (`INX` / `CPX` / `BNE`) |

## Memory map

| Address | Content |
|---------|---------|
| `$0020` | Array size (5, becomes 6 at the end) |
| `$0021-$0025` | Elements: `%10100101`, `%11001000`, `%00100111`, `%01011010`, `%00010011` |
| `$0026` | Result, appended after the last element |
| `$0080` | Running bit counter (scratch) |

**Expected:** `$0026 = $16` (22 zero bits), `$0020 = $06`

## Notes

- Nested loops: X walks the array, Y counts 8 bits per byte.
- `ASL` moves bit 7 into the carry flag; `BCS` skips the counter when the
  bit was 1, so only 0 bits are counted. Use `BCC` to count 1 bits instead
  (the result would be `$12`, 18).
- A holds the byte being shifted, X the array index and Y the bit counter,
  so no register is left for the total. That is why it lives in `$80` and
  is copied to the end of the array at the end.

## Limitations

- The counter is 8-bit: 8 bits x size must stay under 256, so the size can
  be at most 31.
- If the size is 0, the outer loop runs 256 times.
- The program increments the size byte (`$20`). Running it again without
  reloading the data treats the appended result as an element.
