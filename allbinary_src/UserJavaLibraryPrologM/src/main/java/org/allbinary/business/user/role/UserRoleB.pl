% Generated Code Do Not Modify

jclass('JcUserRoleB', 'JcUserRole', [], [], ['roleVector' = null], 'org.allbinary.business.user.role', class).

jmethod('JcUserRoleB', s, jclinit, [],
    [nop,
        do(scall('JcUserRole', jclinit, [])),
        set(sf('JcUserRoleB', 'roleVector'), new('JcBasicArrayListD', []))]).

    
jmethod('JcUserRoleB', s, jnew, [l_aBasicUserRole, l_aUserFactoryInterface],
    [ret(alloc('JcUserRoleB', jinit_JcUserRoleB, [l_aBasicUserRole, l_aUserFactoryInterface], false))]).

jmethod('JcUserRoleB', i, jinit_JcUserRoleB, [l_aBasicUserRole, l_aUserFactoryInterface],
    [nop,
        do(nv(this, 'JcUserRole', jinit_JcUserRole, [l_aBasicUserRole, l_aUserFactoryInterface])),
        do(send(sf('JcUserRoleB', 'roleVector'), jm_add, [this]))]).

    
jmethod('JcUserRoleB', s, jm_getRole, [l_role],
    [nop,
        do(scall('JcUserRoleFactory', jm_getInstance, [])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_role])), [
            local(l_roleVector, scall('JcUserRoleB', jm_getAll, [])),
            local(l_size, send(l_roleVector, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_userRole, send(l_roleVector, jm_get, [l_index])),
                if(eq(send(l_role, jm_compareTo, [send(l_userRole, jm_toString, [])]), 0), [
                    ret(l_userRole)], [])])], []),
        throw(new('JcException', [cat(str("Unable to get role - Unknown Role = "), str(l_role))]))]).

    
jmethod('JcUserRoleB', s, jm_getAll, [],
    [nop,
        do(scall('JcUserRoleFactory', jm_getInstance, [])),
        ret(sf('JcUserRoleB', 'roleVector'))]).

