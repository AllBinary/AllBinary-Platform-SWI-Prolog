% Generated Code Do Not Modify

jclass('JcBasicEmailQueue', 'JcBasicQueue', ['JcEmailQueueInterface'], [f_logUtil = null], ['instance' = null, 'basicEmailQueue' = null], 'org.allbinary.logic.communication.smtp.queue', class).

jmethod('JcBasicEmailQueue', s, jclinit, [],
    [nop,
        do(scall('JcBasicQueue', jclinit, [])),
        set(sf('JcBasicEmailQueue', 'instance'), new('JcBasicEmailQueue', []))]).

    
jmethod('JcBasicEmailQueue', s, jnew, [],
    [ret(alloc('JcBasicEmailQueue', jinit_JcBasicEmailQueue, [], false))]).

jmethod('JcBasicEmailQueue', i, jinit_JcBasicEmailQueue, [],
    [nop,
        do(nv(this, 'JcBasicQueue', jinit_JcBasicQueue, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicEmailQueue', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcBasicEmailQueue', 'basicEmailQueue'), null), [
            set(sf('JcBasicEmailQueue', 'basicEmailQueue'), new('JcBasicEmailQueue', []))], []),
        ret(sf('JcBasicEmailQueue', 'basicEmailQueue'))]).

    
jmethod('JcBasicEmailQueue', i, jm_offer, [l_emailInterface],
    [nop,
        do(send(this, jm_offer, [l_emailInterface])),
        do(send(this, jm_post, [l_emailInterface])),
        ret(true)]).

    
jmethod('JcBasicEmailQueue', i, jm_remove, [l_emailInterface],
    [nop,
        do(send(this, jm_remove, [l_emailInterface]))]).

    
jmethod('JcBasicEmailQueue', i, jm_remove, [],
    [nop,
        ret(null)]).

    
jmethod('JcBasicEmailQueue', i, jm_post, [l_emailInterface],
    [nop,
        if(send(this, jm_send, [l_emailInterface]), [
            do(send(this, jm_remove, [l_emailInterface])),
            do(send(this, jm_processAllUnsent, []))], [])]).

    
jmethod('JcBasicEmailQueue', i, jm_processAllUnsent, [],
    [nop,
        local(l_size, send(fld(this, f_queueVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_emailInterface, send(fld(this, f_queueVector), jm_get, [l_index])),
            if(send(this, jm_send, [l_emailInterface]), [
                do(send(this, jm_remove, [l_emailInterface])),
                do(send(this, jm_processAllUnsent, []))], [])])]).

    
jmethod('JcBasicEmailQueue', i, jm_send, [l_emailInterface],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Sending: "), str(send(l_emailInterface, jm_log, []))), this, "send"]))], []),
            do(scall('JcTransport', jm_send, [send(l_emailInterface, jm_getMimeMessage, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Email Send Debug: "), str(send(l_emailInterface, jm_getDebugInfo, []))), this, "send"]))], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_put, [cat(str("Failed Email Send Debug: "), str(send(l_emailInterface, jm_getDebugInfo, []))), this, "send", l_e]))], []),
            ret(false)])], none)]).

