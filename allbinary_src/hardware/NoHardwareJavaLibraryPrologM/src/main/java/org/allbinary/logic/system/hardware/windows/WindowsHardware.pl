% Generated Code Do Not Modify

jclass('JcWindowsHardware', 'JObject', ['JcHardwareInterface'], [], [], 'org.allbinary.logic.system.hardware.windows', class).

jmethod('JcWindowsHardware', s, jclinit, [],
    [nop]).

    
jmethod('JcWindowsHardware', s, jnew, [],
    [ret(alloc('JcWindowsHardware', jinit_JcWindowsHardware, [], false))]).

jmethod('JcWindowsHardware', i, jinit_JcWindowsHardware, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWindowsHardware', i, jm_getMultimedia, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getBridge, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getCpu, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getEthernet, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getFireWire, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getHardDriveController, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getHardDrive, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getMachineAccessControlAddress, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getMonitor, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getUsb, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getVideo, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_getComponent, [l_index],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcWindowsHardware', i, jm_toString, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcWindowsHardware', i, jm_compareTo, [l_hardwareInterface],
    [nop,
        ret(true)]).

    
jmethod('JcWindowsHardware', i, jm_difference, [l_hardwareInterface],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

