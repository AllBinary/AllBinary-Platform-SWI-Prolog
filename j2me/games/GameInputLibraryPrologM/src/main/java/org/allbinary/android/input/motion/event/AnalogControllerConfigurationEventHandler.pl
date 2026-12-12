% Generated Code Do Not Modify

jclass('JcAnalogControllerConfigurationEventHandler', 'JcBasicEventHandler', [], [f_list = null], ['instance' = null], 'org.allbinary.android.input.motion.event', class).

jmethod('JcAnalogControllerConfigurationEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcAnalogControllerConfigurationEventHandler', 'instance'), new('JcAnalogControllerConfigurationEventHandler', []))]).

    
jmethod('JcAnalogControllerConfigurationEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnalogControllerConfigurationEventHandler', 'instance'))]).

    
jmethod('JcAnalogControllerConfigurationEventHandler', s, jnew, [],
    [ret(alloc('JcAnalogControllerConfigurationEventHandler', jinit_JcAnalogControllerConfigurationEventHandler, [], false))]).

jmethod('JcAnalogControllerConfigurationEventHandler', i, jinit_JcAnalogControllerConfigurationEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcAnalogControllerConfigurationEventHandler', i, jm_addListener, [l_analogControllerConfigurationEventListenerInterface],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_analogControllerConfigurationEventListenerInterface])), [
            do(send(fld(this, f_list), jm_add, [l_analogControllerConfigurationEventListenerInterface]))], [])]).

    
jmethod('JcAnalogControllerConfigurationEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcAnalogControllerConfigurationEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcAnalogControllerConfigurationEventHandler', i, jm_fireEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))], []),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_playerGameInput, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_playerGameInput, jm_onAnalogControllerConfigurationEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        do(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))]).

    
jmethod('JcAnalogControllerConfigurationEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_analogControllerConfigurationEventListenerInterface, l_eventListenerInterface),
        do(send(l_analogControllerConfigurationEventListenerInterface, jm_onAnalogControllerConfigurationEvent, [l_eventObject]))]).

