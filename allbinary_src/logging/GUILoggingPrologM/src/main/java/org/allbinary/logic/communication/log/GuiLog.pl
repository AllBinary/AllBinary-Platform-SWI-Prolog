% Generated Code Do Not Modify

jclass('JcGuiLog', 'JObject', [], [f_logFormatUtil = null, f_commonStrings = null], ['instance' = null], 'org.allbinary.logic.communication.log', class).

jmethod('JcGuiLog', s, jclinit, [],
    [nop,
        set(sf('JcGuiLog', 'instance'), new('JcGuiLog', []))]).

    
jmethod('JcGuiLog', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGuiLog', 'instance'))]).

    
jmethod('JcGuiLog', s, jnew, [],
    [ret(alloc('JcGuiLog', jinit_JcGuiLog, [], false))]).

jmethod('JcGuiLog', i, jinit_JcGuiLog, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logFormatUtil), scall('JcLogFormatUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcGuiLog', i, jm_showDialog, [l_msg],
    [nop,
        local(l_error, new('JcJDialog', [])),
        local(l_size, bin(i, mul, send(l_msg, jm_length, []), 9)),
        local(l_x, l_size),
        if(cmp(gt, l_x, 550), [
            set(l_x, 550)], []),
        do(send(send(l_error, jm_getContentPane, []), jm_setLayout, [new('JcGridLayout', [1, 1])])),
        if(cmp(gt, l_size, 255), [
            local(l_y, 550),
            do(send(l_error, jm_setSize, [l_x, l_y])),
            do(send(send(l_error, jm_getContentPane, []), jm_add, [new('JcJScrollPane', [new('JcJTextArea', [l_msg])])]))], [
            if(cmp(gt, l_size, 0), [
            local(l_y, 50),
            do(send(l_error, jm_setSize, [l_x, l_y])),
            do(send(send(l_error, jm_getContentPane, []), jm_add, [new('JcJScrollPane', [new('JcJLabel', [l_msg])])]))], [])]),
        do(send(l_error, jm_show, []))]).

    
jmethod('JcGuiLog', i, jm_put, [l_specialMessage, l_anyType, l_functionName],
    [ret(overload(this, [jm_put__1, jm_put__2], [['T', '?', 'T'], ['T', 'T', 'T']], [l_specialMessage, l_anyType, l_functionName]))]).

jmethod('JcGuiLog', i, jm_put__1, [l_specialMessage, l_anyType, l_functionName],
    [nop,
        ret(send(this, jm_put, [l_specialMessage, l_anyType, l_functionName, null]))]).

    
jmethod('JcGuiLog', i, jm_put, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [ret(overload(this, [jm_put__1, jm_put__2], [['T', '?', 'T', 'L:JcException'], ['T', 'T', 'T', 'L:JcException']], [l_specialMessage, l_anyType, l_functionName, l_exception]))]).

jmethod('JcGuiLog', i, jm_put__1, [l_specialMessage, l_anyType, l_functionName, l_exception],
    [nop,
        try([
            local(l_data, send(fld(this, f_logFormatUtil), jm_get, [l_specialMessage, send(send(l_anyType, jm_getClass, []), jm_getName, []), l_functionName, l_exception])),
            do(send(this, jm_showDialog, [l_data])),
            do(rt(println, [str(l_data)])),
            ret(l_data)], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "put", l_e])),
            ret("Logging Error")])], none)]).

    
jmethod('JcGuiLog', i, jm_put__2, [l_specialMessage, l_className, l_functionName],
    [nop,
        ret(send(this, jm_put, [l_specialMessage, l_className, l_functionName, null]))]).

    
jmethod('JcGuiLog', i, jm_put__2, [l_specialMessage, l_className, l_functionName, l_exception],
    [nop,
        try([
            local(l_data, send(fld(this, f_logFormatUtil), jm_get, [l_specialMessage, l_className, l_functionName, l_exception])),
            do(send(this, jm_showDialog, [l_data])),
            do(rt(println, [str(l_data)])),
            ret(l_data)], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "put", l_e])),
            ret("Logging Error")])], none)]).

