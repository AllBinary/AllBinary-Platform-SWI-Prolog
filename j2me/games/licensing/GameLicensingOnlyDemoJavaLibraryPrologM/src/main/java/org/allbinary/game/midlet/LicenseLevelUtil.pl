% Generated Code Do Not Modify

jclass('JcLicenseLevelUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.midlet', class).

jmethod('JcLicenseLevelUtil', s, jclinit, [],
    [nop,
        set(sf('JcLicenseLevelUtil', 'instance'), new('JcLicenseLevelUtil', []))]).

jmethod('JcLicenseLevelUtil', s, jnew, [],
    [ret(alloc('JcLicenseLevelUtil', jinit_JcLicenseLevelUtil, [], false))]).

jmethod('JcLicenseLevelUtil', i, jinit_JcLicenseLevelUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLicenseLevelUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLicenseLevelUtil', 'instance'))]).

    
jmethod('JcLicenseLevelUtil', i, jm_getMaxLevel, [l_maxLevel, l_demoLevel],
    [nop,
        ret(l_demoLevel)]).

