% Generated Code Do Not Modify

jclass('JcDamageableBaseBehavior', 'JObject', ['JcDamageableInterface'], [], ['instance' = null], 'org.allbinary.game.combat.damage', class).

jmethod('JcDamageableBaseBehavior', s, jclinit, [],
    [nop,
        set(sf('JcDamageableBaseBehavior', 'instance'), new('JcDamageableBaseBehavior', []))]).

jmethod('JcDamageableBaseBehavior', s, jnew, [],
    [ret(alloc('JcDamageableBaseBehavior', jinit_JcDamageableBaseBehavior, [], false))]).

jmethod('JcDamageableBaseBehavior', i, jinit_JcDamageableBaseBehavior, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDamageableBaseBehavior', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDamageableBaseBehavior', 'instance'))]).

    
jmethod('JcDamageableBaseBehavior', i, jm_getName, [],
    [nop,
        ret(send(send(this, jm_getClass, []), jm_getName, []))]).

    
jmethod('JcDamageableBaseBehavior', i, jm_damage, [l_damage, l_damageType],
    [nop]).

    
jmethod('JcDamageableBaseBehavior', i, jm_getDamage, [l_damageType],
    [nop,
        ret(6000)]).

