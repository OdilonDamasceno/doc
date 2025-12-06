import ../widget
import ../core/engine
import os
import termios
import ../core/keys

type
  AppWidget* = ref object of Widget

method build*(w: AppWidget, context: Context): Widget =
  w.constraints.minWidth = context.width
  w.constraints.maxWidth = context.width
  w.constraints.minHeight = context.height
  w.constraints.maxHeight = context.height
  w.x = 0
  w.y = 0
  return w

proc rawMode() =
  var t: Termios
  let fd = getFileHandle(stdin)
  discard fd.tcGetAttr(addr t)
  t.c_lflag = t.c_lflag and not (ICANON or ECHO)
  discard fd.tcSetAttr(TCSANOW, addr t)

proc run*(app: AppWidget) =
  var term = initTerminal()
  rawMode()
  while true:
    term.drawWidget(app)
    if term.read == Keyboard.kEsc: term.quitProgram()
    sleep(10)
