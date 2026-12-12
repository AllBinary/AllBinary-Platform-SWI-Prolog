% Generated Code Do Not Modify

jclass('JcSpeedTechnology', 'JObject', ['JcRTSInterface'], [f_level = 0, f_maxLevel = 0], [], 'org.allbinary.game.rts.technology', class).

jmethod('JcSpeedTechnology', s, jclinit, [],
    [nop]).

    
jmethod('JcSpeedTechnology', s, jnew, [l_maxLevel],
    [ret(alloc('JcSpeedTechnology', jinit_JcSpeedTechnology, [l_maxLevel], false))]).

jmethod('JcSpeedTechnology', i, jinit_JcSpeedTechnology, [l_maxLevel],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_maxLevel), l_maxLevel)]).

    
jmethod('JcSpeedTechnology', i, jm_isCompleted, [],
    [nop,
        ret(false)]).

    
jmethod('JcSpeedTechnology', i, jm_getPercentComplete, [],
    [nop,
        ret(0)]).

    
jmethod('JcSpeedTechnology', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

    
jmethod('JcSpeedTechnology', i, jm_getMaxLevel, [],
    [nop,
        ret(fld(this, f_maxLevel))]).

    
jmethod('JcSpeedTechnology', i, jm_getCost, [],
    [nop,
        ret(0)]).

    
jmethod('JcSpeedTechnology', i, jm_downgrade, [],
    [nop]).

    
jmethod('JcSpeedTechnology', i, jm_getDowngradeCost, [],
    [nop,
        ret(0)]).

    
jmethod('JcSpeedTechnology', i, jm_isDowngradeable, [],
    [nop,
        ret(false)]).

    
jmethod('JcSpeedTechnology', i, jm_getUpgradeCost, [],
    [nop,
        ret(bin(i, mul, bin(i, mul, send(this, jm_getLevel, []), send(this, jm_getLevel, [])), 1000))]).

    
jmethod('JcSpeedTechnology', i, jm_isUpgradeable, [],
    [nop,
        if(cmp(lt, send(this, jm_getLevel, []), send(this, jm_getMaxLevel, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcSpeedTechnology', i, jm_upgrade, [],
    [nop,
        do(pre(fld(this, f_level), i, 1)),
        local(l_unitTechnologySingletonFactory, scall('JcUnitTechnologySingletonFactory', jm_getInstance, [])),
        do(send(l_unitTechnologySingletonFactory, jm_setSpeed, [bin(i, add, send(l_unitTechnologySingletonFactory, jm_getSpeed, []), bin(i, mul, send(this, jm_getLevel, []), 100))]))]).

    
jmethod('JcSpeedTechnology', i, jm_isSelfUpgradeable, [],
    [nop,
        ret(false)]).

