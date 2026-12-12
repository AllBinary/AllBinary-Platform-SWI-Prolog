% Generated Code Do Not Modify

jclass('JcMonitor', 'JObject', ['JcHardwareComponentInterface', 'JcMonitorInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcMonitor', s, jclinit, [],
    [nop]).

    
jmethod('JcMonitor', s, jnew, [l_data],
    [ret(alloc('JcMonitor', jinit_JcMonitor, [l_data], false))]).

jmethod('JcMonitor', i, jinit_JcMonitor, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcMonitor', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcMonitor', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

