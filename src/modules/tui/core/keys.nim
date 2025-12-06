type
  Keyboard* = enum
    kUnknown,
    kChar = 32,
    kEnter = 13,
    kBackspace = 8,
    kTab = 9,
    kEsc = 27,
    kUp = 1000,
    kDown = 1001,
    kLeft = 1002,
    kRight = 1003,
    kF1 = 1100,
    kF2 = 1101,
    kF3 = 1102,
    kF4 = 1103,
    kF5 = 1104,
    kF6 = 1105,
    kF7 = 1106,
    kF8 = 1107,
    kF9 = 1108,
    kF10 = 1109,
    kF11 = 1110,
    kF12 = 1111,
    kCtrl = 1200,
    kAlt = 1201,
    kShift = 1202

proc keyFromChar*(c: char): Keyboard =
  case c
  of '\n': Keyboard.kEnter
  of '\b': Keyboard.kBackspace
  of '\t': Keyboard.kTab
  of '\e': Keyboard.kEsc
  else: Keyboard.kChar
