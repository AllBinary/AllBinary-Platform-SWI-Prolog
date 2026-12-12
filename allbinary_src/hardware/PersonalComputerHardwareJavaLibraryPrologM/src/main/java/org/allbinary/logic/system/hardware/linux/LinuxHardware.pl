% Generated Code Do Not Modify

jclass('JcLinuxHardware', 'JObject', ['JcHardwareInterface'], [f_logUtil = null, f_commonStrings = null, f_componentInterfaceVector = null, f_videoInterfaceVector = null, f_hardDriveControllerInterfaceVector = null, f_cpuInterfaceVector = null, f_usbInterfaceVector = null, f_ethernetInterfaceVector = null, f_multimediaInterfaceVector = null, f_fireWireInterfaceVector = null, f_bridgeInterfaceVector = null, f_hardDriveInterfaceVector = null, f_macInterfaceVector = null, f_monitorInterfaceVector = null, f_NAME = null, f_MINHARDWARE = 0], ['PCIFILE' = null], 'org.allbinary.logic.system.hardware.linux', class).

jmethod('JcLinuxHardware', s, jclinit, [],
    [nop,
        set(sf('JcLinuxHardware', 'PCIFILE'), "/proc/pci")]).

    
jmethod('JcLinuxHardware', s, jnew, [l_path],
    [ret(alloc('JcLinuxHardware', jinit_JcLinuxHardware, [l_path], false))]).

jmethod('JcLinuxHardware', i, jinit_JcLinuxHardware, [l_path],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_NAME), "Linux Hardware Profile"),
        set(fld(this, f_MINHARDWARE), 5),
        do(send(this, jm_init, [l_path]))]).

    
jmethod('JcLinuxHardware', s, jnew, [],
    [ret(alloc('JcLinuxHardware', jinit_JcLinuxHardware, [], false))]).

