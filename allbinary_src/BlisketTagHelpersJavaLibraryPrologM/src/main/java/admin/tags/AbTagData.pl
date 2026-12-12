% Generated Code Do Not Modify

jclass('JcAbTagData', 'JObject', [], [], ['PARENT' = null], 'admin.tags', class).

jmethod('JcAbTagData', s, jclinit, [],
    [nop,
        set(sf('JcAbTagData', 'PARENT'), "TAG_PARENT")]).

    
jmethod('JcAbTagData', s, jnew, [],
    [ret(alloc('JcAbTagData', jinit_JcAbTagData, [], false))]).

jmethod('JcAbTagData', i, jinit_JcAbTagData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

