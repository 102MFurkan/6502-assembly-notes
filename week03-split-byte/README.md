# Week 3 - Split a Byte into Nibbles

Splits the byte at `$30` into its low and high nibble.

| File | Description |
|------|-------------|
| `nibble_split.asm` | `AND` mask for the low nibble, 4x `LSR` for the high nibble |

## Memory map

| Address | Content |
|---------|---------|
| `$0030` | Input byte (`$A5`) |
| `$0031` | Low nibble, expected `$05` |
| `$0032` | High nibble, expected `$0A` |

## Notes

- The original byte is pushed to the stack (`PHA`) before masking,
  because `AND` destroys the high nibble. `PLA` restores it.
- `LSR` shifts in a 0 at bit 7, so no `CLC` is needed.
- The 6502 shifts one bit per instruction, so moving a nibble
  takes four shifts.
