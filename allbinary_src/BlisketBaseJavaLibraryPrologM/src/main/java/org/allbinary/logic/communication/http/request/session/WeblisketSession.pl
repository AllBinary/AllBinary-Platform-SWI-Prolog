% Generated Code Do Not Modify

jclass('JcWeblisketSession', 'JObject', ['JcWeblisketSessionInterface'], [f_session = null], [], 'org.allbinary.logic.communication.http.request.session', class).

jmethod('JcWeblisketSession', s, jclinit, [],
    [nop]).

    
jmethod('JcWeblisketSession', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcWeblisketSession', jinit_JcWeblisketSession, [l_hashMap, l_pageContext], false))]).

jmethod('JcWeblisketSession', i, jinit_JcWeblisketSession, [l_hashMap, l_pageContext],
    [ret(overload(this, [jinit_JcWeblisketSession__1, jinit_JcWeblisketSession__2], [['L:JcHashMap', 'L:JcPageContext'], ['L:JcHashMap', 'L:JcHttpServletRequest']], [l_hashMap, l_pageContext]))]).

jmethod('JcWeblisketSession', i, jinit_JcWeblisketSession__1, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcWeblisketSession', jinit_JcWeblisketSession, [l_hashMap, send(l_pageContext, jm_getRequest, [])]))]).

    
jmethod('JcWeblisketSession', i, jinit_JcWeblisketSession__2, [l_hashMap, l_httpServletRequest],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_propertiesHashMap, l_hashMap),
        local(l_request, l_httpServletRequest),
        set(fld(this, f_session), send(l_request, jm_getSession, [true])),
        if(eq(send(this, jm_getStoreName, []), null), [
            do(send(this, jm_setStoreName, [send(l_propertiesHashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])]))], [])]).

    
jmethod('JcWeblisketSession', i, jm_getId, [],
    [nop,
        ret(send(fld(this, f_session), jm_getId, []))]).

    
jmethod('JcWeblisketSession', i, jm_setPassword, [l_password],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcUserData', 'PASSWORD'), l_password]))]).

    
jmethod('JcWeblisketSession', i, jm_setUserName, [l_userName],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcUserData', 'USERNAME'), l_userName]))]).

    
jmethod('JcWeblisketSession', i, jm_setPaymentMethod, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), l_value]))]).

    
jmethod('JcWeblisketSession', i, jm_setAuthenticated, [],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcWeblisketSessionData', 'AUTHENTICATED'), fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE_STRING)]))]).

    
jmethod('JcWeblisketSession', i, jm_setRole, [l_aRole],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [send(sf('JcUserRoleData', 'NAME'), jm_toString, []), l_aRole]))]).

    
jmethod('JcWeblisketSession', i, jm_setAttempts, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcWeblisketSessionData', 'ATTEMPTS'), l_value]))]).

    
jmethod('JcWeblisketSession', i, jm_setTimeout, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcWeblisketSessionData', 'TIMEOUT'), l_value]))]).

    
jmethod('JcWeblisketSession', i, jm_setStoreName, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_value]))]).

    
jmethod('JcWeblisketSession', i, jm_getWebAppPath, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcGLOBALS2', 'WEBAPPPATH')]))]).

    
jmethod('JcWeblisketSession', i, jm_getUserName, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcUserData', 'USERNAME')]))]).

    
jmethod('JcWeblisketSession', i, jm_getPassword, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcUserData', 'PASSWORD')]))]).

    
jmethod('JcWeblisketSession', i, jm_getPaymentMethod, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])]))]).

    
jmethod('JcWeblisketSession', i, jm_getAuthentication, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcWeblisketSessionData', 'AUTHENTICATED')]))]).

    
jmethod('JcWeblisketSession', i, jm_getAttempts, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcWeblisketSessionData', 'ATTEMPTS')]))]).

    
jmethod('JcWeblisketSession', i, jm_getTimeout, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcWeblisketSessionData', 'TIMEOUT')]))]).

    
jmethod('JcWeblisketSession', i, jm_getStoreName, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcWeblisketSession', i, jm_getRole, [],
    [nop,
        local(l_userRole, send(fld(this, f_session), jm_getAttribute, [send(sf('JcUserRoleData', 'NAME'), jm_toString, [])])),
        if(ne(l_userRole, null), [
            ret(scall('JcUserRoleB', jm_getRole, [send(send(l_userRole, jm_getBasicUserRole, []), jm_getRole, [])]))], [
            ret(null)])]).

    
jmethod('JcWeblisketSession', i, jm_getOrder, [],
    [nop,
        local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(this, jm_getStoreName, [])])),
        local(l_basketName, send(l_storeFrontInterface, jm_getBasketName, [])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_basketName])), [
            local(l_orderInterface, send(fld(this, f_session), jm_getAttribute, [l_basketName])),
            if(eq(l_orderInterface, null), [
                set(l_orderInterface, new('JcOrder', [new('JcBasket', [])]))], []),
            do(send(fld(this, f_session), jm_setAttribute, [l_basketName, l_orderInterface])),
            ret(l_orderInterface)], [
            throw(new('JcException', ["Basket Name Not Found"]))])]).

    
jmethod('JcWeblisketSession', i, jm_setAuthenticated, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcWeblisketSessionData', 'AUTHENTICATED'), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE_STRING)]))]).

    
jmethod('JcWeblisketSession', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_session), jm_removeAttribute, [sf('JcWeblisketSessionData', 'AUTHENTICATED')])),
        do(send(fld(this, f_session), jm_removeAttribute, [sf('JcWeblisketSessionData', 'TIMEOUT')])),
        do(send(fld(this, f_session), jm_removeAttribute, [send(sf('JcUserRoleData', 'NAME'), jm_toString, [])])),
        do(send(fld(this, f_session), jm_removeAttribute, [sf('JcUserData', 'USERNAME')]))]).

    
jmethod('JcWeblisketSession', i, jm_getCreationTime, [],
    [nop,
        ret(send(fld(this, f_session), jm_getCreationTime, []))]).

    
jmethod('JcWeblisketSession', i, jm_getLastAccessedTime, [],
    [nop,
        ret(send(fld(this, f_session), jm_getLastAccessedTime, []))]).

    
jmethod('JcWeblisketSession', i, jm_removeBasket, [],
    [nop,
        local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(this, jm_getStoreName, [])])),
        local(l_basketName, send(l_storeFrontInterface, jm_getBasketName, [])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_basketName])), [
            do(send(fld(this, f_session), jm_removeAttribute, [l_basketName]))], [])]).

