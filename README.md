Example repo with the extraction of a signed shortcut into some human-readable format.

Two methods available:
- Extract an unsigned shortcut from a signed shortcut file and then process it.
- Acquire an unsigned shortcut from an iCloud shortcut link and then process it.

In either case, the given shortcut simply shows an alert whose title comes from an import question.

Even though both result in slightly different `.bplist` files, after converting it to a human-readable
format (GNUStep ASCII) via `plutil -p ./ShowAlert.bplist`, they result in the same `plist`.
