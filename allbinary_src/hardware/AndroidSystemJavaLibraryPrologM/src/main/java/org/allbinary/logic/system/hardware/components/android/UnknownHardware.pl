% Generated Code Do Not Modify

jclass('JcUnknownHardware', 'JObject', ['JcHardwareComponentInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.android', class).

jmethod('JcUnknownHardware', s, jclinit, [],
    [nop]).

    
jmethod('JcUnknownHardware', s, jnew, [l_data],
    [ret(alloc('JcUnknownHardware', jinit_JcUnknownHardware, [l_data], false))]).

jmethod('JcUnknownHardware', i, jinit_JcUnknownHardware, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcUnknownHardware', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcUnknownHardware', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

