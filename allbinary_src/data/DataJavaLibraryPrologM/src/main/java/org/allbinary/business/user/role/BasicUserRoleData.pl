% Generated Code Do Not Modify

jclass('JcBasicUserRoleData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.business.user.role', class).

jmethod('JcBasicUserRoleData', s, jclinit, [],
    [nop,
        set(sf('JcBasicUserRoleData', 'NAME'), "BASIC_USER_ROLE_NAME")]).

    
jmethod('JcBasicUserRoleData', s, jnew, [],
    [ret(alloc('JcBasicUserRoleData', jinit_JcBasicUserRoleData, [], false))]).

jmethod('JcBasicUserRoleData', i, jinit_JcBasicUserRoleData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

