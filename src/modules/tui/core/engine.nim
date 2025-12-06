import terminal
import ../widget
import keys

type
  Terminal* = ref object
    width*, height*: int

proc initTerminal*(): Terminal =
  let (w, h) = terminalSize()
  return Terminal(width: w, height: h)

method getContext*(t: Terminal): Context {.base.} =
  Context(width: t.width, height: t.height, offsetX: 0, offsetY: 0)

method render*(t: Terminal, w: Widget) {.base.} =
  let context = t.getContext()
  let widget = w.build(context)
  let element = widget.createElement()

  setCursorPos(widget.x, widget.y)
  element.styledWrite()
  setCursorPos(widget.x, widget.y)

  w.mounted = true
  stdout.flushFile()

method quitProgram*(t: Terminal) {.base.} =
  quit(0)

method read*(t: Terminal): Keyboard {.base.} = return keyFromChar(getch())

method drawWidget*(t: Terminal, w: Widget) {.base.} =
  if not w.mounted:
    t.render(w)
    if w.child != nil: drawWidget(t, w.child)
