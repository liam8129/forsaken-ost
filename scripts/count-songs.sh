#!/bin/sh
grep '^\* \[' "$(dirname "$0")/../Forsaken OST (Roblox).md" | grep -cv 'Next Themes:'
