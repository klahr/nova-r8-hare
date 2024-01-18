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
