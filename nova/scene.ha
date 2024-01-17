// SPDX-License-Identifier: GPL-3.0-only

export type Scene = opaque;

export @symbol("Scene_AddActor") fn Scene_AddActor(s: nullable *Scene, a: nullable *Actor) void;

