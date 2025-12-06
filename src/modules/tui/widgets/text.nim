import ../widget

type
  TextWidget* = ref object of Widget
    text*: string

method build*(w: TextWidget, context: Context): Widget =
  return w

