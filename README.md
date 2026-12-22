# draw
A simple fast drawing program using SDL3.
This program is built around using keybinds on the left-half of the keyboard so your right hand can just draw.

Dependencies:
- SDL3
- SDL3-devel

Keybinds:
- d: draw mode
- b: box drawing
- s: selection
- v: paste previously selected region at cursor location
- e: eraser
    - g: while in erase mode, make eraser smaller
    - t: while in erase mode, make eraser bigger
- f: line drawing
- c: color selector
- z: undo
- Space: clear screen
- w: draw without updating start position
- 1-6: select layer
- a: toggle isolate layer
