% Generated Code Do Not Modify

jclass('JcAndroidHardware', 'JObject', ['JcHardwareInterface'], [f_logUtil = null, f_commonStrings = null, f_componentInterfaceVector = null, f_PROC_BUS_INPUT_DIRECTORY = null, f_DEVICES = null, f_MINHARDWARE = 0], [], 'org.allbinary.logic.system.hardware.android', class).

jmethod('JcAndroidHardware', s, jclinit, [],
    [nop]).

    
jmethod('JcAndroidHardware', s, jnew, [],
    [ret(alloc('JcAndroidHardware', jinit_JcAndroidHardware, [], false))]).

jmethod('JcAndroidHardware', i, jinit_JcAndroidHardware, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_componentInterfaceVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_PROC_BUS_INPUT_DIRECTORY), "/proc/bus/input/"),
        set(fld(this, f_DEVICES), cat(str(fld(this, f_PROC_BUS_INPUT_DIRECTORY)), str("devices/"))),
        set(fld(this, f_MINHARDWARE), 3),
        do(send(this, jm_init, [fld(this, f_DEVICES)])),
        local(l_size, send(fld(this, f_componentInterfaceVector), jm_size, [])),
        if(cmp(lt, l_size, fld(this, f_MINHARDWARE)), [
            throw(new('JcException', ["Not Enough Data For A Valid License On Linux"]))], [])]).

    
jmethod('JcAndroidHardware', i, jm_init, [l_filePath],
    [nop,
        local(l_lineNumberReader, sf('JcNullCloseable', 'NULL_CLOSEABLE')),
        try([
            set(l_lineNumberReader, send(this, jm_get, [l_filePath]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [cat(str("Hardware Data: "), str(send(this, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_INIT), l_e])),
            throw(l_e)])], [
            if(ne(l_lineNumberReader, null), [
                do(send(l_lineNumberReader, jm_close, []))], [])])]).

    
jmethod('JcAndroidHardware', i, jm_get, [l_filePath],
    [nop,
        set(fld(this, f_componentInterfaceVector), new('JcBasicArrayListD', [])),
        local(l_pciFile, new('JcFileReader', [l_filePath])),
        local(l_lineNumberReader, new('JcLineNumberReader', [l_pciFile])),
        do(send(fld(this, f_logUtil), jm_putF, ["File Found", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        local(l_nextLine, send(l_lineNumberReader, jm_readLine, [])),
        while(ne(l_nextLine, null), [
            set(l_nextLine, send(l_lineNumberReader, jm_readLine, [])),
            do(send(fld(this, f_componentInterfaceVector), jm_add, [new('JcUnknownHardware', [l_nextLine])]))]),
        ret(l_lineNumberReader)]).

    
jmethod('JcAndroidHardware', i, jm_getComponent, [l_index],
    [nop,
        ret(send(fld(this, f_componentInterfaceVector), jm_get, [l_index]))]).

    
jmethod('JcAndroidHardware', i, jm_toString, [],
    [nop,
        local(l_stringBuilder, new('JcStringMaker', [])),
        local(l_size, send(fld(this, f_componentInterfaceVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_componentInterface, send(fld(this, f_componentInterfaceVector), jm_get, [l_index])),
            do(send(l_stringBuilder, jm_append, [send(l_componentInterface, jm_toString, [])])),
            do(send(l_stringBuilder, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]))]),
        ret(send(l_stringBuilder, jm_toString, []))]).

    
jmethod('JcAndroidHardware', i, jm_compareTo, [l_hardwareInterface],
    [nop,
        ret(true)]).

    
jmethod('JcAndroidHardware', i, jm_difference, [l_hardwareInterface],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

