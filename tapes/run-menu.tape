# 🕹️ The playground run menu: pick an example, see its options (each one explained in the preview), toggle one, reset
# it with ctrl-x, quit without running anything
Output docs/videos/run-menu.mp4
Source tapes/settings.tape
Set Width 1400
Set Height 820
Source tapes/prelude.tape

Type "playground run"
Sleep 500ms
Enter
Sleep 3s
# 🔗 Connectors
Enter
Sleep 2s
Type@120ms "jdbc postgres sink"
Sleep 2s
Enter
Sleep 4s
# up through the versions: the preview explains the entry under the cursor, the separators are skipped
Up@1200ms 5
Sleep 2s
# toggle an option: ksqlDB turns green, the header counts it, the preview gives its URL
Type@150ms "ksqldb"
Sleep 1500ms
Enter
Sleep 4s
# ctrl-x turns it off again (or removes a value)
Ctrl+X
Sleep 3s
# up to the actions
Up@300ms 22
Sleep 3s
# quit without running anything
Escape
Sleep 2s
