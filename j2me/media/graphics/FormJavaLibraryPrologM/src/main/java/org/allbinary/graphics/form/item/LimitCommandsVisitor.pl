% Generated Code Do Not Modify

jclass('JcLimitCommandsVisitor', 'JcVisitor', [], [f_isNotSmallDisplay = false], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcLimitCommandsVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcLimitCommandsVisitor', s, jnew, [],
    [ret(alloc('JcLimitCommandsVisitor', jinit_JcLimitCommandsVisitor, [], false))]).

jmethod('JcLimitCommandsVisitor', i, jinit_JcLimitCommandsVisitor, [],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, [])),
        local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_isNotSmallDisplay), or(and(send(l_displayInfo, jm_isPortrait, []), cmp(gt, send(l_displayInfo, jm_getLastHeight, []), fld(scall('JcScreenInfo', jm_getInstance, []), f_SMALL_WIDTH))), and(not(send(l_displayInfo, jm_isPortrait, [])), cmp(gt, send(l_displayInfo, jm_getLastHeight, []), fld(scall('JcScreenInfo', jm_getInstance, []), f_SMALL_HEIGHT)))))]).

    
jmethod('JcLimitCommandsVisitor', i, jm_visit, [l_anyType],
    [nop,
        local(l_command, l_anyType),
        local(l_booleanFactory, scall('JcBooleanFactory', jm_getInstance, [])),
        if(or(or(or(fld(this, f_isNotSmallDisplay), eq(send(l_command, jm_getPriority, []), 1)), eq(l_command, fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_EXIT_COMMAND))), eq(l_command, fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_EXIT_WITHOUT_PROGRESS_COMMAND))), [
            ret(fld(l_booleanFactory, f_TRUE))], [
            ret(fld(l_booleanFactory, f_FALSE))])]).

