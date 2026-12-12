% Generated Code Do Not Modify

jclass('JcBasicUserRoles', 'JObject', [], [f_roleVector = null], ['instance' = null], 'org.allbinary.business.user.role', class).

jmethod('JcBasicUserRoles', s, jclinit, [],
    [nop,
        set(sf('JcBasicUserRoles', 'instance'), new('JcBasicUserRoles', []))]).

jmethod('JcBasicUserRoles', s, jnew, [],
    [ret(alloc('JcBasicUserRoles', jinit_JcBasicUserRoles, [], false))]).

jmethod('JcBasicUserRoles', i, jinit_JcBasicUserRoles, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_roleVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcBasicUserRoles', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicUserRoles', 'instance'))]).

    
jmethod('JcBasicUserRoles', i, jm_getRole, [l_role],
    [nop,
        local(l_roleVector, send(this, jm_getAll, [])),
        local(l_size, send(l_roleVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_userRole, send(l_roleVector, jm_get, [l_index])),
            if(eq(send(l_role, jm_compareTo, [send(l_userRole, jm_toString, [])]), 0), [
                ret(l_userRole)], [])]),
        throw(new('JcException', ["Unable to get role - Unknown Role"]))]).

    
jmethod('JcBasicUserRoles', i, jm_getAll, [],
    [nop,
        ret(fld(this, f_roleVector))]).

