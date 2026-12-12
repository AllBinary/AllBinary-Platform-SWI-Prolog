% Generated Code Do Not Modify

jclass('JcAbeHttpRequestInfoData', 'JObject', [], [f_HTTP_USER_AGENT = null, f_REMOTE_ADDRESS = null, f_REMOTE_HOST = null, f_REMOTE_HOST_BY_ADDRESS = null, f_REMOTE_PORT = null, f_REQUEST_FILE_PATH = null], ['instance' = null], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcAbeHttpRequestInfoData', s, jclinit, [],
    [nop,
        set(sf('JcAbeHttpRequestInfoData', 'instance'), new('JcAbeHttpRequestInfoData', []))]).

    
jmethod('JcAbeHttpRequestInfoData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbeHttpRequestInfoData', 'instance'))]).

    
jmethod('JcAbeHttpRequestInfoData', s, jnew, [],
    [ret(alloc('JcAbeHttpRequestInfoData', jinit_JcAbeHttpRequestInfoData, [], false))]).

jmethod('JcAbeHttpRequestInfoData', i, jinit_JcAbeHttpRequestInfoData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_HTTP_USER_AGENT), "HTTP_USER_AGENT"),
        set(fld(this, f_REMOTE_ADDRESS), "REMOTE_ADDRESS"),
        set(fld(this, f_REMOTE_HOST), "REMOTE_HOST"),
        set(fld(this, f_REMOTE_HOST_BY_ADDRESS), "REMOTE_HOST_BY_ADDRESS"),
        set(fld(this, f_REMOTE_PORT), "REMOTE_PORT"),
        set(fld(this, f_REQUEST_FILE_PATH), "REQUEST_FILE_PATH")]).

