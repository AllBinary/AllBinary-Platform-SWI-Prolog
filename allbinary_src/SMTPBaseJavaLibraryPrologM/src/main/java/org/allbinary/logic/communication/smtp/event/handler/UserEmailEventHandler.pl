% Generated Code Do Not Modify

jclass('JcUserEmailEventHandler', 'JObject', [], [f_emailVector = null, f_emailInfo = null, f_userEmailEventNameData = null], [], 'org.allbinary.logic.communication.smtp.event.handler', class).

jmethod('JcUserEmailEventHandler', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventHandler', s, jnew, [],
    [ret(alloc('JcUserEmailEventHandler', jinit_JcUserEmailEventHandler, [], false))]).

jmethod('JcUserEmailEventHandler', i, jinit_JcUserEmailEventHandler, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_emailVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcUserEmailEventHandler', i, jm_receiveEmailInfo, [l_userEmailEventNameData, l_emailInfo],
    [nop,
        set(fld(this, f_userEmailEventNameData), l_userEmailEventNameData),
        set(fld(this, f_emailInfo), l_emailInfo),
        do(send(this, jm_fireEmailEvent, []))]).

    
jmethod('JcUserEmailEventHandler', i, jm_addListener, [l_vector],
    [ret(overload(this, [jm_addListener__1, jm_addListener__2], [['L:JcBasicArrayList'], ['L:JcUserEmailEventListenerInterface']], [l_vector]))]).

jmethod('JcUserEmailEventHandler', i, jm_addListener__1, [l_vector],
    [nop,
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_userEmailEventListenerInterface, send(l_vector, jm_get, [l_index])),
            do(send(this, jm_addListener, [l_userEmailEventListenerInterface]))])]).

    
jmethod('JcUserEmailEventHandler', i, jm_addListener__2, [l_emailEventListenerInterface],
    [nop,
        do(send(fld(this, f_emailVector), jm_add, [l_emailEventListenerInterface]))]).

    
jmethod('JcUserEmailEventHandler', i, jm_removeListener, [l_emailEventListenerInterface],
    [nop,
        do(send(fld(this, f_emailVector), jm_remove, [l_emailEventListenerInterface]))]).

    
jmethod('JcUserEmailEventHandler', i, jm_fireEmailEvent, [],
    [nop,
        local(l_emailEvent, new('JcEmailEvent', [this, fld(this, f_userEmailEventNameData), fld(this, f_emailInfo), 0])),
        local(l_size, send(fld(this, f_emailVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_emailEventListenerInterface, send(fld(this, f_emailVector), jm_get, [l_index])),
            do(send(l_emailEventListenerInterface, jm_onEmailSendRequest, [l_emailEvent]))])]).

