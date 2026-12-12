% Generated Code Do Not Modify

jclass('JcWeblisketSessionData', 'JObject', [], [], ['INVALIDATESESSION' = null, 'ATTEMPTS' = null, 'TIMEOUT' = null, 'REMOVABLEUSERNAME' = null, 'REMOVABLEPASSWORD' = null, 'REMOVABLENEWPASSWORD' = null, 'REMOVABLEREENTERNEWPASSWORD' = null, 'AUTHENTICATED' = null], 'org.allbinary.logic.communication.http.request.session', class).

jmethod('JcWeblisketSessionData', s, jclinit, [],
    [nop,
        set(sf('JcWeblisketSessionData', 'INVALIDATESESSION'), "SESSION_INVALIDATE_SESSION"),
        set(sf('JcWeblisketSessionData', 'ATTEMPTS'), "SESSION_ATTEMPTS"),
        set(sf('JcWeblisketSessionData', 'TIMEOUT'), "SESSION_TIMEOUT"),
        set(sf('JcWeblisketSessionData', 'REMOVABLEUSERNAME'), "SESSION_REMOVABLE_USER_NAME"),
        set(sf('JcWeblisketSessionData', 'REMOVABLEPASSWORD'), "SESSION_REMOVABLE_PASSWORD"),
        set(sf('JcWeblisketSessionData', 'REMOVABLENEWPASSWORD'), "SESSION_REMOVABLE_NEW_PASSWORD"),
        set(sf('JcWeblisketSessionData', 'REMOVABLEREENTERNEWPASSWORD'), "SESSION_REMOVABLE_REENTER_NEW_PASSWORD"),
        set(sf('JcWeblisketSessionData', 'AUTHENTICATED'), "SESSION_AUTHENTICATED")]).

    
jmethod('JcWeblisketSessionData', s, jnew, [],
    [ret(alloc('JcWeblisketSessionData', jinit_JcWeblisketSessionData, [], false))]).

jmethod('JcWeblisketSessionData', i, jinit_JcWeblisketSessionData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

