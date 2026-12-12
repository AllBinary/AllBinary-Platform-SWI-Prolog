% Generated Code Do Not Modify

jclass('JcWindowsHardware', 'JObject', ['JcHardwareInterface'], [f_componentInterfaceVector = null, f_videoInterfaceVector = null, f_hardDriveControllerInterfaceVector = null, f_cpuInterfaceVector = null, f_usbInterfaceVector = null, f_ethernetInterfaceVector = null, f_multimediaInterfaceVector = null, f_fireWireInterfaceVector = null, f_bridgeInterfaceVector = null, f_hardDriveInterfaceVector = null, f_macInterfaceVector = null, f_monitorInterfaceVector = null, f_NAME = null, f_MINHARDWARE = 0, f_componentFactory = null], [], 'org.allbinary.logic.system.hardware.windows', class).

jmethod('JcWindowsHardware', s, jclinit, [],
    [nop]).

    
jmethod('JcWindowsHardware', s, jnew, [],
    [ret(alloc('JcWindowsHardware', jinit_JcWindowsHardware, [], false))]).

jmethod('JcWindowsHardware', i, jinit_JcWindowsHardware, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "Windows Hardware Profile"),
        set(fld(this, f_MINHARDWARE), 0),
        set(fld(this, f_componentFactory), scall('JcComponentFactory', jm_getInstance, [])),
        try([
            set(fld(this, f_componentInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_videoInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_hardDriveControllerInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_cpuInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_usbInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_ethernetInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_multimediaInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_fireWireInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_bridgeInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_hardDriveInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_macInterfaceVector), new('JcBasicArrayListD', [])),
            set(fld(this, f_monitorInterfaceVector), new('JcBasicArrayListD', [])),
            if(cmp(lt, send(fld(this, f_componentInterfaceVector), jm_size, []), fld(this, f_MINHARDWARE)), [
                throw(new('JcException', ["Not Enough Data For A Valid License On Windows"]))], [])], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcWindowsHardware', i, jm_getComponentType, [l_component],
    [nop,
        if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_ETHERNET), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_ETHERNET), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_BRIDGE), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_BRIDGE), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_IDE), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_IDE), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_MULTIMEDIA), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_MULTIMEDIA), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_SCSI), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_SCSI), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_USB), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_USB), jm_toString, []))], [
            if(cmp(ge, send(l_component, jm_indexOf, [send(fld(fld(this, f_componentFactory), f_VGA), jm_toString, [])]), 0), [
            ret(send(fld(fld(this, f_componentFactory), f_VGA), jm_toString, []))], [
            ret(null)])])])])])])])]).

    
jmethod('JcWindowsHardware', i, jm_getMultimedia, [l_index],
    [nop,
        ret(send(fld(this, f_multimediaInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getBridge, [l_index],
    [nop,
        ret(send(fld(this, f_bridgeInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getCpu, [l_index],
    [nop,
        ret(send(fld(this, f_cpuInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getEthernet, [l_index],
    [nop,
        ret(send(fld(this, f_ethernetInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getFireWire, [l_index],
    [nop,
        ret(send(fld(this, f_fireWireInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getHardDriveController, [l_index],
    [nop,
        ret(send(fld(this, f_hardDriveControllerInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getHardDrive, [l_index],
    [nop,
        ret(send(fld(this, f_hardDriveInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getMachineAccessControlAddress, [l_index],
    [nop,
        ret(send(fld(this, f_macInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getMonitor, [l_index],
    [nop,
        ret(send(fld(this, f_monitorInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getUsb, [l_index],
    [nop,
        ret(send(fld(this, f_usbInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getVideo, [l_index],
    [nop,
        ret(send(fld(this, f_videoInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_getComponent, [l_index],
    [nop,
        ret(send(fld(this, f_componentInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcWindowsHardware', i, jm_toString, [],
    [nop,
        local(l_hardwareBuffer, new('JcStringMaker', [])),
        local(l_size, send(fld(this, f_componentInterfaceVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_componentInterface, send(fld(this, f_componentInterfaceVector), jm_get, [l_index])),
            do(send(l_hardwareBuffer, jm_append, [send(l_componentInterface, jm_toString, [])])),
            do(send(l_hardwareBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]))]),
        ret(send(l_hardwareBuffer, jm_toString, []))]).

    
jmethod('JcWindowsHardware', i, jm_compareTo, [l_hardwareInterface],
    [nop,
        ret(true)]).

    
jmethod('JcWindowsHardware', i, jm_difference, [l_hardwareInterface],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

