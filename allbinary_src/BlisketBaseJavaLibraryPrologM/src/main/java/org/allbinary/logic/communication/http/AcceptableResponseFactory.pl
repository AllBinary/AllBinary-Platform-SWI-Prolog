% Generated Code Do Not Modify

jclass('JcAcceptableResponseFactory', 'JObject', [], [f_HTML = null, f_WML = null, f_VXML = null], ['instance' = null], 'org.allbinary.logic.communication.http', class).

jmethod('JcAcceptableResponseFactory', s, jclinit, [],
    [nop,
        set(sf('JcAcceptableResponseFactory', 'instance'), new('JcAcceptableResponseFactory', []))]).

jmethod('JcAcceptableResponseFactory', s, jnew, [],
    [ret(alloc('JcAcceptableResponseFactory', jinit_JcAcceptableResponseFactory, [], false))]).

jmethod('JcAcceptableResponseFactory', i, jinit_JcAcceptableResponseFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_HTML), new('JcAcceptableResponse', ["text/html", "html", 0])),
        set(fld(this, f_WML), new('JcAcceptableResponse', ["text/wml", "wml", 1])),
        set(fld(this, f_VXML), new('JcAcceptableResponse', ["text/vxml", "vxml", 2]))]).

    
jmethod('JcAcceptableResponseFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAcceptableResponseFactory', 'instance'))]).

