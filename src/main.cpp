#include "raylib.h"
#include "rlImGui.h"
#include "imgui.h"
#include <entt/entt.hpp>

struct Position {
    float x, y;
};

int main() {
    // 1. Initialize EnTT ECS
    entt::registry registry;
    auto entity = registry.create();
    registry.emplace<Position>(entity, 400.0f, 300.0f);

    // 2. Initialize Raylib
    InitWindow(800, 600, "Bazel 9 + Bzlmod: Raylib + ImGui + EnTT");
    SetTargetFPS(60);

    // 3. Initialize rlImGui
    rlImGuiSetup(true);

    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(DARKGRAY);

        // -- GAME LOGIC (EnTT + Raylib) --
        auto view = registry.view<Position>();
        for (auto [e, pos] : view.each()) {
            DrawCircle(pos.x, pos.y, 50.0f, RED);
        }

        // -- UI RENDERING (rlImGui) --
        rlImGuiBegin();
        ImGui::Begin("Game Inspector");
        ImGui::Text("Active Entities: %d", (int)registry.storage<entt::entity>().size());
        ImGui::End();
        rlImGuiEnd();

        EndDrawing();
    }

    // Cleanup
    rlImGuiShutdown();
    CloseWindow();

    return 0;
}