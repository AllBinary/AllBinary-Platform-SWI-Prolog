% Generated Code Do Not Modify

jclass('JcAbeClassLoader', 'JcClassLoader', [], [f_logUtil = null, f_abCryptUtil = null, f_LOAD_CLASS = null, f_ENCRYPTED_EXTENSION = null, f_key = null], ['classes' = null, 'PATH' = null], 'org.allbinary.logic.system.loader', class).

jmethod('JcAbeClassLoader', s, jclinit, [],
    [nop,
        do(scall('JcClassLoader', jclinit, [])),
        set(sf('JcAbeClassLoader', 'classes'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, []))]).

    
jmethod('JcAbeClassLoader', s, jnew, [l_parent, l_key],
    [ret(alloc('JcAbeClassLoader', jinit_JcAbeClassLoader, [l_parent, l_key], false))]).

jmethod('JcAbeClassLoader', i, jinit_JcAbeClassLoader, [l_parent, l_key],
    [nop,
        do(nv(this, 'JcClassLoader', jinit_JcClassLoader, [l_parent])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_abCryptUtil), scall('JcAbCryptUtil', jm_getInstance, [])),
        set(fld(this, f_LOAD_CLASS), "loadClass"),
        set(fld(this, f_ENCRYPTED_EXTENSION), cat(str(fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)), str("abc"))),
        set(fld(this, f_key), l_key),
        set(sf('JcAbeClassLoader', 'PATH'), cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str("WEB-INF/classes/")))]).

    
jmethod('JcAbeClassLoader', i, jm_findLoadedClass1, [l_name],
    [nop,
        ret(send(sf('JcAbeClassLoader', 'classes'), jm_get, [l_name]))]).

    
jmethod('JcAbeClassLoader', i, jm_loadClass, [l_name],
    [nop,
        ret(send(this, jm_loadClass, [l_name, false]))]).

    
