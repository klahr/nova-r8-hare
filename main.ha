use nova;

export fn main() void = {
	nova::Game_Init();
	nova::Game_LoadResources("assets/resources.json");
	nova::Game_SetActiveScene("TriangleScn");

	const triangle = nova::Game_GetActor("TriangleAct");
	const gunshot = nova::Game_GetAudio("Gunshot");

	let audio_key_pressed = false;
	let spawn_button_pressed = false;
	for (nova::Game_Run() != 0) {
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
