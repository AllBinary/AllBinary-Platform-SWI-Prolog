% Generated Code Do Not Modify

jclass('JcCommandForm', 'JcForm', ['JcMyCommandInterface', 'JcMenuListener'], [f_logUtil = null, f_commonStrings = null, f_repaintProcessor = null, f_commandStack = null], ['NULL_COMMAND_FORM' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcCommandForm', s, jclinit, [],
    [nop,
        do(scall('JcForm', jclinit, [])),
        set(sf('JcCommandForm', 'NULL_COMMAND_FORM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcCommandForm', s, jm_getNullCommandForm, [],
    [nop,
        if(eq(sf('JcCommandForm', 'NULL_COMMAND_FORM'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcCommandForm', 'NULL_COMMAND_FORM'), new('JcCommandForm', [sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)]))], []),
        ret(sf('JcCommandForm', 'NULL_COMMAND_FORM'))]).

    
jmethod('JcCommandForm', s, jnew, [l_commandListener, l_formTitle, l_backgrounBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcCommandForm', jinit_JcCommandForm, [l_commandListener, l_formTitle, l_backgrounBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcCommandForm', i, jinit_JcCommandForm, [l_commandListener, l_formTitle, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcForm', jinit_JcForm, [l_formTitle])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_repaintProcessor), send(scall('JcScreenRepaintProcessorFactory', jm_getInstance, []), jm_create, [this])),
        set(fld(this, f_commandStack), send(scall('JcStdUtil', jm_getInstance, []), jm_createStack, [])),
        try([
            do(send(fld(this, f_repaintProcessor), jm_process, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcCommandForm', i, jm_initCommands, [l_cmdListener],
    [nop]).

    
jmethod('JcCommandForm', i, jm_open, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "open"]))]).

    
jmethod('JcCommandForm', i, jm_close, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CLOSE)]))]).

    
jmethod('JcCommandForm', i, jm_update, [],
    [nop,
        do(send(fld(this, f_repaintProcessor), jm_process, []))]).

    
jmethod('JcCommandForm', i, jm_getSourceId, [],
    [nop,
        ret(0)]).

    
jmethod('JcCommandForm', i, jm_addCommand, [l_command],
    [nop,
        do(send(fld(this, f_commandStack), jm_push, [l_command])),
        do(sup(this, 'JcForm', jm_addCommand, [l_command]))]).

    
jmethod('JcCommandForm', i, jm_removeAllCommands, [],
    [nop,
        local(l_size, send(fld(this, f_commandStack), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(sup(this, 'JcForm', jm_removeCommand, [send(fld(this, f_commandStack), jm_pop, [])]))])]).