jmethod('JcAbeClassLoader', i, jm_loadClass, [l_name, l_resolve],
    [nop,
        local(l_loadedWith, "findLoadedClass1"),
        local(l_logBuffer, new('JcLogBuffer', [])),
        try([
            local(l_myClass, send(this, jm_findLoadedClass1, [l_name])),
            if(eq(l_myClass, null), [
                try([
                    set(l_loadedWith, "super.loadClass"),
                    local(l_normalClass, sup(this, 'JcClassLoader', jm_loadClass, [l_name, l_resolve])),
                    if(ne(l_normalClass, null), [
                        ret(l_normalClass)], [])], [c(['JcClassNotFoundException'], l_e, [
                    do(send(l_logBuffer, jm_add, [scall('JcLogFactory', jm_getInstance, [cat(str(cat(str(cat(str("Failed to Load Class: "), str(l_name))), str(jesc("\\nwith: ")))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS), l_e])]))]), c(['JcException'], l_e, [
                    do(send(l_logBuffer, jm_add, [scall('JcLogFactory', jm_getInstance, [cat(str(cat(str(cat(str("Failed to Load Class: "), str(l_name))), str(jesc("\\nwith: ")))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS), l_e])]))]), c(['JcNoClassDefFoundError'], l_e, [
                    do(send(l_logBuffer, jm_add, [scall('JcLogFactory', jm_getInstanceF, [cat(str(cat(str(cat(str("NoClassDefFoundError Failed Loaded Class: "), str(l_name))), str(jesc("\\nwith: ")))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS)])]))])], none),
                local(l_classBytes, send(this, jm_loadClassBytesFromFile, [l_name])),
                if(eq(l_classBytes, null), [
                    throw(new('JcClassNotFoundException', [cat(str(cat(str(cat(str("My Bytes not loaded for: "), str(l_name))), str(jesc("\\nwith: ")))), str("loadClassBytes"))]))], []),
                set(l_myClass, send(this, jm_defineClass, [l_name, l_classBytes, 0, alen(l_classBytes)])),
                if(eq(l_myClass, null), [
                    throw(new('JcClassNotFoundException', [cat(str(cat(str(cat(str("My Class Not Defineable for: "), str(l_name))), str(jesc("\\nwith: ")))), str("loadClassBytes"))]))], []),
                do(send(sf('JcAbeClassLoader', 'classes'), jm_put, [l_name, l_myClass]))], [
                do(send(l_logBuffer, jm_add, [scall('JcLogFactory', jm_getInstanceF, [cat(str(cat(str(cat(str("Already Loaded: "), str(l_name))), str(jesc("\\nwith: ")))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS)])]))]),
            do(send(this, jm_resolveClass, [l_myClass])),
            ret(l_myClass)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(l_logBuffer, jm_logAll, [])),
                do(send(fld(this, f_logUtil), jm_put, [cat(str(cat(str(cat(str("Failure loading: "), str(l_name))), str(jesc("\\nwith: ")))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcAbeClassLoader', i, jm_loadClassBytesFromFile, [l_name],
    [nop,
        local(l_in, null),
        local(l_cname, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        try([
            set(l_cname, cat(str(cat(str(sf('JcAbeClassLoader', 'PATH')), str(sendh(l_name, jm_replace, [46, fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATORCHAR)], ['C', 'C'])))), str(fld(this, f_ENCRYPTED_EXTENSION)))),
            set(l_in, new('JcFileInputStream', [l_cname])),
            local(l_decrypted, send(fld(this, f_abCryptUtil), jm_decrypt, [l_in, fld(this, f_key)])),
            ret(l_decrypted)], [c(['JcIOException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str(cat(str(cat(str("(Before LogBuffer Output) Failure loading Encrypted: "), str(l_name))), str(" File: "))), str(l_cname)), "AbeClassLoader", "loadClassBytes", l_e]))], []),
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_close, [l_in]))]), c(['JcException'], l_e, [
            local(l_loadedWith, "loadClassBytes"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str(cat(str(cat(str(cat(str(cat(str("(Before LogBuffer Output) Failed to Loaded Class: "), str(l_name))), str(" File: "))), str(l_cname))), str(jesc("\\nwith: ")))), str(l_loadedWith)), this, "loadClassBytes", l_e]))], [])]), c(['JcNoClassDefFoundError'], l_e, [
            local(l_loadedWith, "loadClassBytes"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: "), str(l_name))), str(" File: "))), str(l_cname))), str(jesc("\\nwith: ")))), str(l_loadedWith)), this, "loadClassBytes"]))], [])])], none),
        ret(null)]).

    
jmethod('JcAbeClassLoader', i, jm_oldLoadClass, [l_name, l_resolve],
    [nop,
        local(l_loadedWith, "findLoadedClass1"),
        try([
            local(l_myClass, send(this, jm_findLoadedClass1, [l_name])),
            if(eq(l_myClass, null), [
                try([
                    set(l_loadedWith, "super.loadClass"),
                    local(l_normalClass, sup(this, 'JcClassLoader', jm_loadClass, [l_name, l_resolve])),
                    if(ne(l_normalClass, null), [
                        ret(l_normalClass)], [])], [c(['JcClassNotFoundException'], l_e, [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADER)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Failed Loaded Class: "), str(l_name))), str(" with: "))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS)]))], [])]), c(['JcException'], l_e, [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADER)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Failed Loaded Class: "), str(l_name))), str(" with: "))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS)]))], [])]), c(['JcNoClassDefFoundError'], l_e, [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADER)]), [
                        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Failed Loaded Class: "), str(l_name))), str(" with: "))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS)]))], [])])], none),
                set(l_loadedWith, "loadClassBytes"),
                local(l_classBytes, send(this, jm_loadClassBytesFromFile, [l_name])),
                if(eq(l_classBytes, null), [
                    throw(new('JcClassNotFoundException', [cat(str("Bytes not loaded for: "), str(l_name))]))], []),
                set(l_myClass, send(this, jm_defineClass, [l_name, l_classBytes, 0, alen(l_classBytes)])),
                if(eq(l_myClass, null), [
                    throw(new('JcClassNotFoundException', [cat(str("Class Not Defineable for: "), str(l_name))]))], []),
                do(send(sf('JcAbeClassLoader', 'classes'), jm_put, [l_name, l_myClass]))], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADER)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Already Loaded: "), str(l_name))), str(" with: "))), str(l_loadedWith)), this, fld(this, f_LOAD_CLASS)]))], [])]),
            do(send(this, jm_resolveClass, [l_myClass])),
            ret(l_myClass)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_LOADERERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Failure loading: "), str(l_name)), "AbeClassLoader", fld(this, f_LOAD_CLASS), l_e]))], []),
            ret(null)])], none)]).

