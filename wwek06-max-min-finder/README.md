# Week 6 - Array Maximum

Finds the largest element (unsigned) of an array and appends it to the
end of the array.

| File | Description |
|------|-------------|
| `array_max_forward.asm` | Lowest to highest address (`INX` / `CPX` / `BNE`) |

## Memory map

| Address | Content |
|---------|---------|
| `$0020` | Array size (5, becomes 6 at the end) |
| `$0021-$0025` | Elements: `$75`, `$6D`, `$E0`, `$10`, `$05` |
| `$0026` | Result, appended after the last element |

**Expected:** `$0026 = $E0`, `$0020 = $06`

## Notes

- A holds the running maximum, starting at `$00`. `CMP` sets the carry
  flag when A >= the element; with carry set `BCS` keeps A, otherwise the
  element replaces it.
- The comparison is unsigned: `$E0` counts as 224, not -32. Treating the
  bytes as signed would make `$75` the maximum and needs the N and V flags.
- No scratch memory is needed because the maximum stays in A.
- On equal values A is kept; the result is the same either way.

## Limitations

- If the size is 0, the loop runs 256 times.
- The program increments the size byte (`$20`). Running it again without
  reloading the data treats the appended result as an element.
