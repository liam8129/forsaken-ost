#!/bin/sh
grep '^https://' "$(dirname "$0")/../Forsaken OST (Roblox).txt" | grep -cv 'Next Themes:'