jmethod('JcLinuxHardware', i, jinit_JcLinuxHardware, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_NAME), "Linux Hardware Profile"),
        set(fld(this, f_MINHARDWARE), 5),
        do(send(this, jm_init, [sf('JcLinuxHardware', 'PCIFILE')])),
        if(cmp(lt, send(fld(this, f_componentInterfaceVector), jm_size, []), fld(this, f_MINHARDWARE)), [
            throw(new('JcException', ["Not Enough Data For A Valid License On Linux"]))], []),
        local(l_cpu, new('JcCpu', [])),
        if(ne(l_cpu, null), [
            do(send(fld(this, f_cpuInterfaceVector), jm_add, [l_cpu])),
            do(send(fld(this, f_componentInterfaceVector), jm_add, [l_cpu]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OS)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Hardware Data: "), str(send(this, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcLinuxHardware', i, jm_init, [l_filePath],
    [nop,
        local(l_lineNumberReader, null),
        try([
            do(send(this, jm_init, [l_lineNumberReader, l_filePath]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OS)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Hardware Data: "), str(send(this, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcLinuxHardware', i, jm_init, [l_lineNumberReader, l_filePath],
    [nop,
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
            local(l_pciFile, new('JcFileReader', [l_filePath])),
            set(l_lineNumberReader, new('JcLineNumberReader', [l_pciFile])),
            if(eq(l_lineNumberReader, null), [
                local(l_fileVector, send(scall('JcSubDirectory', jm_getInstance, []), jm_search, [l_filePath, scall('JcAbFile', jm_createAbFile, [fld(scall('JcFilePathData', jm_getInstance, []), f_PATH_START)])])),
                if(not(send(l_fileVector, jm_isEmpty, [])), [
                    local(l_file, send(l_fileVector, jm_get, [0])),
                    set(l_lineNumberReader, new('JcLineNumberReader', [new('JcFileReader', [send(l_file, jm_getPath, [])])]))], []),
                if(eq(l_lineNumberReader, null), [
                    throw(new('JcException', ["No Linux File Data"]))], [])], []),
            if(ne(l_lineNumberReader, null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OS)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["PCI File Found", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
                local(l_nextLine, send(l_lineNumberReader, jm_readLine, [])),
                while(ne(l_nextLine, null), [
                    if(send(this, jm_isNextHardware, [l_nextLine]), [
                        break], []),
                    set(l_nextLine, send(l_lineNumberReader, jm_readLine, []))]),
                while(send(this, jm_isNextHardware, [l_nextLine]), [
                    local(l_componentData, new('JcStringMaker', [])),
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OS)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Found Hardware Device: "), str(send(fld(this, f_componentInterfaceVector), jm_size, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
                    do(send(l_componentData, jm_append, [l_nextLine])),
                    do(send(l_componentData, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
                    set(l_nextLine, send(l_lineNumberReader, jm_readLine, [])),
                    local(l_componentType, send(scall('JcPCComponentFactory', jm_getInstance, []), jm_getComponentType, [l_nextLine])),
                    while(true, [
                        do(send(l_componentData, jm_append, [l_nextLine])),
                        do(send(l_componentData, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
                        set(l_nextLine, send(l_lineNumberReader, jm_readLine, [])),
                        if(or(eq(l_nextLine, null), send(this, jm_isNextHardware, [l_nextLine])), [
                            break], [])]),
                    local(l_componentInterface, send(scall('JcPCComponentFactory', jm_getInstance, []), jm_getInstance, [l_componentType, send(l_componentData, jm_toString, [])])),
                    if(ne(l_componentInterface, null), [
                        do(send(fld(this, f_componentInterfaceVector), jm_add, [l_componentInterface]))], [])])], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OS)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Could not load PCI File", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]),
            do(send(l_lineNumberReader, jm_close, []))], [], [
            if(ne(l_lineNumberReader, null), [
                do(send(l_lineNumberReader, jm_close, []))], [])])]).

    
jmethod('JcLinuxHardware', i, jm_getMultimedia, [l_index],
    [nop,
        ret(send(fld(this, f_multimediaInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getBridge, [l_index],
    [nop,
        ret(send(fld(this, f_bridgeInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getCpu, [l_index],
    [nop,
        ret(send(fld(this, f_cpuInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getEthernet, [l_index],
    [nop,
        ret(send(fld(this, f_ethernetInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getFireWire, [l_index],
    [nop,
        ret(send(fld(this, f_fireWireInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getHardDriveController, [l_index],
    [nop,
        ret(send(fld(this, f_hardDriveControllerInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getHardDrive, [l_index],
    [nop,
        ret(send(fld(this, f_hardDriveInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getMachineAccessControlAddress, [l_index],
    [nop,
        ret(send(fld(this, f_macInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getMonitor, [l_index],
    [nop,
        ret(send(fld(this, f_monitorInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getUsb, [l_index],
    [nop,
        ret(send(fld(this, f_usbInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getVideo, [l_index],
    [nop,
        ret(send(fld(this, f_videoInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_getComponent, [l_index],
    [nop,
        ret(send(fld(this, f_componentInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcLinuxHardware', i, jm_toString, [],
    [nop,
        local(l_hardwareBuffer, new('JcStringMaker', [])),
        local(l_size, send(fld(this, f_componentInterfaceVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_componentInterface, send(fld(this, f_componentInterfaceVector), jm_get, [l_index])),
            do(send(l_hardwareBuffer, jm_append, ["Component "])),
            do(send(l_hardwareBuffer, jm_appendint, [l_index])),
            do(send(l_hardwareBuffer, jm_append, [jesc(": \\n")])),
            do(send(l_hardwareBuffer, jm_append, [send(l_componentInterface, jm_toString, [])])),
            do(send(l_hardwareBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]))]),
        ret(send(l_hardwareBuffer, jm_toString, []))]).

    
jmethod('JcLinuxHardware', i, jm_compareTo, [l_hardwareInterface],
    [nop,
        ret(true)]).

    
jmethod('JcLinuxHardware', i, jm_difference, [l_hardwareInterface],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

    
jmethod('JcLinuxHardware', i, jm_isNextHardware, [l_nextLine],
    [nop,
        if(ne(l_nextLine, null), [
            local(l_index, send(l_nextLine, jm_indexOf, ["Bus"])),
            if(and(cmp(ge, l_index, 0), cmp(lt, l_index, 4)), [
                ret(true)], [])], []),
        ret(false)]).

