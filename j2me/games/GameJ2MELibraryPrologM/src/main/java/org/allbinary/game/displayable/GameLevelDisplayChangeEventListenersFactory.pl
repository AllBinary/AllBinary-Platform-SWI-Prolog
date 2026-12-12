% Generated Code Do Not Modify

jclass('JcGameLevelDisplayChangeEventListenersFactory', 'JObject', [], [f_list = null], ['instance' = null], 'org.allbinary.game.displayable', class).

jmethod('JcGameLevelDisplayChangeEventListenersFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameLevelDisplayChangeEventListenersFactory', 'instance'), new('JcGameLevelDisplayChangeEventListenersFactory', []))]).

jmethod('JcGameLevelDisplayChangeEventListenersFactory', s, jnew, [],
    [ret(alloc('JcGameLevelDisplayChangeEventListenersFactory', jinit_JcGameLevelDisplayChangeEventListenersFactory, [], false))]).

jmethod('JcGameLevelDisplayChangeEventListenersFactory', i, jinit_JcGameLevelDisplayChangeEventListenersFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcGameLevelDisplayChangeEventListenersFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameLevelDisplayChangeEventListenersFactory', 'instance'))]).

    
jmethod('JcGameLevelDisplayChangeEventListenersFactory', i, jm_add, [l_displayChangeEventListener],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_displayChangeEventListener])),
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_addListenerInterface, [l_displayChangeEventListener]))]).

    
jmethod('JcGameLevelDisplayChangeEventListenersFactory', i, jm_clear, [],
    [nop,
        local(l_displayChangeEventHandler, scall('JcDisplayChangeEventHandler', jm_getInstance, [])),
        local(l_displayChangeEventListener, null),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_displayChangeEventListener, idx(fld(fld(this, f_list), f_objectArray), l_index)),
            do(send(l_displayChangeEventHandler, jm_removeListener, [l_displayChangeEventListener]))]),
        do(send(fld(this, f_list), jm_clear, []))]).

