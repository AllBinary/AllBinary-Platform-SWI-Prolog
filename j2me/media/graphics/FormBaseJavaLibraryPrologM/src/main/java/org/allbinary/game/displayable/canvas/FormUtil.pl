% Generated Code Do Not Modify

jclass('JcFormUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcFormUtil', s, jclinit, [],
    [nop,
        set(sf('JcFormUtil', 'instance'), new('JcFormUtil', []))]).

jmethod('JcFormUtil', s, jnew, [],
    [ret(alloc('JcFormUtil', jinit_JcFormUtil, [], false))]).

jmethod('JcFormUtil', i, jinit_JcFormUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFormUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFormUtil', 'instance'))]).

    
jmethod('JcFormUtil', i, jm_createFormRectangle, [],
    [nop,
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_rectangle, new('JcRectangle', [send(l_pointFactory, jm_createXY, [30, 10]), bin(i, sub, send(l_displayInfo, jm_getLastWidth, []), 30), bin(i, sub, send(l_displayInfo, jm_getLastHeight, []), 35)])),
        ret(l_rectangle)]).

