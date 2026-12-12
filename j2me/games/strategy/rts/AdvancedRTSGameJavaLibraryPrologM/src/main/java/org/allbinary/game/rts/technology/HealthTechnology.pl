% Generated Code Do Not Modify

jclass('JcHealthTechnology', 'JObject', ['JcRTSInterface'], [f_level = 0, f_maxLevel = 0], [], 'org.allbinary.game.rts.technology', class).

jmethod('JcHealthTechnology', s, jclinit, [],
    [nop]).

    
jmethod('JcHealthTechnology', s, jnew, [l_maxLevel],
    [ret(alloc('JcHealthTechnology', jinit_JcHealthTechnology, [l_maxLevel], false))]).

jmethod('JcHealthTechnology', i, jinit_JcHealthTechnology, [l_maxLevel],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_maxLevel), l_maxLevel)]).

    
jmethod('JcHealthTechnology', i, jm_isCompleted, [],
    [nop,
        ret(false)]).

    
jmethod('JcHealthTechnology', i, jm_getPercentComplete, [],
    [nop,
        ret(0)]).

    
jmethod('JcHealthTechnology', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

    
jmethod('JcHealthTechnology', i, jm_getMaxLevel, [],
    [nop,
        ret(fld(this, f_maxLevel))]).

    
jmethod('JcHealthTechnology', i, jm_getCost, [],
    [nop,
        ret(0)]).

    
jmethod('JcHealthTechnology', i, jm_downgrade, [],
    [nop]).

    
jmethod('JcHealthTechnology', i, jm_getDowngradeCost, [],
    [nop,
        ret(0)]).

    
jmethod('JcHealthTechnology', i, jm_isDowngradeable, [],
    [nop,
        ret(false)]).

    
jmethod('JcHealthTechnology', i, jm_getUpgradeCost, [],
    [nop,
        ret(bin(i, mul, bin(i, mul, send(this, jm_getLevel, []), send(this, jm_getLevel, [])), 1000))]).

    
jmethod('JcHealthTechnology', i, jm_isUpgradeable, [],
    [nop,
        if(cmp(lt, send(this, jm_getLevel, []), send(this, jm_getMaxLevel, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcHealthTechnology', i, jm_upgrade, [],
    [nop,
        do(pre(fld(this, f_level), i, 1)),
        local(l_unitTechnologySingletonFactory, scall('JcUnitTechnologySingletonFactory', jm_getInstance, [])),
        do(send(l_unitTechnologySingletonFactory, jm_setHealth, [bin(i, add, send(l_unitTechnologySingletonFactory, jm_getHealth, []), bin(i, mul, send(this, jm_getLevel, []), 100))]))]).

    
jmethod('JcHealthTechnology', i, jm_isSelfUpgradeable, [],
    [nop,
        ret(false)]).

