# Week 4 - Count Non-negative / Negative Bytes

Counts how many array elements are negative (7th bit = 1, read as signed bytes) and how many are not.

| File | Description |
|------|-------------|
| `sign_count_backward.asm` | Highest to lowest address (`DEX` / `BNE`) |
| `sign_count_forward.asm` | Lowest to highest address (`INX` / `CPX` / `BNE`) |

## Memory map

| Address | Content |
|---------|---------|
| `$0020` | Array size (5) |
| `$0021-$0025` | Elements: `$A5`, `$20`, `$E8`, `$3C`, `$91` |
| `$0040` | Count of non-negative elements |
| `$0041` | Count of negative elements |

**Expected:** `$0040 = $02`, `$0041 = $03`

## Notes

- `LDA` copies bit 7 of the loaded byte into the N flag, so `BMI` alone tells the sign. No `CMP` or `AND #$80` is needed.
- Zero is counted as non-negative: `LDA #$00` sets Z, not N.
- `INC` changes N and Z, but `DEX` (backward) or `CPX` (forward) sets them again right before `BNE`, so the loop check is not affected.
- The `JMP` is needed so the non-negative path does not fall through into the negative counter.

## Limitations

- If the size is 0, the loop runs 256 times and the counters can wrap.
- The counters rely on the initial `.byte 0, 0`. Running the program again without reloading the data keeps adding to the old counts.
