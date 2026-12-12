% Generated Code Do Not Modify

jclass('JcUnknown', 'JObject', ['JcHardwareComponentInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcUnknown', s, jclinit, [],
    [nop]).

    
jmethod('JcUnknown', s, jnew, [l_data],
    [ret(alloc('JcUnknown', jinit_JcUnknown, [l_data], false))]).

jmethod('JcUnknown', i, jinit_JcUnknown, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcUnknown', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcUnknown', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

