% Generated Code Do Not Modify

jclass('JcEthernet', 'JObject', ['JcHardwareComponentInterface', 'JcEthernetInterface'], [f_data = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcEthernet', s, jclinit, [],
    [nop]).

    
jmethod('JcEthernet', s, jnew, [l_data],
    [ret(alloc('JcEthernet', jinit_JcEthernet, [l_data], false))]).

jmethod('JcEthernet', i, jinit_JcEthernet, [l_data],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_data), l_data)]).

    
jmethod('JcEthernet', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcEthernet', i, jm_toString, [],
    [nop,
        ret(fld(this, f_data))]).

