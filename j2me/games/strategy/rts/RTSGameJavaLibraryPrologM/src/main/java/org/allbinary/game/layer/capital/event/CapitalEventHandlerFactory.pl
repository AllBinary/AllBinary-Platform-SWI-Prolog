% Generated Code Do Not Modify

jclass('JcCapitalEventHandlerFactory', 'JObject', [], [], ['capitalEventHandlerArray' = null], 'org.allbinary.game.layer.capital.event', class).

jmethod('JcCapitalEventHandlerFactory', s, jclinit, [],
    [nop,
        set(sf('JcCapitalEventHandlerFactory', 'capitalEventHandlerArray'), newarr([10], null)),
        do(scall('JcCapitalEventHandlerFactory', jclinitBlock1, []))]).

jmethod('JcCapitalEventHandlerFactory', s, jnew, [],
    [ret(alloc('JcCapitalEventHandlerFactory', jinit_JcCapitalEventHandlerFactory, [], false))]).

jmethod('JcCapitalEventHandlerFactory', i, jinit_JcCapitalEventHandlerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCapitalEventHandlerFactory', s, jclinitBlock1, [],
    [nop,
        for([local(l_index, bin(i, sub, alen(sf('JcCapitalEventHandlerFactory', 'capitalEventHandlerArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(idx(sf('JcCapitalEventHandlerFactory', 'capitalEventHandlerArray'), l_index), new('JcCapitalEventHandler', []))])]).

    
jmethod('JcCapitalEventHandlerFactory', s, jm_getInstance, [l_groupInterface],
    [nop,
        local(l_groupId, conv(i, send(l_groupInterface, jm_getGroupId, []))),
        ret(idx(sf('JcCapitalEventHandlerFactory', 'capitalEventHandlerArray'), l_groupId))]).

    
jmethod('JcCapitalEventHandlerFactory', s, jm_removeAll, [],
    [nop,
        for([local(l_index, bin(i, sub, alen(sf('JcCapitalEventHandlerFactory', 'capitalEventHandlerArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcCapitalEventHandlerFactory', 'capitalEventHandlerArray'), l_index), jm_removeAllListeners, []))])]).

