% Generated Code Do Not Modify

jclass('JcInputRobotFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_hashtable = null, f_helpSetListenerInterface = null], ['inputRobotFactory' = null], 'org.allbinary.input.automation.robot', class).

jmethod('JcInputRobotFactory', s, jclinit, [],
    [nop,
        set(sf('JcInputRobotFactory', 'inputRobotFactory'), new('JcInputRobotFactory', []))]).

    
jmethod('JcInputRobotFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputRobotFactory', 'inputRobotFactory'))]).

    
jmethod('JcInputRobotFactory', s, jnew, [],
    [ret(alloc('JcInputRobotFactory', jinit_JcInputRobotFactory, [], false))]).

jmethod('JcInputRobotFactory', i, jinit_JcInputRobotFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        try([
            local(l_graphenv, scall('JcGraphicsEnvironment', jm_getLocalGraphicsEnvironment, [])),
            local(l_screens, send(l_graphenv, jm_getScreenDevices, [])),
            local(l_inputRobotInterface, null),
            for([local(l_i, 0)], cmp(lt, l_i, alen(l_screens)), [do(pre(l_i, i, 1))], [
                set(l_inputRobotInterface, new('JcInputRobot', [idx(l_screens, l_i)])),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Adding Robot: "), str(send(l_inputRobotInterface, jm_getName, []))), this, "getRobots"])),
                do(send(send(this, jm_get, []), jm_put, [send(l_inputRobotInterface, jm_getName, []), l_inputRobotInterface]))]),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Number Of Robots: "), str(send(fld(this, f_hashtable), jm_size, []))), this, "getRobots"]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))])], none)]).

    
jmethod('JcInputRobotFactory', i, jm_addListener, [l_helpSetListenerInterface],
    [nop,
        set(fld(this, f_helpSetListenerInterface), l_helpSetListenerInterface)]).

    
jmethod('JcInputRobotFactory', i, jm_add, [l_inputRobotInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Adding InputRobotInterface: "), str(send(l_inputRobotInterface, jm_getName, []))), this, "add"])),
        do(send(send(this, jm_get, []), jm_put, [send(l_inputRobotInterface, jm_getName, []), l_inputRobotInterface])),
        local(l_helpSet, send(l_inputRobotInterface, jm_getHelpSet, [])),
        if(ne(fld(this, f_helpSetListenerInterface), null), [
            if(ne(l_helpSet, null), [
                if(not(scall('JcJavaHelpSetNotifier', jm_isNotified, [l_helpSet])), [
                    local(l_helpSetEvent, new('JcHelpSetEvent', [this, l_helpSet, sf('JcHelpSetEvent', 'HELPSET_ADDED')])),
                    do(send(fld(this, f_helpSetListenerInterface), jm_helpSetAdded, [l_helpSetEvent]))], [])], [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Null HelpSet For: "), str(send(l_inputRobotInterface, jm_getName, []))), this, "add"]))])], [
            do(send(fld(this, f_logUtil), jm_putF, ["No HelpSet Listener", this, "add"]))])]).

    
jmethod('JcInputRobotFactory', i, jm_loadLibraries, [],
    [nop,
        local(l_set, send(send(this, jm_get, []), jm_keySet, [])),
        do(send(fld(this, f_logUtil), jm_putF, ["Loading Libraries", this, "loadLibraries"])),
        local(l_nameArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_nameArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_inputRobotInterface, send(scall('JcInputRobotFactory', jm_getInstance, []), jm_get, [idx(l_nameArray, l_index)])),
            do(scall('JcInputRobotFactory', jm_loadLibrary, [l_inputRobotInterface]))])]).

    
jmethod('JcInputRobotFactory', s, jm_loadLibraries, [l_collection],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, ["Loading Libraries", "InputRobotFactory", "loadLibraries"])),
        local(l_iterator, send(l_collection, jm_iterator, [])),
        while(send(l_iterator, jm_hasNext, []), [
            do(scall('JcInputRobotFactory', jm_loadLibrary, [send(l_iterator, jm_next, [])]))])]).

    
jmethod('JcInputRobotFactory', s, jm_loadLibrary, [l_inputRobotInterface],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        if(scall('JcInterfaceUtil', jm_isImplemented, [cls('JcSecuredNativeLibraryInterface'), l_inputRobotInterface]), [
            do(send(l_logUtil, jm_putF, [cat(str("Loading Library: "), str(send(l_inputRobotInterface, jm_getName, []))), "InputRobotFactory", "loadLibraries"])),
            local(l_securedNativeLibraryInterface, l_inputRobotInterface),
            do(send(l_securedNativeLibraryInterface, jm_load, []))], [])]).

    
jmethod('JcInputRobotFactory', i, jm_unloadLibraries, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Unloading Libraries", this, "unloadLibraries"])),
        local(l_set, send(send(this, jm_get, []), jm_keySet, [])),
        local(l_inputRobotInterface, null),
        local(l_inputRobotArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_inputRobotArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_inputRobotInterface, send(this, jm_get, [idx(l_inputRobotArray, l_index)])),
            if(scall('JcInterfaceUtil', jm_isImplemented, [cls('JcSecuredNativeLibraryInterface'), l_inputRobotInterface]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Unloading Library: "), str(send(l_inputRobotInterface, jm_getName, []))), this, "unloadLibraries"])),
                local(l_securedNativeLibraryInterface, l_inputRobotInterface),
                do(send(l_securedNativeLibraryInterface, jm_unload, []))], [])])]).

    
jmethod('JcInputRobotFactory', i, jm_get, [],
    [nop,
        ret(fld(this, f_hashtable))]).

    
jmethod('JcInputRobotFactory', i, jm_get, [l_name],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Getting Robot: "), str(l_name)), this, "getRobots"])),
        ret(send(fld(this, f_hashtable), jm_get, [l_name]))]).

