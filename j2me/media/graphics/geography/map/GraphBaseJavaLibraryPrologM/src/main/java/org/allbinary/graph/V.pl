% Generated Code Do Not Modify

jclass('JcV', 'JObject', [], [], [], 'org.allbinary.graph', class).

jmethod('JcV', s, jclinit, [],
    [nop]).

jmethod('JcV', s, jnew, [],
    [ret(alloc('JcV', jinit_JcV, [], false))]).

jmethod('JcV', i, jinit_JcV, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcV', i, jm_getId, [],
    [nop,
        ret(0)]).

