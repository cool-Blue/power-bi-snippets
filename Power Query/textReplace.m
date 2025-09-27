// Use this in
// Table.ReplaceValue(#"Changed Type", Character.FromNumber ( 160 )," ", textReplace, {"ASM"})
// Replacer.ReplaceValue converts non-breaking spaces to normal spaces
(str as text, old as text, new as text) as text =>
    Text.Replace(str, old, new)
