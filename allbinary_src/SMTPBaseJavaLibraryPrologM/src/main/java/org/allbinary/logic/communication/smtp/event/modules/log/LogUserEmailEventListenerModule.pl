% Generated Code Do Not Modify

jclass('JcLogUserEmailEventListenerModule', 'JObject', ['JcUserEmailEventListenerInterface'], [f_logUtil = null], [], 'org.allbinary.logic.communication.smtp.event.modules.log', class).

jmethod('JcLogUserEmailEventListenerModule', s, jclinit, [],
    [nop]).

    
jmethod('JcLogUserEmailEventListenerModule', s, jnew, [],
    [ret(alloc('JcLogUserEmailEventListenerModule', jinit_JcLogUserEmailEventListenerModule, [], false))]).

jmethod('JcLogUserEmailEventListenerModule', i, jinit_JcLogUserEmailEventListenerModule, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcLogUserEmailEventListenerModule', i, jm_onEmailSendRequest, [l_userEmailInfoEvent],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_message, cat(str(jesc("Logging EmailEvent - Temporary Listener for debugging.\\n\\n")), str(send(l_userEmailInfoEvent, jm_toString, [])))),
            do(send(fld(this, f_logUtil), jm_putF, [l_message, this, "onEmailSendRequest"]))], [])]).

