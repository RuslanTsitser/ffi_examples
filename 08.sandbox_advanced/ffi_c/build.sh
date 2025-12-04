#!/bin/bash
gcc ffi_raylib_app.c -o raylib_app \
  -I/opt/homebrew/include -L/opt/homebrew/lib -lraylib \
  -framework CoreVideo -framework IOKit -framework Cocoa -framework GLUT -framework OpenGL
