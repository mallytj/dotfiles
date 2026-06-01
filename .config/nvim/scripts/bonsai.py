#!/usr/bin/env python3
"""Run cbonsai -p through a PTY, center with colors in 60-char width."""

import subprocess
import random
import re
import os

SEED = random.randint(0, 999_999)
TERMINAL_WIDTH = 60

env = os.environ.copy()
env["TERM"] = "xterm-256color"  # standard SGR codes under this TERM

proc = subprocess.run(
    ["script", "-q", "/dev/null",
     "cbonsai", "-p", "-L", "32", "-b", "0", "--seed", str(SEED)],
    capture_output=True,
    timeout=10,
    env=env,
)
raw = (proc.stdout or proc.stderr or b"").decode("latin1")

# Strip everything except SGR color codes (\e[...m)
# 1. CSI sequences NOT ending in 'm' (cursor, clear, etc.)
clean = re.sub(r"\x1b\[[0-9;?]*[a-ln-zA-LN-Z]", "", raw)
# 2. Character set selection
clean = re.sub(r"\x1b[()][^@-~]*[@-~]?", "", clean)
# 3. Singles that aren't CSI
clean = re.sub(r"\x1b[^\[\(\)]", "", clean)
# 4. Replace non-standard \e[3-1m with reset (cbonsai quirk)
clean = re.sub(r"\x1b\[3-1m", "\x1b[0m", clean)
# 5. Control chars (but keep \t, \n)
clean = re.sub(r"[\x00-\x08\x0b\x0c\x0e-\x1f]", "", clean)
clean = clean.replace("\r", "")
# 6. Strip orphaned SGR-like text (leftover from cbonsai quirks)
clean = re.sub(r"\[[0-9;]*-?[0-9;]*m", "", clean)
clean = re.sub(r"\[\?[0-9;]*[a-zA-Z]", "", clean)

# Collect lines with visible tree content
TREE_CHARS = re.compile(r"[&|/\\~_a-zA-Z]")
lines = []
for line in clean.split("\n"):
    visible = re.sub(r"\x1b\[[0-9;]*m", "", line).strip()
    if not TREE_CHARS.search(visible):
        continue
    # Strip non-tree prefix
    plain = re.sub(r"\x1b\[[0-9;]*m", "", line)
    TREE_START = set("&|/\\~_")
    for i, ch in enumerate(plain):
        if ch in TREE_START:
            if i > 0:
                prefix = line[:i]
                line = " " * prefix.count(" ") + line[i:]
            break
    lines.append(line.rstrip())

if not lines:
    print(" " * TERMINAL_WIDTH)
    exit(0)

# Measure max visible width (ignoring SGR codes)
strip_sgr = re.compile(r"\x1b\[[0-9;]*m")
max_w = max(len(strip_sgr.sub("", l)) for l in lines)
left_pad = max(0, (TERMINAL_WIDTH - max_w) // 2)

for line in lines:
    print(" " * left_pad + line + "\033[0m")
