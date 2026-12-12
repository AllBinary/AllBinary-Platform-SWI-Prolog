% Generated Code Do Not Modify

jclass('JcGroupData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.business.user.group', class).

jmethod('JcGroupData', s, jclinit, [],
    [nop,
        set(sf('JcGroupData', 'NAME'), "GROUP_NAME")]).

    
jmethod('JcGroupData', s, jnew, [],
    [ret(alloc('JcGroupData', jinit_JcGroupData, [], false))]).

jmethod('JcGroupData', i, jinit_JcGroupData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

