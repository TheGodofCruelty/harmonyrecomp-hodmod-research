#pragma once
#include <cstdint>

struct PPCContext;

// Shield Rod (Alucard, package 19): entry points other native files call.
namespace harmony::shield_rod {
constexpr uint32_t kHitTag = 0x53524B4E;  // collider +0x190: a Shield Rod spell's attack area ("SRKN")

// Flat DEF to add to an owner's physical DEF (Leather Shield spell). Called
// from the shared 82451AA8 override in nathan_dss_damage.cpp.
bool Incoming(PPCContext& ctx, uint8_t* base, uint32_t owner);
float DefenseBonus(uint8_t* base, uint32_t owner);
// Detached spell art, once after the 824476B8 owner draw (including echoes).
void Draw(const PPCContext& original, uint8_t* base, uint32_t body);
// Attack phase of a collider tagged kHitTag (from the 824827F0 override).
void ResolveHit(PPCContext& ctx, uint8_t* base, uint32_t hit);
// Status/equipment summary (from the 8245D9A0 override, after the native).
void Summary(PPCContext& ctx, uint8_t* base, uint32_t character, uint32_t out);
// Other character mods' online events (Nathan, nathan_dss_damage.cpp): the
// 8244CA98 override here calls this for every player spawn event, local or
// replayed, before Shield Rod's own check and the native call.
using SpawnEventHook = void (*)(PPCContext& ctx, uint8_t* base);
void SetSpawnEventHook(SpawnEventHook hook);
using PrepareHitHook = bool (*)(PPCContext&, uint8_t*);
void SetPrepareHitHook(PrepareHitHook hook);
}
