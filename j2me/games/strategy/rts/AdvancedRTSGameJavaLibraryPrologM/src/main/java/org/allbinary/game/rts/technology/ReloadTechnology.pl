% Generated Code Do Not Modify

jclass('JcReloadTechnology', 'JObject', ['JcRTSInterface'], [f_level = 0, f_maxLevel = 0], [], 'org.allbinary.game.rts.technology', class).

jmethod('JcReloadTechnology', s, jclinit, [],
    [nop]).

    
jmethod('JcReloadTechnology', s, jnew, [l_maxLevel],
    [ret(alloc('JcReloadTechnology', jinit_JcReloadTechnology, [l_maxLevel], false))]).

jmethod('JcReloadTechnology', i, jinit_JcReloadTechnology, [l_maxLevel],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_maxLevel), l_maxLevel)]).

    
jmethod('JcReloadTechnology', i, jm_isCompleted, [],
    [nop,
        ret(false)]).

    
jmethod('JcReloadTechnology', i, jm_getPercentComplete, [],
    [nop,
        ret(0)]).

    
jmethod('JcReloadTechnology', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

    
jmethod('JcReloadTechnology', i, jm_getMaxLevel, [],
    [nop,
        ret(fld(this, f_maxLevel))]).

    
jmethod('JcReloadTechnology', i, jm_getCost, [],
    [nop,
        ret(0)]).

    
jmethod('JcReloadTechnology', i, jm_downgrade, [],
    [nop]).

    
jmethod('JcReloadTechnology', i, jm_getDowngradeCost, [],
    [nop,
        ret(0)]).

    
jmethod('JcReloadTechnology', i, jm_isDowngradeable, [],
    [nop,
        ret(false)]).

    
jmethod('JcReloadTechnology', i, jm_getUpgradeCost, [],
    [nop,
        ret(bin(i, mul, bin(i, mul, send(this, jm_getLevel, []), send(this, jm_getLevel, [])), 1000))]).

    
jmethod('JcReloadTechnology', i, jm_isUpgradeable, [],
    [nop,
        if(cmp(lt, send(this, jm_getLevel, []), send(this, jm_getMaxLevel, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcReloadTechnology', i, jm_upgrade, [],
    [nop,
        do(pre(fld(this, f_level), i, 1)),
        local(l_unitTechnologySingletonFactory, scall('JcUnitTechnologySingletonFactory', jm_getInstance, [])),
        do(send(l_unitTechnologySingletonFactory, jm_setReload, [bin(i, add, send(l_unitTechnologySingletonFactory, jm_getReload, []), bin(i, mul, send(this, jm_getLevel, []), 10))]))]).

    
jmethod('JcReloadTechnology', i, jm_isSelfUpgradeable, [],
    [nop,
        ret(false)]).

