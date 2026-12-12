% Generated Code Do Not Modify

jclass('JcServletStrings', 'JObject', [], [f_DOPOST = null, f_DOGET = null, f_REQUEST_EXCEPTION = null], ['instance' = null], 'org.allbinary.logic.string', class).

jmethod('JcServletStrings', s, jclinit, [],
    [nop,
        set(sf('JcServletStrings', 'instance'), new('JcServletStrings', []))]).

jmethod('JcServletStrings', s, jnew, [],
    [ret(alloc('JcServletStrings', jinit_JcServletStrings, [], false))]).

jmethod('JcServletStrings', i, jinit_JcServletStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DOPOST), "doPost"),
        set(fld(this, f_DOGET), "doGet"),
        set(fld(this, f_REQUEST_EXCEPTION), "Request Failed")]).

    
jmethod('JcServletStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcServletStrings', 'instance'))]).

