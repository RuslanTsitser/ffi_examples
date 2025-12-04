#include "raylib.h"

void run_window_loop()
{
    const int screenWidth = 800;
    const int screenHeight = 450;

    InitWindow(screenWidth, screenHeight, "raylib + FFI (Dart)");

    Vector2 position = {screenWidth / 2.0f, screenHeight / 2.0f};

    SetTargetFPS(60);
    while (!WindowShouldClose())
    {
        if (IsKeyDown(KEY_RIGHT))
            position.x += 2.0f;
        if (IsKeyDown(KEY_LEFT))
            position.x -= 2.0f;

        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText("Use arrows to move the circle", 10, 10, 20, DARKGRAY);
        DrawCircleV(position, 30, MAROON);
        EndDrawing();
    }

    CloseWindow();
}
