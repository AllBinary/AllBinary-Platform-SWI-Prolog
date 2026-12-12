% Generated Code Do Not Modify

jclass('JcBasicWeblisketSession', 'JObject', [], [f_session = null, f_pageContext = null], [], 'org.allbinary.logic.communication.http.request.session', class).

jmethod('JcBasicWeblisketSession', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicWeblisketSession', s, jnew, [l_pageContext],
    [ret(alloc('JcBasicWeblisketSession', jinit_JcBasicWeblisketSession, [l_pageContext], false))]).

jmethod('JcBasicWeblisketSession', i, jinit_JcBasicWeblisketSession, [l_pageContext],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_pageContext), l_pageContext),
        local(l_request, send(l_pageContext, jm_getRequest, [])),
        set(fld(this, f_session), send(l_request, jm_getSession, [true]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setRole, [l_aRole],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [send(sf('JcBasicUserRoleData', 'NAME'), jm_toString, []), l_aRole]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getRole, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [send(sf('JcBasicUserRoleData', 'NAME'), jm_toString, [])]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setPassword, [l_password],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcUserData', 'PASSWORD'), l_password]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setUserName, [l_userName],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcUserData', 'USERNAME'), l_userName]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setPaymentMethod, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), l_value]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setAuthenticated, [],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcWeblisketSessionData', 'AUTHENTICATED'), fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE_STRING)]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setAttempts, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcWeblisketSessionData', 'ATTEMPTS'), l_value]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setTimeout, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcWeblisketSessionData', 'TIMEOUT'), l_value]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setStoreName, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_value]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getWebAppPath, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcGLOBALS2', 'WEBAPPPATH')]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getUserName, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcUserData', 'USERNAME')]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getPassword, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcUserData', 'PASSWORD')]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getPaymentMethod, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getAuthentication, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcWeblisketSessionData', 'AUTHENTICATED')]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getAttempts, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcWeblisketSessionData', 'ATTEMPTS')]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getTimeout, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [sf('JcWeblisketSessionData', 'TIMEOUT')]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getStoreName, [],
    [nop,
        ret(send(fld(this, f_session), jm_getAttribute, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_setAuthenticated, [l_value],
    [nop,
        do(send(fld(this, f_session), jm_setAttribute, [sf('JcWeblisketSessionData', 'AUTHENTICATED'), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE_STRING)]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_session), jm_removeAttribute, [sf('JcWeblisketSessionData', 'AUTHENTICATED')])),
        do(send(fld(this, f_session), jm_removeAttribute, [sf('JcWeblisketSessionData', 'TIMEOUT')])),
        do(send(fld(this, f_session), jm_removeAttribute, [send(sf('JcBasicUserRoleData', 'NAME'), jm_toString, [])])),
        do(send(fld(this, f_session), jm_removeAttribute, [sf('JcUserData', 'USERNAME')]))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getCreationTime, [],
    [nop,
        ret(send(fld(this, f_session), jm_getCreationTime, []))]).

    
jmethod('JcBasicWeblisketSession', i, jm_getLastAccessedTime, [],
    [nop,
        local(l_lastAccessedTime, send(fld(this, f_session), jm_getLastAccessedTime, [])),
        ret(l_lastAccessedTime)]).

