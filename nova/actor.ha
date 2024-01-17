use types::c;

export type Actor = opaque;

export @symbol("New_Actor") fn New_Actor() nullable *Actor;
export @symbol("Free_Actor") fn Free_Actor(nullable *Actor) void;
export @symbol("Actor_Rotate") fn Actor_Rotate(a: nullable *Actor, angle: f32) void;
export @symbol("Actor_SetSprite") fn Actor_SetSprite(a: nullable *Actor, m: nullable *Material, width: f32, height: f32) void;
export @symbol("Actor_SetPosition") fn Actor_SetPosition(a: nullable *Actor, x: f32, y: f32) void;

@symbol("Actor_Init") fn _Actor_Init(a: nullable *Actor, id: const *c::char) void;
export fn Actor_Init(a: nullable *Actor, id: str) void = {
	const i = c::fromstr(id);
	defer free(i);
	return _Actor_Init(a, i);
};

