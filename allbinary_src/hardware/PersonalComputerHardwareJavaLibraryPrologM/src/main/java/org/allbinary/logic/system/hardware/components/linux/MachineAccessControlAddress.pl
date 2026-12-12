% Generated Code Do Not Modify

jclass('JcMachineAccessControlAddress', 'JObject', ['JcHardwareComponentInterface', 'JcMachineAccessControlAddressInterface'], [], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcMachineAccessControlAddress', s, jclinit, [],
    [nop]).

    
jmethod('JcMachineAccessControlAddress', s, jnew, [],
    [ret(alloc('JcMachineAccessControlAddress', jinit_JcMachineAccessControlAddress, [], false))]).

jmethod('JcMachineAccessControlAddress', i, jinit_JcMachineAccessControlAddress, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMachineAccessControlAddress', i, jm_compareTo, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcMachineAccessControlAddress', i, jm_toString, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

