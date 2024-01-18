# 03 - Audio

## Table of Contents
- [Introduction](#introduction)
- [Goal](#goal)
- [Implementation](#implementation)
  - [1. Define the Audio](#1-define-the-audio)
  - [2. Play the Audio](#2-play-the-audio)
- [Summary](#summary)

## Introduction
This tutorial guides you through the process of defining and playing audio within the context of the provided code.

## Goal
The primary goal is to define audio in the `resources.json` file and subsequently play the sound upon pressing the `p` key.

## Implementation
### 1. Define the Audio
```json
{
  "audios": [
    {
      "id": "Gunshot",
      "filename": "assets/gunshot.ogg"
    }
  ],
  ...
}
```

### 2. Play the Audio
Similar to the actor, we obtain a pointer to the audio by calling `nova::Game_GetAudio("Gunshot")`. Subsequently, we use `nova::Audio_Play(gunshot)` to play the sound. The sound is triggered every time the `p` key is pressed.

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
	};

	nova::Game_Shutdown();
};
```

## Summary
This tutorial covered the process of defining an audio file in `resources.json` and subsequently playing it upon pressing the `p` key.