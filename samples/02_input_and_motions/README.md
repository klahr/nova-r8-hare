# 02 - Input and Motions

## Table of Contents
- [Introduction](#introduction)
- [Goal](#goal)
- [Implementation](#implementation)
  - [1. Detect Keypress](#1-detect-keypress)
  - [2. Spin the Triangle](#2-spin-the-triangle)
- [Summary](#summary)

## Introduction
This tutorial introduces a spinning motion to the triangle created in the previous tutorial by incorporating keypress detection.

## Goal
The goal is to make the triangle on the screen perform a complete rotation every second the `r` key is pressed and held on the keyboard.

![A spinning triangle](screenshots/02_input_and_motions.png)

## Implementation
### 1. Detect Keypress
During each update, the code checks if the `r` key is pressed.
```hare
use nova;

export fn main() void = {
	nova::Game_Init();
	nova::Game_LoadResources("assets/resources.json");
	nova::Game_SetActiveScene("TriangleScn");

	for (nova::Game_Run()) {
		if (nova::Game_IsKeyPressed(nova::Key::R)) {
			continue;
		};
	};

	nova::Game_Shutdown();
};
```

### 2. Spin the Triangle
To initiate the rotation, the actor representing the triangle needs to be retrieved using the `nova::Game_GetActor()` function and passing its `id`. In the code block checking if the `r` key is pressed, the rotation call is added. The delta-time between the current update and the last is fetched, and this time is multiplied by `360` to ensure the triangle completes one turn every second.

The code structure is as follows:
```hare
use nova;

export fn main() void = {
	nova::Game_Init();
	nova::Game_LoadResources("assets/resources.json");
	nova::Game_SetActiveScene("TriangleScn");

	const triangle = nova::Game_GetActor("TriangleAct");

	for (nova::Game_Run()) {
		if (nova::Game_IsKeyPressed(nova::Key::R)) {
			const dt = nova::Game_FrameDeltaTime();
			nova::Actor_Rotate(triangle, dt * 360.0f32);
		};
	};

	nova::Game_Shutdown();
};
```

## Summary
This tutorial provided insights into obtaining a reference to an actor defined in the `resources.json` file and applying a rotation to it.