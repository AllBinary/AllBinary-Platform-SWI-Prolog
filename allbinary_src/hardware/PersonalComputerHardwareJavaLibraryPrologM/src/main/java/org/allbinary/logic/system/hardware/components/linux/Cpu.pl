% Generated Code Do Not Modify

jclass('JcCpu', 'JObject', ['JcCpuInterface', 'JcHardwareComponentInterface'], [f_logUtil = null, f_commonStrings = null, f_CPUFILE = null, f_cpuHashMap = null], [], 'org.allbinary.logic.system.hardware.components.linux', class).

jmethod('JcCpu', s, jclinit, [],
    [nop]).

    
jmethod('JcCpu', s, jnew, [l_filePath],
    [ret(alloc('JcCpu', jinit_JcCpu, [l_filePath], false))]).

jmethod('JcCpu', i, jinit_JcCpu, [l_filePath],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_CPUFILE), "/proc/cpuinfo"),
        do(send(this, jm_init, [l_filePath]))]).

    
jmethod('JcCpu', s, jnew, [],
    [ret(alloc('JcCpu', jinit_JcCpu, [], false))]).

jmethod('JcCpu', i, jinit_JcCpu, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_CPUFILE), "/proc/cpuinfo"),
        do(send(this, jm_init, [fld(this, f_CPUFILE)]))]).

    
