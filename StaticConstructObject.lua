-- StaticConstructObject_Internal signature for Backrooms: Escape Together (UE 5.7)
-- Generated from BETGameSteam-Win64-Shipping.exe via Ghidra.
-- Pattern = function prologue of StaticConstructObject_Internal (FUN_141e13940).
-- The 4 bytes after "48 8B 05" are the RIP-relative stack-cookie reference, wildcarded.
-- Match lands on the function's first byte, so OnMatchFound returns it unchanged.

function Register()
    return "4C 8B DC 55 53 41 56 49 8D AB 38 FE FF FF 48 81 EC B0 02 00 00 48 8B 05 ?? ?? ?? ?? 48 33 C4 48 89 85 90 01 00 00 8B 41 70 33 DB"
end

function OnMatchFound(MatchAddress)
    return MatchAddress
end
