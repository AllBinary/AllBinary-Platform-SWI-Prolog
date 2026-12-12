% Generated Code Do Not Modify

jclass('JcRequestData', 'JObject', [], [], ['REQUEST' = null, 'PARAMETER' = null, 'VIEWS' = null, 'VISITORS' = null], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcRequestData', s, jclinit, [],
    [nop,
        set(sf('JcRequestData', 'REQUEST'), "REQUESTDATA_REQUEST"),
        set(sf('JcRequestData', 'PARAMETER'), "REQUESTDATA_PARAMETER"),
        set(sf('JcRequestData', 'VIEWS'), "REQUESTDATA_VIEWS"),
        set(sf('JcRequestData', 'VISITORS'), "REQUESTDATA_VISITORS")]).

    
jmethod('JcRequestData', s, jnew, [],
    [ret(alloc('JcRequestData', jinit_JcRequestData, [], false))]).

jmethod('JcRequestData', i, jinit_JcRequestData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

