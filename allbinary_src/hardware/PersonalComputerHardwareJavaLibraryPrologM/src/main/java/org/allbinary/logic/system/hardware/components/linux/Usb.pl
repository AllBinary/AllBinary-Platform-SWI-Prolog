% Generated Code Do Not Modify

jclass('JcUsb', 'JObject', ['JcHardwareComponentInterface', 'JcUsbInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcUsb', s, jclinit, [],
    [nop]).

    
jmethod('JcUsb', s, jnew, [l_data],
    [ret(alloc('JcUsb', jinit_JcUsb, [l_data], false))]).

jmethod('JcUsb', i, jinit_JcUsb, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcUsb', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcUsb', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

