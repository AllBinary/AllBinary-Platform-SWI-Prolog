% Generated Code Do Not Modify

jclass('JcNoHardware', 'JObject', ['JcHardwareInterface'], [], ['instance' = null], 'org.allbinary.logic.system.hardware', class).

jmethod('JcNoHardware', s, jclinit, [],
    [nop,
        set(sf('JcNoHardware', 'instance'), new('JcNoHardware', []))]).

jmethod('JcNoHardware', s, jnew, [],
    [ret(alloc('JcNoHardware', jinit_JcNoHardware, [], false))]).

jmethod('JcNoHardware', i, jinit_JcNoHardware, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNoHardware', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoHardware', 'instance'))]).

    
jmethod('JcNoHardware', i, jm_getComponent, [l_index],
    [nop,
        ret(scall('JcNoHardwareComponent', jm_getInstance, []))]).

    
jmethod('JcNoHardware', i, jm_toString, [],
    [nop,
        ret("No Hardware")]).

    
jmethod('JcNoHardware', i, jm_compareTo, [l_hardwareInterface],
    [nop,
        ret(true)]).

    
jmethod('JcNoHardware', i, jm_difference, [l_hardwareInterface],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

