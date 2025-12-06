import terminal
import sequtils

export ForegroundColor, BackgroundColor

type
  ## Base type for all widgets
  Widget* = ref object of RootObj
    x*, y*: int
    constraints*: Constraints
    mounted*: bool = false
    child*: Widget

  Constraints* = object
    minWidth*, maxWidth*: int
    minHeight*, maxHeight*: int

  ## Context passed during the build phase
  Context* = ref object
    width*, height*: int
    offsetX*, offsetY*: int

  ## Element type representing rendered content
  Element* = seq[Cell]

  ## Cell type representing a single character with colors
  Cell* = object
    raw*: string
    fgColor*: ForegroundColor
    bgColor*: BackgroundColor
    x*, y*: int

  Painter* = ref object
    context*: Context

method paint*(p: Painter, w: Widget): Element {.base.} =
  result = @[]

func constraints*(s: string): Constraints =
  Constraints(
   minWidth: s.len,
   maxWidth: s.len,
   minHeight: 1,
   maxHeight: 1
  )

proc createElement*(w: Widget): Element =
  let cell = Cell(raw: " ")
  let c = w.constraints

  let matrix = newSeq[int](c.maxWidth * c.maxHeight)

  let mapping = proc(i: int): Cell =
    var cellCopy = cell
    cellCopy.x = i mod c.maxWidth
    cellCopy.y = i div c.maxWidth
    return cellCopy

  result = matrix.map(mapping)


method build*(w: Widget, context: Context): Widget {.base.} = discard

proc ansiForeground(color: ForegroundColor): string =
  result = "\e["
  result.addInt(int(color))
  result.add('m')

proc ansiBackground(color: BackgroundColor): string =
  result = "\e["
  result.addInt(int(color))
  result.add('m')

proc ansiReset(): string =
  return "\e[0m"

proc styledWrite*(e: Element) =
  var lastFg: ForegroundColor
  var lastBg: BackgroundColor
  var buffer = newStringOfCap(e.len * 8)

  for cell in e:
    if cell.fgColor != lastFg:
      buffer &= ansiForeground(cell.fgColor)
      lastFg = cell.fgColor

    if cell.bgColor != lastBg:
      buffer &= ansiBackground(cell.bgColor)
      lastBg = cell.bgColor

    buffer &= cell.raw

  buffer &= ansiReset()
  stdout.write(buffer)
