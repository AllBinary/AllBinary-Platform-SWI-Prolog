% Generated Code Do Not Modify

jclass('JcBasicGameInfoFactory', 'JObject', [], [f_currentReleaseIndex = 0, f_currentDestroyIndex = 0, f_total = 0], ['SINGLETON' = null], 'org.allbinary.game', class).

jmethod('JcBasicGameInfoFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicGameInfoFactory', 'SINGLETON'), new('JcBasicGameInfoFactory', []))]).

    
jmethod('JcBasicGameInfoFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicGameInfoFactory', 'SINGLETON'))]).

    
jmethod('JcBasicGameInfoFactory', s, jnew, [],
    [ret(alloc('JcBasicGameInfoFactory', jinit_JcBasicGameInfoFactory, [], false))]).

jmethod('JcBasicGameInfoFactory', i, jinit_JcBasicGameInfoFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicGameInfoFactory', i, jm_init, [l_total],
    [nop,
        set(fld(this, f_currentReleaseIndex), 0),
        set(fld(this, f_currentDestroyIndex), 0),
        set(fld(this, f_total), l_total)]).

    
jmethod('JcBasicGameInfoFactory', i, jm_isPeaked, [],
    [nop,
        if(cmp(ge, fld(this, f_currentDestroyIndex), fld(this, f_total)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcBasicGameInfoFactory', i, jm_howManyLeft, [],
    [nop,
        ret(bin(i, sub, fld(this, f_total), fld(this, f_currentDestroyIndex)))]).

