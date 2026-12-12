% Generated Code Do Not Modify

jclass('JcInitInfo', 'JObject', [], [f_TESTING = null, f_MAINPATH = null, f_TESTHTMLPATH = null, f_testing = null, f_mainPath = null, f_testHtmlPath = null, f_hasRead = false], ['instance' = null], 'org.allbinary.business.init', class).

jmethod('JcInitInfo', s, jclinit, [],
    [nop,
        set(sf('JcInitInfo', 'instance'), new('JcInitInfo', []))]).

    
jmethod('JcInitInfo', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInitInfo', 'instance'))]).

    
jmethod('JcInitInfo', s, jnew, [],
    [ret(alloc('JcInitInfo', jinit_JcInitInfo, [], false))]).

jmethod('JcInitInfo', i, jinit_JcInitInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TESTING), "TESTING"),
        set(fld(this, f_MAINPATH), "MAINPATH"),
        set(fld(this, f_TESTHTMLPATH), "TESTHTMLPATH"),
        set(fld(this, f_testing), null),
        set(fld(this, f_mainPath), null),
        set(fld(this, f_testHtmlPath), null),
        set(fld(this, f_hasRead), false)]).

    
jmethod('JcInitInfo', i, jm_set, [],
    [nop,
        try([
            local(l_initInfoEntity, new('JcInitInfoEntity', [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
                do(scall('JcPreLogUtil', jm_put, ["created entity", "InitInfo", "set()"]))], []),
            if(not(send(l_initInfoEntity, jm_is, [])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
                    do(scall('JcPreLogUtil', jm_put, ["adding", "InitInfo", "set()"]))], []),
                do(send(l_initInfoEntity, jm_add, []))], [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADER)]), [
                    do(scall('JcPreLogUtil', jm_put, ["update", "InitInfo", "set()"]))], []),
                do(send(l_initInfoEntity, jm_update, []))]),
            set(fld(this, f_hasRead), false)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, ["error", "InitInfo", "set()", l_e]))], [])])], none)]).

    
jmethod('JcInitInfo', i, jm_set, [l_hashMap],
    [nop,
        try([
            set(fld(this, f_testing), send(l_hashMap, jm_get, [fld(this, f_TESTING)])),
            set(fld(this, f_mainPath), new('JcAbPath', [send(l_hashMap, jm_get, [fld(this, f_MAINPATH)]), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            set(fld(this, f_testHtmlPath), new('JcAbPath', [send(l_hashMap, jm_get, [fld(this, f_TESTHTMLPATH)]), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, ["error", "InitInfo", "set()", l_e]))], [])])], none)]).

    
jmethod('JcInitInfo', i, jm_get, [],
    [nop,
        try([
            set(fld(this, f_testing), null),
            set(fld(this, f_mainPath), null),
            set(fld(this, f_testHtmlPath), null),
            local(l_initInfoEntity, new('JcInitInfoEntity', [])),
            do(send(l_initInfoEntity, jm_get, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, ["error", "InitInfo", "set()", l_e]))], []),
            ret])], none)]).

    
jmethod('JcInitInfo', i, jm_setHasRead, [l_value],
    [nop,
        set(fld(this, f_hasRead), l_value)]).

    
jmethod('JcInitInfo', i, jm_updateIfNeeded, [],
    [nop,
        try([
            if(not(fld(this, f_hasRead)), [
                set(fld(this, f_hasRead), true),
                do(send(this, jm_get, []))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, ["error", "InitInfo", "updateIfNeeded()", l_e]))], []),
            ret])], none)]).

    
jmethod('JcInitInfo', i, jm_isTesting, [],
    [nop,
        try([
            do(send(this, jm_updateIfNeeded, [])),
            ret(send(scall('JcBooleanUtil', jm_getInstance, []), jm_getFromString, [fld(this, f_testing)]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PRELOADERERROR)]), [
                do(scall('JcPreLogUtil', jm_putOE, ["error", "InitInfo", "updateIfNeeded()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInitInfo', i, jm_getTesting, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        ret(fld(this, f_testing))]).

    
jmethod('JcInitInfo', i, jm_getTestHtmlPath, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        if(ne(fld(this, f_testHtmlPath), null), [
            ret(send(fld(this, f_testHtmlPath), jm_toString, []))], [
            ret(null)])]).

    
jmethod('JcInitInfo', i, jm_getMainPath, [],
    [nop,
        do(send(this, jm_updateIfNeeded, [])),
        if(ne(fld(this, f_mainPath), null), [
            ret(send(fld(this, f_mainPath), jm_toString, []))], [
            ret(null)])]).

    
jmethod('JcInitInfo', i, jm_setTesting, [l_value],
    [nop,
        set(fld(this, f_testing), l_value)]).

    
jmethod('JcInitInfo', i, jm_setTestHtmlPath, [l_value],
    [nop,
        set(fld(this, f_testHtmlPath), l_value)]).

    
jmethod('JcInitInfo', i, jm_setMainPath, [l_value],
    [nop,
        set(fld(this, f_mainPath), l_value)]).

    
jmethod('JcInitInfo', i, jm_isMainPathValid, [l_abPath],
    [nop,
        ret(true)]).

    
jmethod('JcInitInfo', i, jm_isTestHtmlPathValid, [l_abPath],
    [nop,
        ret(true)]).

    
jmethod('JcInitInfo', i, jm_isTestingValid, [l_testing],
    [nop,
        ret(send(scall('JcBooleanUtil', jm_getInstance, []), jm_isStringBoolean, [l_testing]))]).

    
jmethod('JcInitInfo', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(this, f_TESTING), send(this, jm_getTesting, [])])),
        do(send(l_hashMap, jm_put, [fld(this, f_MAINPATH), send(this, jm_getMainPath, [])])),
        do(send(l_hashMap, jm_put, [fld(this, f_TESTHTMLPATH), send(this, jm_getTestHtmlPath, [])])),
        ret(l_hashMap)]).

