#include "raylib.h"
#include <stdio.h>

int main()
{
    const int screenWidth = 800;
    const int screenHeight = 450;
    Vector2 position = {screenWidth / 2.0f, screenHeight / 2.0f};

    InitWindow(screenWidth, screenHeight, "raylib: launched from Dart");
    SetTargetFPS(60);

    while (!WindowShouldClose())
    {
        if (IsKeyDown(KEY_RIGHT))
            position.x += 2.0f;
        if (IsKeyDown(KEY_LEFT))
            position.x -= 2.0f;

        BeginDrawing();
        ClearBackground(RAYWHITE);
        DrawText("Use arrows to move the circle. ESC to close.", 10, 10, 20, DARKGRAY);
        DrawCircleV(position, 30, MAROON);
        EndDrawing();
    }

    CloseWindow();
    printf("[C] Window closed\n");
    return 0;
}
