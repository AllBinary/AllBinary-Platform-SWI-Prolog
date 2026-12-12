% Generated Code Do Not Modify

jclass('JcNullEventListener', 'JObject', ['JcEventListenerInterface'], [], ['NULL_EVENT_LISTENER' = null], 'org.allbinary.logic.util.event', class).

jmethod('JcNullEventListener', s, jclinit, [],
    [nop,
        set(sf('JcNullEventListener', 'NULL_EVENT_LISTENER'), new('JcNullEventListener', []))]).

jmethod('JcNullEventListener', s, jnew, [],
    [ret(alloc('JcNullEventListener', jinit_JcNullEventListener, [], false))]).

jmethod('JcNullEventListener', i, jinit_JcNullEventListener, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullEventListener', i, jm_onEvent, [l_eventObject],
    [nop]).

