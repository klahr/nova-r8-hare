use fmt;
use types::c;

export @symbol("Game_Init") fn Game_Init() int;
export @symbol("Game_Run") fn Game_Run() int;
export @symbol("Game_Shutdown") fn Game_Shutdown() int;
export @symbol("Game_FrameDeltaTime") fn Game_FrameDeltaTime() f32;

@symbol("Game_LoadResources") fn _Game_LoadResources(filename: const *c::char) int;
export fn Game_LoadResources(filename: str) int = {
	const f = c::fromstr(filename);
	defer free(f);
	return _Game_LoadResources(f);
};

@symbol("Game_SetActiveScene") fn _Game_SetActiveScene(id: const *c::char) void;
export fn Game_SetActiveScene(id: str) void = {
	const i = c::fromstr(id);
	defer free(i);
	return _Game_SetActiveScene(i);
};

@symbol("Game_IsKeyPressed") fn _Game_IsKeyPressed(key: int) int;
export fn Game_IsKeyPressed(key: Key) bool = {
	return _Game_IsKeyPressed(key) != 0;	
};

@symbol("Game_GetActor") fn _Game_GetActor(id: const *c::char) nullable *Actor;
export fn Game_GetActor(id: str) nullable *Actor = {
	const i = c::fromstr(id);
	defer free(i);
	return _Game_GetActor(i);
};

@symbol("Game_GetAudio") fn _Game_GetAudio(id: const *c::char) nullable *Audio;
export fn Game_GetAudio(id: str) nullable *Audio = {
	const i = c::fromstr(id);
	defer free(i);
	return _Game_GetAudio(i);
};
