% Generated Code Do Not Modify

jclass('JcLogFormatUtil', 'JObject', [], [f_timeStampUtil = null, f_commonSeps = null, f_NONE = null, f_LOG_ERROR = null, f_EMPTY = null, f_STACK_TRACE = null, f_TIME = null, f_CLASS_NAME = null, f_FUNCTION_CALL = null, f_SPECIAL_MESSAGE = null, f_stringUtil = null, f_exceptionUtil = null, f_nullUtil = null], ['instance' = null], 'org.allbinary.logic.communication.log', class).

jmethod('JcLogFormatUtil', s, jclinit, [],
    [nop,
        set(sf('JcLogFormatUtil', 'instance'), new('JcLogFormatUtil', []))]).

    
jmethod('JcLogFormatUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLogFormatUtil', 'instance'))]).

    
jmethod('JcLogFormatUtil', s, jnew, [],
    [ret(alloc('JcLogFormatUtil', jinit_JcLogFormatUtil, [], false))]).

jmethod('JcLogFormatUtil', i, jinit_JcLogFormatUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_timeStampUtil), scall('JcTimeStampUtil', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_NONE), "None"),
        set(fld(this, f_LOG_ERROR), jesc("\\nLog-Error: ")),
        set(fld(this, f_EMPTY), "Empty"),
        set(fld(this, f_STACK_TRACE), jesc("\\nStack Trace: ")),
        set(fld(this, f_TIME), "Time: "),
        set(fld(this, f_CLASS_NAME), fld(fld(this, f_commonSeps), f_SPACE)),
        set(fld(this, f_FUNCTION_CALL), fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)),
        set(fld(this, f_SPECIAL_MESSAGE), "> "),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_exceptionUtil), scall('JcExceptionUtil', jm_getInstance, [])),
        set(fld(this, f_nullUtil), scall('JcNullUtil', jm_getInstance, []))]).

    
jmethod('JcLogFormatUtil', i, jm_get, [l_className, l_functionName, l_specialMessage, l_exception],
    [nop,
        local(l_stringBuffer, send(this, jm_getF, [l_className, l_functionName])),
        do(send(l_stringBuffer, jm_append, [send(this, jm_getO, [l_exception])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SPECIAL_MESSAGE)])),
        do(send(l_stringBuffer, jm_append, [l_specialMessage])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_NEW_LINE)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcLogFormatUtil', i, jm_getS, [l_className, l_functionName, l_specialMessage],
    [nop,
        local(l_stringBuffer, send(this, jm_getF, [l_className, l_functionName])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SPECIAL_MESSAGE)])),
        do(send(l_stringBuffer, jm_append, [l_specialMessage])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_NEW_LINE)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcLogFormatUtil', i, jm_getF, [l_className, l_functionName],
    [nop,
        if(eq(l_functionName, null), [
            set(l_functionName, fld(this, f_NONE))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_TIME)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_timeStampUtil), jm_getAsString, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_CLASS_NAME)])),
        do(send(l_stringBuffer, jm_append, [l_className])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_FUNCTION_CALL)])),
        do(send(l_stringBuffer, jm_append, [l_functionName])),
        ret(l_stringBuffer)]).

    
jmethod('JcLogFormatUtil', i, jm_getO, [l_exception],
    [nop,
        if(ne(l_exception, fld(fld(this, f_nullUtil), f_NULL_OBJECT)), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_LOG_ERROR)])),
            local(l_exceptionAsString, send(l_exception, jm_toString, [])),
            if(ne(l_exceptionAsString, null), [
                do(send(l_stringBuffer, jm_append, [l_exceptionAsString]))], [
                do(send(l_stringBuffer, jm_append, [fld(this, f_EMPTY)]))]),
            do(send(l_stringBuffer, jm_append, [fld(this, f_STACK_TRACE)])),
            if(ne(l_exception, fld(fld(this, f_nullUtil), f_NULL_OBJECT)), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_exceptionUtil), jm_getStackTrace, [l_exception])]))], [
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_stringUtil), f_NULL_STRING)]))]),
            ret(send(l_stringBuffer, jm_toString, []))], [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])]).

