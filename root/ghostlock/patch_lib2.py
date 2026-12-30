#!/usr/bin/env python3
"""v2 patch of libbluetooth.so:
1) ACP_START bit in execute_service features (0x15cdc2)
2) NOP unconditional suspend dispatch in BTA_AV_START_EVT handler (0x15b712)
3) bta_av_str_opened local-SRC branch: call bta_av_chk_start too, keep open.sep correct (0xda044..0xda063)
   new 32-byte snippet from clang (/tmp/patch_snippet.o .text)."""
import hashlib, sys

SRC = "libbluetooth.so.orig"
DST = "libbluetooth_patched2.so"
TEXT_VA = 0xCF680
TEXT_OFF = 0xCE680

def foff(va):
    return TEXT_OFF + (va - TEXT_VA)

data = bytearray(open(SRC, "rb").read())
print("orig sha256:", hashlib.sha256(bytes(data)).hexdigest())

def apply(va, exp_hex, new_hex, desc):
    off = foff(va)
    exp = bytes.fromhex(exp_hex)
    new = bytes.fromhex(new_hex)
    cur = bytes(data[off:off + len(exp)])
    ok = cur == exp
    print(("OK  " if ok else "BAD "), hex(va), "fileoff", hex(off), "len", len(exp), desc)
    if not ok:
        print("   cur:", cur.hex(), "exp:", exp.hex())
        sys.exit(1)
    data[off:off + len(new)] = new

# 1) ACP_START
apply(0x15CDC2, "48f25b21", "48f65b21", "MOVW r1,#0x825b -> #0x8a5b")
# 2) NOP suspend dispatch
apply(0x15B712, "00f037f8", "00bf00bf", "BL suspend-dispatch -> NOP NOP")

# 3) str_opened SRC branch
orig_snippet = (
    "0128"            # cmp r0,#1
    "05d0"            # beq 0xda054
    "60b9"            # cbnz r0,0xda064
    "0020"            # movs r0,#0
    "8df81100"        # strb.w r0,[sp,#0x11]
    "0120"            # movs r0,#1
    "05e0"            # b 0xda060
    "2046"            # mov r0,r4
    "08f0ddfe"        # bl 0xe2e14
    "8df81100"        # strb.w r0,[sp,#0x11]
    "0020"            # movs r0,#0
    "8df81300"        # strb.w r0,[sp,#0x13]
)
new_snippet = "01280dd88df81300204608f0e1fe8df811009df8130090f001008df8130000bf"
assert len(bytes.fromhex(orig_snippet)) == 32
assert len(bytes.fromhex(new_snippet)) == 32
apply(0xDA044, orig_snippet, new_snippet, "str_opened tsep branch: SRC also chk_start + sep=1-tsep")

open(DST, "wb").write(bytes(data))
print("patched sha256:", hashlib.sha256(bytes(data)).hexdigest(), "->", DST)
