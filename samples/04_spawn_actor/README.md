# 04 - Spawn Actor

## Table of Contents
- [Introduction](#introduction)
- [Goal](#goal)
- [Implementation](#implementation)
  - [1. Spawn Actor](#1-spawn-actor)
- [Summary](#summary)

## Introduction
This tutorial guides you through the process of spawning an `Actor` in response to a mouse click.

## Goal
The goal is to spawn a single `Actor` at the position where the player clicks the left mouse button.

## Implementation
### 1. Spawn Actor
When the left button is pressed, a new `Actor` is spawned. As long as the `Actor` is attached to a `Scene`, memory management responsibilities are handled by the `Scene` during shutdown.

The code structure is as follows:
```hare
use nova;

export fn main() void = {
	nova::Game_Init();
	nova::Game_LoadResources("assets/resources.json");
	nova::Game_SetActiveScene("TriangleScn");

	const triangle = nova::Game_GetActor("TriangleAct");
	const gunshot = nova::Game_GetAudio("Gunshot");

	let audio_key_pressed = false;
	let spawn_button_pressed = false;
	for (nova::Game_Run()) {
		if (nova::Game_IsKeyPressed(nova::Key::P)) {
			if (!audio_key_pressed) {
				audio_key_pressed = true;
				nova::Audio_Play(gunshot);
			};
		} else {
			audio_key_pressed = false;
		};
		if (nova::Game_IsKeyPressed(nova::Key::R)) {
			const dt = nova::Game_FrameDeltaTime();
			nova::Actor_Rotate(triangle, dt * 360.0f32);
		};
		if (nova::Game_IsMousePressed(nova::Button::Left)) {
			if (!spawn_button_pressed) {
				spawn_button_pressed = true;
				const actor = nova::New_Actor();
				nova::Actor_Init(actor, "MouseAct");
				nova::Actor_SetSprite(actor, nova::Game_GetMaterial("TriangleMat"), 128.0f32, 128.0f32);
				const mouse_position = nova::Game_GetMousePosition();
				nova::Actor_SetPosition(actor, mouse_position.x, mouse_position.y);
				const active_scene = nova::Game_GetActiveScene();
				nova::Scene_AddActor(active_scene, actor);
			};
		} else {
			spawn_button_pressed = false;
		};
	};

	nova::Game_Shutdown();
};
```

## Summary
This tutorial demonstrates how to utilize mouse input to obtain its position and spawn a new `Actor` based on that information. The `Actor` is then attached to the `Scene` for further management.