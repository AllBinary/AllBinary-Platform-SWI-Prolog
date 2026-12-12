% Generated Code Do Not Modify

jclass('JcMedia', 'JObject', ['JcHardwareComponentInterface', 'JcMediaInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcMedia', s, jclinit, [],
    [nop]).

    
jmethod('JcMedia', s, jnew, [l_data],
    [ret(alloc('JcMedia', jinit_JcMedia, [l_data], false))]).

jmethod('JcMedia', i, jinit_JcMedia, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcMedia', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcMedia', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

