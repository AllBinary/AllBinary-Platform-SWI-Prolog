% Generated Code Do Not Modify

jclass('JcVideo', 'JObject', ['JcHardwareComponentInterface', 'JcVideoInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcVideo', s, jclinit, [],
    [nop]).

    
jmethod('JcVideo', s, jnew, [l_data],
    [ret(alloc('JcVideo', jinit_JcVideo, [l_data], false))]).

jmethod('JcVideo', i, jinit_JcVideo, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcVideo', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcVideo', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

