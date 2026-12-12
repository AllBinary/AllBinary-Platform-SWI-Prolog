% Generated Code Do Not Modify

jclass('JcNoHardwareComponent', 'JObject', ['JcHardwareComponentInterface'], [], ['instance' = null], 'org.allbinary.logic.system.hardware.components.interfaces', class).

jmethod('JcNoHardwareComponent', s, jclinit, [],
    [nop,
        set(sf('JcNoHardwareComponent', 'instance'), new('JcNoHardwareComponent', []))]).

jmethod('JcNoHardwareComponent', s, jnew, [],
    [ret(alloc('JcNoHardwareComponent', jinit_JcNoHardwareComponent, [], false))]).

jmethod('JcNoHardwareComponent', i, jinit_JcNoHardwareComponent, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNoHardwareComponent', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoHardwareComponent', 'instance'))]).

    
jmethod('JcNoHardwareComponent', i, jm_compareTo, [l_componentInterface],
    [nop,
        if(eq(this, l_componentInterface), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcNoHardwareComponent', i, jm_toString, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING))]).

