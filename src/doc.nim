import modules

when isMainModule:
  run(AppWidget(
    child: BoxWidget(
      child: TextWidget(text: "Hello, TUI World!")
    )))
