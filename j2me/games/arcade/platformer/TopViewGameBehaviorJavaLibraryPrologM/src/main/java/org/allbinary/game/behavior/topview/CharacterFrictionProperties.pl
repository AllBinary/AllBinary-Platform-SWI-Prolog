% Generated Code Do Not Modify

jclass('JcCharacterFrictionProperties', 'JcFrictionProperties', [], [f_WATER_FRICTION_NOMINATOR = 0, f_AIR_FRICTION_NOMINATOR = 0, f_COLLISION_FRICTION_NOMINATOR = 0], [], 'org.allbinary.game.behavior.topview', class).

jmethod('JcCharacterFrictionProperties', s, jclinit, [],
    [nop,
        do(scall('JcFrictionProperties', jclinit, []))]).

    
jmethod('JcCharacterFrictionProperties', s, jnew, [l_airFriction, l_waterFriction, l_collisionFriction],
    [ret(alloc('JcCharacterFrictionProperties', jinit_JcCharacterFrictionProperties, [l_airFriction, l_waterFriction, l_collisionFriction], false))]).

jmethod('JcCharacterFrictionProperties', i, jinit_JcCharacterFrictionProperties, [l_airFriction, l_waterFriction, l_collisionFriction],
    [nop,
        do(nv(this, 'JcFrictionProperties', jinit_JcFrictionProperties, [])),
        set(fld(this, f_AIR_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_airFriction)),
        set(fld(this, f_COLLISION_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_collisionFriction)),
        set(fld(this, f_WATER_FRICTION_NOMINATOR), bin(i, sub, scall('JcFrictionData', jm_getFrictionDenominator, []), l_waterFriction))]).

    
jmethod('JcCharacterFrictionProperties', i, jm_getWATER_FRICTION_NOMINATOR, [],
    [nop,
        ret(fld(this, f_WATER_FRICTION_NOMINATOR))]).

    
jmethod('JcCharacterFrictionProperties', i, jm_getAIR_FRICTION_NOMINATOR, [],
    [nop,
        ret(fld(this, f_AIR_FRICTION_NOMINATOR))]).

    
jmethod('JcCharacterFrictionProperties', i, jm_getCOLLISION_FRICTION_NOMINATOR, [],
    [nop,
        ret(fld(this, f_COLLISION_FRICTION_NOMINATOR))]).

