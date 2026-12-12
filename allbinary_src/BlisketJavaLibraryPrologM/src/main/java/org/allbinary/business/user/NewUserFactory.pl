% Generated Code Do Not Modify

jclass('JcNewUserFactory', 'JObject', [], [], [], 'org.allbinary.business.user', class).

jmethod('JcNewUserFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcNewUserFactory', s, jnew, [],
    [ret(alloc('JcNewUserFactory', jinit_JcNewUserFactory, [], false))]).

jmethod('JcNewUserFactory', i, jinit_JcNewUserFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNewUserFactory', s, jm_getInstance, [],
    [nop,
        ret(new('JcUser', []))]).

    
jmethod('JcNewUserFactory', s, jm_getInstance, [l_transformInfoInterface],
    [nop,
        local(l_httpTransformInfoInterface, l_transformInfoInterface),
        local(l_httpServletRequest, send(send(l_httpTransformInfoInterface, jm_getPageContext, []), jm_getRequest, [])),
        local(l_hashMap, send(new('JcRequestParams', [l_httpServletRequest]), jm_toHashMap, [])),
        local(l_role, send(send(l_httpTransformInfoInterface, jm_getPropertiesHashMap, []), jm_get, [send(sf('JcUserRoleData', 'NAME'), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [send(sf('JcUserRoleData', 'NAME'), jm_toString, []), l_role])),
        ret(scall('JcCreateUserFactory', jm_getInstance, [l_hashMap]))]).

    
jmethod('JcNewUserFactory', s, jm_getInstance, [l_httpServletRequest, l_propertiesHashMap],
    [nop,
        if(ne(l_propertiesHashMap, null), [
            local(l_requestHashMap, send(new('JcRequestParams', [l_httpServletRequest]), jm_toHashMap, [])),
            local(l_roleString, send(l_propertiesHashMap, jm_get, [send(sf('JcUserRoleData', 'NAME'), jm_toString, [])])),
            do(send(l_requestHashMap, jm_put, [send(sf('JcUserRoleData', 'NAME'), jm_toString, []), l_roleString])),
            ret(scall('JcCreateUserFactory', jm_getInstance, [l_requestHashMap]))], [
            throw(new('JcException', ["Null HashMap"]))])]).

