% Generated Code Do Not Modify

jclass('JcRuntimeEnvironmentVariables', 'JObject', [], [f_logUtil = null, f_commonStrings = null], [], 'org.allbinary.logic.system.os.env', class).

jmethod('JcRuntimeEnvironmentVariables', s, jclinit, [],
    [nop]).

    
jmethod('JcRuntimeEnvironmentVariables', s, jnew, [],
    [ret(alloc('JcRuntimeEnvironmentVariables', jinit_JcRuntimeEnvironmentVariables, [], false))]).

jmethod('JcRuntimeEnvironmentVariables', i, jinit_JcRuntimeEnvironmentVariables, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_getTest1, [],
    [nop,
        ret(scall('JcSystem', jm_getProperty, ["java.java.home"]))]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_getVariable, [l_var],
    [nop,
        local(l_environmentVariables, send(this, jm_get, [])),
        ret(send(l_environmentVariables, jm_getProperty, [l_var]))]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_get, [],
    [nop,
        try([
            local(l_process, null),
            local(l_environmentVariables, new('JcProperties', [])),
            local(l_operatingSystemInterface, send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
            local(l_osName, send(l_operatingSystemInterface, jm_getName, [])),
            local(l_linuxCommand, "env"),
            local(l_windowsCommand, "cmd.exe /c set"),
            local(l_solarisCommand, l_linuxCommand),
            local(l_operatingSystems, scall('JcOperatingSystems', jm_getInstance, [])),
            if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_LINUX)]), 0), [
                set(l_process, send(scall('JcRuntime', jm_getRuntime, []), jm_exec, [l_linuxCommand]))], [
                if(cmp(ge, send(l_osName, jm_indexOf, [fld(l_operatingSystems, f_WINDOWS)]), 0), [
                set(l_process, send(scall('JcRuntime', jm_getRuntime, []), jm_exec, [l_windowsCommand]))], [
                if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_SOLARIS)]), 0), [
                set(l_process, send(scall('JcRuntime', jm_getRuntime, []), jm_exec, [l_solarisCommand]))], [
                throw(new('JcException', []))])])]),
            local(l_processInputStreamReader, new('JcInputStreamReader', [send(l_process, jm_getInputStream, [])])),
            local(l_bufferedReader, new('JcBufferedReader', [l_processInputStreamReader])),
            local(l_keyValuePair, null),
            while(ne(asg(l_keyValuePair, send(l_bufferedReader, jm_readLine, [])), null), [
                local(l_index, sendh(l_keyValuePair, jm_indexOf, [61], ['C'])),
                local(l_key, send(l_keyValuePair, jm_substring, [0, l_index])),
                local(l_value, send(l_keyValuePair, jm_substring, [bin(i, add, l_index, 1)])),
                do(send(l_environmentVariables, jm_put, [l_key, l_value]))]),
            ret(l_environmentVariables)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "get()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_getTempDir, [],
    [nop,
        try([
            ret(scall('JcSystem', jm_getProperty, ["java.io.tmpdir"]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getTempDir()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_getLibraryPath, [],
    [nop,
        try([
            ret(scall('JcSystem', jm_getProperty, ["java.library.path"]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getLibraryPath()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_getClassPath, [],
    [nop,
        try([
            ret(scall('JcSystem', jm_getProperty, ["java.class.path"]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getClassPath()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_updateLibraryPath, [l_libPath],
    [nop,
        try([
            local(l_existingPath, send(this, jm_getLibraryPath, [])),
            do(scall('JcSystem', jm_setProperty, ["java.library.path", cat(str(cat(str(l_libPath), str(":"))), str(l_existingPath))]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "updateLibraryPath()", l_e]))], [])])], none)]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_getUserHome, [],
    [nop,
        try([
            ret(scall('JcSystem', jm_getProperty, ["user.home"]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getUserHome()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_getUserDir, [],
    [nop,
        try([
            ret(scall('JcSystem', jm_getProperty, ["user.dir"]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getUserDir()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_set, [],
    [nop,
        try([], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "get()", l_e]))], [])])], none)]).

    
jmethod('JcRuntimeEnvironmentVariables', i, jm_setVariable, [l_var, l_val],
    [nop,
        try([
            local(l_process, null),
            local(l_operatingSystemInterface, send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
            local(l_operatingSystems, scall('JcOperatingSystems', jm_getInstance, [])),
            local(l_osName, send(l_operatingSystemInterface, jm_getName, [])),
            local(l_windowsCommand, cat(str(cat(str(cat(str("cmd.exe /c set"), str(l_var))), str("="))), str(l_val))),
            if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_LINUX)]), 0), [
                throw(new('JcException', []))], [
                if(cmp(ge, send(l_osName, jm_indexOf, [fld(l_operatingSystems, f_WINDOWS)]), 0), [
                set(l_process, send(scall('JcRuntime', jm_getRuntime, []), jm_exec, [l_windowsCommand]))], [
                if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_SOLARIS)]), 0), [
                throw(new('JcException', []))], [
                throw(new('JcException', []))])])])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_OSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setVariable()", l_e]))], [])])], none)]).

