% Generated Code Do Not Modify

jclass('JcJavaHelpUtil', 'JObject', [], [f_logUtil = null, f_point = null, f_dimension = null, f_contextSensitiveHelpActionEvent = null, f_commonStrings = null], ['instance' = null], 'org.allbinary.logic.java.help', class).

jmethod('JcJavaHelpUtil', s, jclinit, [],
    [nop,
        set(sf('JcJavaHelpUtil', 'instance'), new('JcJavaHelpUtil', []))]).

    
jmethod('JcJavaHelpUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcJavaHelpUtil', 'instance'))]).

    
jmethod('JcJavaHelpUtil', s, jnew, [],
    [ret(alloc('JcJavaHelpUtil', jinit_JcJavaHelpUtil, [], false))]).

jmethod('JcJavaHelpUtil', i, jinit_JcJavaHelpUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_point), new('JcPoint', [0, 0])),
        set(fld(this, f_dimension), new('JcDimension', [640, 480])),
        set(fld(this, f_contextSensitiveHelpActionEvent), new('JcActionEvent', [new('JcJLabel', []), sf('JcActionEvent', 'ACTION_FIRST'), null])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcJavaHelpUtil', i, jm_getHelpSet, [l_filePath],
    [ret(overload(this, [jm_getHelpSet__1, jm_getHelpSet__2], [['T'], ['L:JcURL']], [l_filePath]))]).

jmethod('JcJavaHelpUtil', i, jm_getHelpSet__1, [l_filePath],
    [nop,
        try([
            local(l_helpSetURI, send(new('JcFile', [l_filePath]), jm_toURI, [])),
            local(l_helpSetURL, send(l_helpSetURI, jm_toURL, [])),
            ret(send(this, jm_getHelpSet, [l_helpSetURL]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), scall('JcJavaHelpUtil', jm_getInstance, []), "set", l_e])),
            ret(null)])], none)]).

    
jmethod('JcJavaHelpUtil', i, jm_getHelpSet__2, [l_url],
    [nop,
        try([
            ret(new('JcHelpSet', [null, l_url]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), scall('JcJavaHelpUtil', jm_getInstance, []), "set", l_e])),
            ret(null)])], none)]).

    
jmethod('JcJavaHelpUtil', i, jm_show, [l_helpSet],
    [nop,
        try([
            local(l_helpBroker, send(l_helpSet, jm_createHelpBroker, [])),
            do(send(l_helpBroker, jm_setLocation, [fld(this, f_point)])),
            do(send(l_helpBroker, jm_setSize, [fld(this, f_dimension)])),
            do(send(newouter(this, 'JcCSH_DisplayHelpFromSource', [l_helpBroker]), jm_actionPerformed, [fld(this, f_contextSensitiveHelpActionEvent)])),
            do(send(fld(this, f_logUtil), jm_putF, ["CSH Action", scall('JcJavaHelpUtil', jm_getInstance, []), "show"]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), scall('JcJavaHelpUtil', jm_getInstance, []), "show", l_e]))])], none)]).

    
jmethod('JcJavaHelpUtil', s, jm_main, [l_args],
    [nop,
        try([
            local(l_javaHelpUtil, scall('JcJavaHelpUtil', jm_getInstance, [])),
            do(send(l_javaHelpUtil, jm_show, [send(l_javaHelpUtil, jm_getHelpSet, ["G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"])]))], [c(['JcException'], l_e, [])], none)]).

