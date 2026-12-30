#!/usr/bin/env python3
"""Create patched copy of libbluetooth.so.orig:
1. ACP_START bit: MOVW r1,#0x825b @VA 0x15cdc2 -> #0x8a5b (byte F2->F6 at fileoff+1)
2. NOP suspend dispatch: BL @VA 0x15b712 (00f037f8) -> two NOPs (00bf 00bf)
Asserts original bytes before writing patched copy.
"""
import hashlib, shutil, struct, sys

SRC = "libbluetooth.so.orig"
DST = "libbluetooth_patched.so"

# VA -> fileoff via .text (vaddr 0xcf680 == fileoff 0xce680, delta 0x1000)
TEXT_VA = 0xCF680
TEXT_OFF = 0xCE680

def foff(va):
    return TEXT_OFF + (va - TEXT_VA)

patches = [
    # (va, expected_bytes, patched_bytes, description)
    (0x15CDC2, bytes.fromhex("48f25b21"), bytes.fromhex("48f65b21"), "MOVW r1,#0x825b -> #0x8a5b (ACP_START 0x0800)"),
    (0x15B712, bytes.fromhex("00f037f8"), bytes.fromhex("00bf00bf"), "BL suspend dispatch -> NOP NOP"),
]

data = bytearray(open(SRC, "rb").read())
print("orig sha256:", hashlib.sha256(bytes(data)).hexdigest())
for va, exp, new, desc in patches:
    off = foff(va)
    cur = bytes(data[off:off + len(exp)])
    status = "OK " if cur == exp else "MISMATCH"
    print(f"{status} VA {va:#x} fileoff {off:#x} cur={cur.hex()} expected={exp.hex()} :: {desc}")
    if cur != exp:
        sys.exit(1)
    data[off:off + len(new)] = new

open(DST, "wb").write(bytes(data))
print("patched sha256:", hashlib.sha256(bytes(data)).hexdigest(), "->", DST)
for va, exp, new, desc in patches:
    off = foff(va)
    print(f"verify VA {va:#x}: {bytes(data[off:off+len(new)]).hex()} :: {desc}")
