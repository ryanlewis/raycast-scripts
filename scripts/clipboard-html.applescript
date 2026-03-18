-- Sets the clipboard with both HTML and plain text representations.
-- Usage: osascript clipboard-html.applescript /path/to.html /path/to.txt

use framework "AppKit"
use framework "Foundation"
use scripting additions

on run argv
    set htmlPath to item 1 of argv
    set plainPath to item 2 of argv

    set htmlContent to current application's NSString's stringWithContentsOfFile:htmlPath encoding:(current application's NSUTF8StringEncoding) |error|:(missing value)
    set plainContent to current application's NSString's stringWithContentsOfFile:plainPath encoding:(current application's NSUTF8StringEncoding) |error|:(missing value)

    set pb to current application's NSPasteboard's generalPasteboard()
    pb's clearContents()

    pb's setString:htmlContent forType:(current application's NSPasteboardTypeHTML)
    pb's setString:plainContent forType:(current application's NSPasteboardTypeString)
end run
