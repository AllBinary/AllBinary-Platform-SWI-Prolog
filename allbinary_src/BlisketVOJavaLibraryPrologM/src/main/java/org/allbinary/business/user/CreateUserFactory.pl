% Generated Code Do Not Modify

jclass('JcCreateUserFactory', 'JObject', [], [], [], 'org.allbinary.business.user', class).

jmethod('JcCreateUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCreateUserFactory', s, jnew, [],
    [ret(alloc('JcCreateUserFactory', jinit_JcCreateUserFactory, [], false))]).

jmethod('JcCreateUserFactory', i, jinit_JcCreateUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCreateUserFactory', s, jm_getInstance, [l_hashMap],
    [nop,
        if(ne(l_hashMap, null), [
            local(l_roleString, send(l_hashMap, jm_get, [send(sf('JcUserRoleData', 'NAME'), jm_toString, [])])),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_roleString])), [
                local(l_role, scall('JcUserRoleB', jm_getRole, [l_roleString])),
                ret(send(send(l_role, jm_getUserFactory, []), jm_getInstance, [l_hashMap]))], [
                throw(new('JcException', ["No Role Specified"]))])], [
            throw(new('JcException', ["Null HashMap"]))])]).