jmethod('JcCpu', i, jm_init, [l_filePath],
    [nop,
        local(l_lineNumberReader, null),
        try([
            do(send(this, jm_init, [l_lineNumberReader, l_filePath]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OS)]), [
                do(send(fld(this, f_logUtil), jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["Cpu Data: "]), jm_append, [send(this, jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcCpu', i, jm_init, [l_lineNumberReader, l_filePath],
    [nop,
        try([
            local(l_fileReader, new('JcFileReader', [l_filePath])),
            set(l_lineNumberReader, new('JcLineNumberReader', [l_fileReader])),
            set(fld(this, f_cpuHashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            if(eq(l_lineNumberReader, null), [
                local(l_fileVector, send(scall('JcSubDirectory', jm_getInstance, []), jm_search, [l_filePath, scall('JcAbFile', jm_createAbFile, [fld(scall('JcFilePathData', jm_getInstance, []), f_PATH_START)])])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OS)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Cpu File BasicArrayList Size: "]), jm_appendint, [send(l_fileVector, jm_size, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
                if(not(send(l_fileVector, jm_isEmpty, [])), [
                    local(l_file, send(l_fileVector, jm_get, [0])),
                    set(l_lineNumberReader, new('JcLineNumberReader', [new('JcFileReader', [send(l_file, jm_getPath, [])])]))], [])], []),
            if(ne(l_lineNumberReader, null), [
                local(l_nextLine, send(l_lineNumberReader, jm_readLine, [])),
                while(ne(l_nextLine, null), [
                    local(l_index, sendh(l_nextLine, jm_indexOf, [58], ['C'])),
                    if(cmp(ge, l_index, 0), [
                        local(l_key, send(l_nextLine, jm_substring, [0, l_index])),
                        local(l_valueIndex, bin(i, add, l_index, 1)),
                        local(l_value, send(l_nextLine, jm_substring, [l_valueIndex, send(l_nextLine, jm_length, [])])),
                        if(cmp(ge, send(l_key, jm_indexOf, [send(sf('JcCpuInfo', 'PROCESSOR'), jm_toString, [])]), 0), [
                            do(send(fld(this, f_cpuHashMap), jm_put, [sf('JcCpuInfo', 'PROCESSOR'), l_value]))], []),
                        if(cmp(ge, send(l_key, jm_indexOf, [send(sf('JcCpuInfo', 'VENDORID'), jm_toString, [])]), 0), [
                            do(send(fld(this, f_cpuHashMap), jm_put, [sf('JcCpuInfo', 'VENDORID'), l_value]))], []),
                        if(cmp(ge, send(l_key, jm_indexOf, [send(sf('JcCpuInfo', 'CPUFAMILY'), jm_toString, [])]), 0), [
                            do(send(fld(this, f_cpuHashMap), jm_put, [sf('JcCpuInfo', 'CPUFAMILY'), l_value]))], []),
                        if(cmp(ge, send(l_key, jm_indexOf, [send(sf('JcCpuInfo', 'MODEL'), jm_toString, [])]), 0), [
                            do(send(fld(this, f_cpuHashMap), jm_put, [sf('JcCpuInfo', 'MODEL'), l_value]))], []),
                        if(cmp(ge, send(l_key, jm_indexOf, [send(sf('JcCpuInfo', 'MODELNAME'), jm_toString, [])]), 0), [
                            do(send(fld(this, f_cpuHashMap), jm_put, [sf('JcCpuInfo', 'MODELNAME'), l_value]))], []),
                        if(cmp(ge, send(l_key, jm_indexOf, [send(sf('JcCpuInfo', 'STEPPING'), jm_toString, [])]), 0), [
                            do(send(fld(this, f_cpuHashMap), jm_put, [sf('JcCpuInfo', 'STEPPING'), l_value]))], []),
                        if(cmp(ge, send(l_key, jm_indexOf, [send(sf('JcCpuInfo', 'CPUMHZ'), jm_toString, [])]), 0), [
                            do(send(fld(this, f_cpuHashMap), jm_put, [sf('JcCpuInfo', 'CPUMHZ'), l_value]))], []),
                        if(cmp(ge, send(l_key, jm_indexOf, [send(sf('JcCpuInfo', 'CACHESIZE'), jm_toString, [])]), 0), [
                            do(send(fld(this, f_cpuHashMap), jm_put, [sf('JcCpuInfo', 'CACHESIZE'), l_value]))], [])], []),
                    set(l_nextLine, send(l_lineNumberReader, jm_readLine, []))])], [])], [], [
            if(ne(l_lineNumberReader, null), [
                do(send(l_lineNumberReader, jm_close, []))], [])])]).

    
jmethod('JcCpu', i, jm_getProcessor, [],
    [nop,
        ret(send(fld(this, f_cpuHashMap), jm_get, [sf('JcCpuInfo', 'PROCESSOR')]))]).

    
jmethod('JcCpu', i, jm_getVendorId, [],
    [nop,
        ret(send(fld(this, f_cpuHashMap), jm_get, [sf('JcCpuInfo', 'VENDORID')]))]).

    
jmethod('JcCpu', i, jm_getCpuFamily, [],
    [nop,
        ret(send(fld(this, f_cpuHashMap), jm_get, [sf('JcCpuInfo', 'CPUFAMILY')]))]).

    
jmethod('JcCpu', i, jm_getModel, [],
    [nop,
        ret(send(fld(this, f_cpuHashMap), jm_get, [sf('JcCpuInfo', 'MODEL')]))]).

    
jmethod('JcCpu', i, jm_getModelName, [],
    [nop,
        ret(send(fld(this, f_cpuHashMap), jm_get, [sf('JcCpuInfo', 'MODELNAME')]))]).

    
jmethod('JcCpu', i, jm_getStepping, [],
    [nop,
        ret(send(fld(this, f_cpuHashMap), jm_get, [sf('JcCpuInfo', 'STEPPING')]))]).

    
jmethod('JcCpu', i, jm_getCpuSpeed, [],
    [nop,
        ret(send(fld(this, f_cpuHashMap), jm_get, [sf('JcCpuInfo', 'CPUMHZ')]))]).

    
jmethod('JcCpu', i, jm_getCacheSize, [],
    [nop,
        ret(send(fld(this, f_cpuHashMap), jm_get, [sf('JcCpuInfo', 'CACHESIZE')]))]).

    
jmethod('JcCpu', i, jm_compareTo, [l_cpuInterface],
    [ret(overload(this, [jm_compareTo__1, jm_compareTo__2], [['L:JcCpuInterface'], ['L:JcHardwareComponentInterface']], [l_cpuInterface]))]).

jmethod('JcCpu', i, jm_compareTo__1, [l_cpuInterface],
    [nop,
        ret(true)]).

    
jmethod('JcCpu', i, jm_compareTo__2, [l_componentInterface],
    [nop,
        ret(true)]).

    
jmethod('JcCpu', i, jm_toString, [],
    [nop,
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_stringMaker, new('JcStringMaker', [])),
        do(send(send(send(l_stringMaker, jm_append, [send(sf('JcCpuInfo', 'PROCESSOR'), jm_toString, [])]), jm_append, [fld(l_commonLabels, f_COLON_SEP)]), jm_append, [send(this, jm_getProcessor, [])])),
        do(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(send(send(l_stringMaker, jm_append, [send(sf('JcCpuInfo', 'VENDORID'), jm_toString, [])]), jm_append, [fld(l_commonLabels, f_COLON_SEP)]), jm_append, [send(this, jm_getVendorId, [])])),
        do(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(send(send(l_stringMaker, jm_append, [send(sf('JcCpuInfo', 'CPUFAMILY'), jm_toString, [])]), jm_append, [fld(l_commonLabels, f_COLON_SEP)]), jm_append, [send(this, jm_getCpuFamily, [])])),
        do(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(send(send(l_stringMaker, jm_append, [send(sf('JcCpuInfo', 'MODEL'), jm_toString, [])]), jm_append, [fld(l_commonLabels, f_COLON_SEP)]), jm_append, [send(this, jm_getModel, [])])),
        do(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(send(send(l_stringMaker, jm_append, [send(sf('JcCpuInfo', 'MODELNAME'), jm_toString, [])]), jm_append, [fld(l_commonLabels, f_COLON_SEP)]), jm_append, [send(this, jm_getModelName, [])])),
        do(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(send(send(l_stringMaker, jm_append, [send(sf('JcCpuInfo', 'STEPPING'), jm_toString, [])]), jm_append, [fld(l_commonLabels, f_COLON_SEP)]), jm_append, [send(this, jm_getStepping, [])])),
        do(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(send(send(l_stringMaker, jm_append, [send(sf('JcCpuInfo', 'CPUMHZ'), jm_toString, [])]), jm_append, [fld(l_commonLabels, f_COLON_SEP)]), jm_append, [send(this, jm_getCpuSpeed, [])])),
        do(send(l_stringMaker, jm_append, [fld(l_commonSeps, f_NEW_LINE)])),
        do(send(send(send(l_stringMaker, jm_append, [send(sf('JcCpuInfo', 'CACHESIZE'), jm_toString, [])]), jm_append, [fld(l_commonLabels, f_COLON_SEP)]), jm_append, [send(this, jm_getCacheSize, [])])),
        ret(send(l_stringMaker, jm_toString, []))]).

