% Generated Code Do Not Modify

jclass('JcUserEmailEventListenerFactory', 'JObject', [], [], [], 'org.allbinary.logic.communication.smtp.configuration.user.event', class).

jmethod('JcUserEmailEventListenerFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcUserEmailEventListenerFactory', s, jnew, [],
    [ret(alloc('JcUserEmailEventListenerFactory', jinit_JcUserEmailEventListenerFactory, [], false))]).

jmethod('JcUserEmailEventListenerFactory', i, jinit_JcUserEmailEventListenerFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUserEmailEventListenerFactory', s, jm_getInstance, [l_abeClientInformation, l_userEmailEventConfigurationInterface, l_userInterface],
    [nop,
        local(l_params, newarr([1], null)),
        local(l_classes, newarr([1], null)),
        set(idx(l_classes, 0), cls('JcUserInterface')),
        set(idx(l_params, 0), l_userInterface),
        ret(send(scall('JcAbeFactory', jm_getInstance, []), jm_getInstance, [l_abeClientInformation, send(l_userEmailEventConfigurationInterface, jm_getEventListenerClassPath, []), l_classes, l_params]))]).

