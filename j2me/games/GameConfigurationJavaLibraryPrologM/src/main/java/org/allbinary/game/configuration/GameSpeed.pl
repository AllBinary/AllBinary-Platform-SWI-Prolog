% Generated Code Do Not Modify

jclass('JcGameSpeed', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.configuration', class).

jmethod('JcGameSpeed', s, jclinit, [],
    [nop,
        set(sf('JcGameSpeed', 'instance'), new('JcGameSpeed', []))]).

jmethod('JcGameSpeed', s, jnew, [],
    [ret(alloc('JcGameSpeed', jinit_JcGameSpeed, [], false))]).

jmethod('JcGameSpeed', i, jinit_JcGameSpeed, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameSpeed', i, jm_getSpeed, [],
    [nop,
        local(l_speedGameConfiguration, fld(scall('JcGameConfigurationCentral', jm_getInstance, []), f_SPEED)),
        ret(bin(i, add, bin(i, sub, send(send(l_speedGameConfiguration, jm_getMaxValue, []), jm_intValue, []), send(send(l_speedGameConfiguration, jm_getValue, []), jm_intValue, [])), 1))]).

    
jmethod('JcGameSpeed', i, jm_getDelay, [],
    [nop,
        local(l_speedGameConfiguration, fld(scall('JcGameConfigurationCentral', jm_getInstance, []), f_SPEED)),
        ret(bin(i, mul, 19, bin(i, sub, send(send(l_speedGameConfiguration, jm_getMaxValue, []), jm_intValue, []), send(send(l_speedGameConfiguration, jm_getValue, []), jm_intValue, []))))]).

    
jmethod('JcGameSpeed', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameSpeed', 'instance'))]).

