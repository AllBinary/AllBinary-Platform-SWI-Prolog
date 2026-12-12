% Generated Code Do Not Modify

jclass('JcLinuxHardware', 'JObject', ['JcHardwareInterface'], [], [], 'org.allbinary.logic.system.hardware.linux', class).

jmethod('JcLinuxHardware', s, jclinit, [],
    [nop]).

    
jmethod('JcLinuxHardware', s, jnew, [],
    [ret(alloc('JcLinuxHardware', jinit_JcLinuxHardware, [], false))]).

jmethod('JcLinuxHardware', i, jinit_JcLinuxHardware, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLinuxHardware', i, jm_getMultimedia, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getBridge, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getCpu, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getEthernet, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getFireWire, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getHardDriveController, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getHardDrive, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getMachineAccessControlAddress, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getMonitor, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getUsb, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getVideo, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_getComponent, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcLinuxHardware', i, jm_toString, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcLinuxHardware', i, jm_compareTo, [l_hardwareInterface],
    [nop,
        ret(true)]).

    
jmethod('JcLinuxHardware', i, jm_difference, [l_hardwareInterface],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

    
jmethod('JcLinuxHardware', i, jm_isNextHardware, [l_nextLine],
    [nop,
        ret(false)]).

