% Generated Code Do Not Modify

jclass('JcPCI', 'JObject', ['JcHardwareComponentInterface', 'JcVideoInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcPCI', s, jclinit, [],
    [nop]).

    
jmethod('JcPCI', s, jnew, [l_data],
    [ret(alloc('JcPCI', jinit_JcPCI, [l_data], false))]).

jmethod('JcPCI', i, jinit_JcPCI, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcPCI', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcPCI', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

