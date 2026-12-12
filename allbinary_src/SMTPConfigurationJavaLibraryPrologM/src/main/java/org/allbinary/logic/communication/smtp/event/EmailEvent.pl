% Generated Code Do Not Modify

jclass('JcEmailEvent', 'JcEventObject', [], [f_emailInfo = null, f_userEmailEventNameData = null, f_attempts = 0], [], 'org.allbinary.logic.communication.smtp.event', class).

jmethod('JcEmailEvent', s, jclinit, [],
    [nop,
        do(scall('JcEventObject', jclinit, []))]).

    
jmethod('JcEmailEvent', s, jnew, [l_emailEventHandler, l_userEmailEventNameData, l_emailInfo, l_attempts],
    [ret(alloc('JcEmailEvent', jinit_JcEmailEvent, [l_emailEventHandler, l_userEmailEventNameData, l_emailInfo, l_attempts], false))]).

jmethod('JcEmailEvent', i, jinit_JcEmailEvent, [l_emailEventHandler, l_userEmailEventNameData, l_emailInfo, l_attempts],
    [nop,
        do(nv(this, 'JcEventObject', jinit_JcEventObject, [l_emailEventHandler])),
        set(fld(this, f_userEmailEventNameData), l_userEmailEventNameData),
        set(fld(this, f_emailInfo), l_emailInfo)]).

    
jmethod('JcEmailEvent', i, jm_getEmailInfo, [],
    [nop,
        ret(fld(this, f_emailInfo))]).

    
jmethod('JcEmailEvent', i, jm_getAttempts, [],
    [nop,
        ret(fld(this, f_attempts))]).

    
jmethod('JcEmailEvent', i, jm_setAttempts, [l_attempts],
    [nop,
        set(fld(this, f_attempts), l_attempts)]).

    
jmethod('JcEmailEvent', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [jesc("EmailEvent Log: \\n")])),
        do(send(l_stringBuffer, jm_append, ["Event Name: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_userEmailEventNameData), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getEmailInfo, []), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\nNumber of Attempts: ")])),
        do(send(l_stringBuffer, jm_appendint, [send(this, jm_getAttempts, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

