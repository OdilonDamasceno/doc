import ../widget

type
  BoxWidget* = ref object of Widget

method build*(w: BoxWidget, context: Context): Widget =
  return w
