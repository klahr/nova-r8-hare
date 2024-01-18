use nova;

export fn main() void = {
	nova::Game_Init();
	nova::Game_LoadResources("assets/resources.json");
	nova::Game_SetActiveScene("TriangleScn");

	for (nova::Game_Run()) {
		continue;
	};

	nova::Game_Shutdown();
};
