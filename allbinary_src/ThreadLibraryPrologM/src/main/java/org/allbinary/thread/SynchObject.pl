% Generated Code Do Not Modify

jclass('JcSynchObject', 'JObject', [], [], [], 'org.allbinary.thread', class).

jmethod('JcSynchObject', s, jclinit, [],
    [nop]).

jmethod('JcSynchObject', s, jnew, [],
    [ret(alloc('JcSynchObject', jinit_JcSynchObject, [], false))]).

jmethod('JcSynchObject', i, jinit_JcSynchObject, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

