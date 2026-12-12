% Generated Code Do Not Modify

jclass('JcBridge', 'JObject', ['JcHardwareComponentInterface', 'JcBridgeInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcBridge', s, jclinit, [],
    [nop]).

    
jmethod('JcBridge', s, jnew, [l_data],
    [ret(alloc('JcBridge', jinit_JcBridge, [l_data], false))]).

jmethod('JcBridge', i, jinit_JcBridge, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcBridge', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcBridge', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

