% Generated Code Do Not Modify

jclass('JcSensorAction', 'JObject', [], [f_name = null], [], 'org.allbinary.game.layer', class).

jmethod('JcSensorAction', s, jclinit, [],
    [nop]).

    
jmethod('JcSensorAction', s, jnew, [l_name],
    [ret(alloc('JcSensorAction', jinit_JcSensorAction, [l_name], false))]).

jmethod('JcSensorAction', i, jinit_JcSensorAction, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

