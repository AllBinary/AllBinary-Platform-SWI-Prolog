% Generated Code Do Not Modify

jclass('JcUserEmailEventListenerModule', 'JObject', ['JcUserEmailEventListenerInterface'], [f_logUtil = null, f_userInterface = null], [], 'org.allbinary.logic.communication.smtp.event.modules.event.user', class).

jmethod('JcUserEmailEventListenerModule', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventListenerModule', s, jnew, [l_userInterface],
    [ret(alloc('JcUserEmailEventListenerModule', jinit_JcUserEmailEventListenerModule, [l_userInterface], false))]).

jmethod('JcUserEmailEventListenerModule', i, jinit_JcUserEmailEventListenerModule, [l_userInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_userInterface), l_userInterface)]).

    
jmethod('JcUserEmailEventListenerModule', i, jm_onEmailSendFailure, [l_emailEvent],
    [nop,
        local(l_to, send(fld(this, f_userInterface), jm_getSecondaryEmail, [])),
        local(l_email, new('JcBasicEmail', [send(l_emailEvent, jm_getEmailInfo, []), l_to])),
        do(send(scall('JcEmailQueueFactory', jm_getInstance, []), jm_offer, [send(l_email, jm_getEmail, [])]))]).

    
jmethod('JcUserEmailEventListenerModule', i, jm_onEmailSendRequest, [l_emailEvent],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Add Email To Que For Sending: "), str(send(l_emailEvent, jm_toString, []))), this, "onEmailSendRequest"]))], []),
        local(l_to, send(fld(this, f_userInterface), jm_getMainEmail, [])),
        local(l_email, new('JcBasicEmail', [send(l_emailEvent, jm_getEmailInfo, []), l_to])),
        do(send(scall('JcEmailQueueFactory', jm_getInstance, []), jm_offer, [send(l_email, jm_getEmail, [])]))]).

