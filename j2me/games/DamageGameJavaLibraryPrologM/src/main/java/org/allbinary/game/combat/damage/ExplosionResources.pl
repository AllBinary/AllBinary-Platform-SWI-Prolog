% Generated Code Do Not Modify

jclass('JcExplosionResources', 'JObject', [], [f_EXPLOSION_90_RESOURCE = null, f_EXPLOSION_60_RESOURCE = null, f_HALF_EXPLOSION_RESOURCE = null, f_THIRD_EXPLOSION_RESOURCE = null], ['instance' = null], 'org.allbinary.game.combat.damage', class).

jmethod('JcExplosionResources', s, jclinit, [],
    [nop,
        set(sf('JcExplosionResources', 'instance'), new('JcExplosionResources', []))]).

    
jmethod('JcExplosionResources', s, jm_getInstance, [],
    [nop,
        ret(sf('JcExplosionResources', 'instance'))]).

    
jmethod('JcExplosionResources', s, jnew, [],
    [ret(alloc('JcExplosionResources', jinit_JcExplosionResources, [], false))]).

jmethod('JcExplosionResources', i, jinit_JcExplosionResources, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_EXPLOSION_90_RESOURCE), "/explosion_sprite_90_by_90.png"),
        set(fld(this, f_EXPLOSION_60_RESOURCE), "/explosion_sprite_60_by_60.png"),
        set(fld(this, f_HALF_EXPLOSION_RESOURCE), "/explosion_sprite_30_by_30.png"),
        set(fld(this, f_THIRD_EXPLOSION_RESOURCE), "/explosion_sprite_15_by_15.png")]).

