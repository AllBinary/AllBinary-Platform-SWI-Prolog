% Generated Code Do Not Modify

jclass('JcCombatBaseBehavior', 'JObject', [], [f_damageableBaseBehavior = null, f_destroyableBaseBehavior = null, f_readyForExplosion = false], ['NULL_COMBAT_BEHAVIOR' = null], 'org.allbinary.game.combat', class).

jmethod('JcCombatBaseBehavior', s, jclinit, [],
    [nop,
        set(sf('JcCombatBaseBehavior', 'NULL_COMBAT_BEHAVIOR'), new('JcCombatBaseBehavior', [scall('JcDamageableBaseBehavior', jm_getInstance, []), scall('JcDestroyableBaseBehavior', jm_getInstance, [])]))]).

    
jmethod('JcCombatBaseBehavior', s, jnew, [l_damageableBaseBehavior, l_destroyableBaseBehavior],
    [ret(alloc('JcCombatBaseBehavior', jinit_JcCombatBaseBehavior, [l_damageableBaseBehavior, l_destroyableBaseBehavior], false))]).

jmethod('JcCombatBaseBehavior', i, jinit_JcCombatBaseBehavior, [l_damageableBaseBehavior, l_destroyableBaseBehavior],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_damageableBaseBehavior), l_damageableBaseBehavior),
        set(fld(this, f_destroyableBaseBehavior), l_destroyableBaseBehavior)]).

    
jmethod('JcCombatBaseBehavior', i, jm_getDamageableBaseBehavior, [],
    [nop,
        ret(fld(this, f_damageableBaseBehavior))]).

    
jmethod('JcCombatBaseBehavior', i, jm_getDestroyableBaseBehavior, [],
    [nop,
        ret(fld(this, f_destroyableBaseBehavior))]).

    
jmethod('JcCombatBaseBehavior', i, jm_isReadyForExplosion, [],
    [nop,
        ret(fld(this, f_readyForExplosion))]).

    
jmethod('JcCombatBaseBehavior', i, jm_setReadyForExplosion, [l_readyForExplosion],
    [nop,
        set(fld(this, f_readyForExplosion), l_readyForExplosion)]).

