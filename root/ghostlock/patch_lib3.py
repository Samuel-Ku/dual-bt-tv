#!/usr/bin/env python3
"""v3 patch of libbluetooth.so = v2 +
4) chk_2nd_start: start OTHER not-started audio SCB when called on the just-started active SCB:
   - 0xdcf84: beq -> bne            (process SCBs with co_started==0 instead of !=0)
   - 0xdcf88: bne #0xdcff8 -> bne #0xdcf5c (if a new stream already started, skip to next loop)
   - 0xdcfe8: mov r0,r4 -> mov r0,fp (bta_av_ssm_execute on the found SCB, not self)
   - 0xdcff4: ldrb.w r1,[fp,#0x298] -> b #0xdcf5c + nop (skip old flush/co_started update block)
5) state table row STR_START_OK_EVT (state OPEN, row 20): action2 SIGNORE(50) -> CHK_2ND_START(40)
   so chk_2nd_start is dispatched right after bta_av_start_ok. File offset 0x9bc0e: 0x32 -> 0x28.
"""
import hashlib, sys

SRC = "libbluetooth.so.orig"
DST = "libbluetooth_patched3.so"
TEXT_VA = 0xCF680
TEXT_OFF = 0xCE680

def foff(va):
    return TEXT_OFF + (va - TEXT_VA)

data = bytearray(open(SRC, "rb").read())
print("orig sha256:", hashlib.sha256(bytes(data)).hexdigest())

def apply(va_or_off, exp_hex, new_hex, desc, is_fileoff=False):
    off = va_or_off if is_fileoff else foff(va_or_off)
    exp = bytes.fromhex(exp_hex)
    new = bytes.fromhex(new_hex)
    cur = bytes(data[off:off + len(exp)])
    ok = cur == exp
    print(("OK  " if ok else "BAD "), (("fileoff" if is_fileoff else "va"), hex(off)), "len", len(exp), desc)
    if not ok:
        print("   cur:", cur.hex(), "exp:", exp.hex())
        sys.exit(1)
    data[off:off + len(new)] = new

# --- v2 patches ---
apply(0x15CDC2, "48f25b21", "48f65b21", "ACP_START MOVW #0x825b -> #0x8a5b")
apply(0x15B712, "00f037f8", "00bf00bf", "NOP suspend dispatch")
orig_snippet = ("0128" "05d0" "60b9" "0020" "8df81100" "0120" "05e0" "2046"
                "08f0ddfe" "8df81100" "0020" "8df81300")
new_snippet = "01280dd88df81300204608f0e1fe8df811009df8130090f001008df8130000bf"
apply(0xDA044, orig_snippet, new_snippet, "str_opened: SRC also chk_start + sep=1-tsep")

# --- v3 patches in chk_2nd_start ---
apply(0xDCF84, "ebd0", "ebd1", "beq -> bne (co_started==0)")
apply(0xDCF88, "36d1", "e8d1", "bne target 0xdcff8 -> 0xdcf5c")
apply(0xDCFE8, "2046", "5846", "mov r0,r4 -> mov r0,fp")
apply(0xDCFF4, "9bf89812", "b2e700bf", "b #0xdcf5c + nop (skip co_started update block)")
# --- v3 state table byte (rodata, fileoff) ---
apply(0x9BC0E, "32", "28", "state OPEN row STR_START_OK_EVT action2 SIGNORE(50)->CHK_2ND_START(40)", is_fileoff=True)

open(DST, "wb").write(bytes(data))
print("patched sha256:", hashlib.sha256(bytes(data)).hexdigest(), "->", DST)
