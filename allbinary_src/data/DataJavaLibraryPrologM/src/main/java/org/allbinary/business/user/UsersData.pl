% Generated Code Do Not Modify

jclass('JcUsersData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.business.user', class).

jmethod('JcUsersData', s, jclinit, [],
    [nop,
        set(sf('JcUsersData', 'NAME'), "USERS_NAME")]).

    
jmethod('JcUsersData', s, jnew, [],
    [ret(alloc('JcUsersData', jinit_JcUsersData, [], false))]).

jmethod('JcUsersData', i, jinit_JcUsersData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

