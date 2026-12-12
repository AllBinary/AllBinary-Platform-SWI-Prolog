% Generated Code Do Not Modify

jclass('JcDamageTechnology', 'JObject', ['JcRTSInterface'], [f_level = 0, f_maxLevel = 0], [], 'org.allbinary.game.rts.technology', class).

jmethod('JcDamageTechnology', s, jclinit, [],
    [nop]).

    
jmethod('JcDamageTechnology', s, jnew, [l_maxLevel],
    [ret(alloc('JcDamageTechnology', jinit_JcDamageTechnology, [l_maxLevel], false))]).

jmethod('JcDamageTechnology', i, jinit_JcDamageTechnology, [l_maxLevel],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_maxLevel), l_maxLevel)]).

    
jmethod('JcDamageTechnology', i, jm_isCompleted, [],
    [nop,
        ret(false)]).

    
jmethod('JcDamageTechnology', i, jm_getPercentComplete, [],
    [nop,
        ret(0)]).

    
jmethod('JcDamageTechnology', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

    
jmethod('JcDamageTechnology', i, jm_getMaxLevel, [],
    [nop,
        ret(fld(this, f_maxLevel))]).

    
jmethod('JcDamageTechnology', i, jm_getCost, [],
    [nop,
        ret(0)]).

    
jmethod('JcDamageTechnology', i, jm_downgrade, [],
    [nop]).

    
jmethod('JcDamageTechnology', i, jm_getDowngradeCost, [],
    [nop,
        ret(0)]).

    
jmethod('JcDamageTechnology', i, jm_isDowngradeable, [],
    [nop,
        ret(false)]).

    
jmethod('JcDamageTechnology', i, jm_getUpgradeCost, [],
    [nop,
        ret(bin(i, mul, bin(i, mul, send(this, jm_getLevel, []), send(this, jm_getLevel, [])), 1000))]).

    
jmethod('JcDamageTechnology', i, jm_isUpgradeable, [],
    [nop,
        if(cmp(lt, send(this, jm_getLevel, []), send(this, jm_getMaxLevel, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcDamageTechnology', i, jm_upgrade, [],
    [nop,
        do(pre(fld(this, f_level), i, 1)),
        local(l_unitTechnologySingletonFactory, scall('JcUnitTechnologySingletonFactory', jm_getInstance, [])),
        do(send(l_unitTechnologySingletonFactory, jm_setDamage, [bin(i, add, send(l_unitTechnologySingletonFactory, jm_getDamage, []), bin(i, mul, send(this, jm_getLevel, []), 100))]))]).

    
jmethod('JcDamageTechnology', i, jm_isSelfUpgradeable, [],
    [nop,
        ret(false)]).

