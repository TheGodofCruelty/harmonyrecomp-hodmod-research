// Shield Rod-only native integration. No character replacement or DSS code.
#include "../generated/default/harmonyrecomp_init.h"
#include "shield_rod.h"
#include "refectio.h"
#include "alucard_familiar.h"
#include <rex/memory/utils.h>
REX_EXTERN(__imp__sub_82451AA8);
REX_EXTERN(__imp__sub_8245D9A0);
REX_EXTERN(__imp__sub_824476B8);
REX_EXTERN(__imp__sub_824827F0);
REX_EXTERN(__imp__sub_8244BF10);
namespace {uint32_t Load(uint8_t* base,uint32_t p){return rex::memory::load_and_swap<uint32_t>(base+p);}}
REX_EXTERN(sub_82451AA8){const auto owner=ctx.r3.u32;__imp__sub_82451AA8(ctx,base);ctx.f1.f64+=harmony::shield_rod::DefenseBonus(base,owner);}
REX_EXTERN(sub_8245D9A0){const auto character=ctx.r3.u32,out=ctx.r4.u32;__imp__sub_8245D9A0(ctx,base);harmony::shield_rod::Summary(ctx,base,character,out);}
REX_EXTERN(sub_824476B8){const auto owner=ctx.r3.u32;__imp__sub_824476B8(ctx,base);if(owner){harmony::shield_rod::Draw(ctx,base,Load(base,owner+0x2C));harmony::alucard_familiar::Draw(ctx,base,Load(base,owner+0x2C));harmony::refectio::Draw(ctx,base,owner);}}
REX_EXTERN(sub_824827F0){const auto hit=ctx.r3.u32;if(hit && Load(base,hit)==hit+512 && Load(base,hit+0x190)==harmony::shield_rod::kHitTag){harmony::shield_rod::ResolveHit(ctx,base,hit);return;}if(hit && Load(base,hit)==hit+512 && Load(base,hit+0x190)==harmony::alucard_familiar::kHitTag){harmony::alucard_familiar::ResolveHit(ctx,base,hit);return;}__imp__sub_824827F0(ctx,base);}
REX_EXTERN(sub_8244BF10){if(harmony::shield_rod::Incoming(ctx,base,ctx.r3.u32)){ctx.r3.s64=-1;return;}__imp__sub_8244BF10(ctx,base);}
