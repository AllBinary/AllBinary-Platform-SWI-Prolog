% Generated Code Do Not Modify

jclass('JcUserRoleData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.business.user.role', class).

jmethod('JcUserRoleData', s, jclinit, [],
    [nop,
        set(sf('JcUserRoleData', 'NAME'), "ROLE")]).

    
jmethod('JcUserRoleData', s, jnew, [],
    [ret(alloc('JcUserRoleData', jinit_JcUserRoleData, [], false))]).

jmethod('JcUserRoleData', i, jinit_JcUserRoleData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

