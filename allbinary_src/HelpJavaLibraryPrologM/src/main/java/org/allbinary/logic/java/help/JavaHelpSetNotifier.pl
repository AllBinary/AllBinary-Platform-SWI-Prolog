% Generated Code Do Not Modify

jclass('JcJavaHelpSetNotifier', 'JObject', [], [], ['vector' = null], 'org.allbinary.logic.java.help', class).

jmethod('JcJavaHelpSetNotifier', s, jclinit, [],
    [nop,
        set(sf('JcJavaHelpSetNotifier', 'vector'), new('JcBasicArrayListD', []))]).

    
jmethod('JcJavaHelpSetNotifier', s, jnew, [],
    [ret(alloc('JcJavaHelpSetNotifier', jinit_JcJavaHelpSetNotifier, [], false))]).

jmethod('JcJavaHelpSetNotifier', i, jinit_JcJavaHelpSetNotifier, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcJavaHelpSetNotifier', s, jm_get, [],
    [nop,
        ret(sf('JcJavaHelpSetNotifier', 'vector'))]).

    
jmethod('JcJavaHelpSetNotifier', s, jm_isNotified, [l_helpSet],
    [nop,
        local(l_isNotified, false),
        local(l_url, send(l_helpSet, jm_getHelpSetURL, [])),
        local(l_size, send(sf('JcJavaHelpSetNotifier', 'vector'), jm_size, [])),
        local(l_urlArray, send(sf('JcJavaHelpSetNotifier', 'vector'), jm_toArray, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_nextURL, idx(l_urlArray, l_i)),
            if(eq(send(send(l_url, jm_toString, []), jm_compareTo, [send(l_nextURL, jm_toString, [])]), 0), [
                set(l_isNotified, true)], [])]),
        do(send(sf('JcJavaHelpSetNotifier', 'vector'), jm_add, [l_url])),
        ret(l_isNotified)]).

