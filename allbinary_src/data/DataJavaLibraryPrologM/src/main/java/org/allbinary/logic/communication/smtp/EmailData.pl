% Generated Code Do Not Modify

jclass('JcEmailData', 'JObject', [], [], ['SERVER' = null, 'NAME' = null, 'FROM' = null, 'TO' = null, 'CC' = null, 'BCC' = null, 'SUBJECT' = null, 'CONTENT' = null], 'org.allbinary.logic.communication.smtp', class).

jmethod('JcEmailData', s, jclinit, [],
    [nop,
        set(sf('JcEmailData', 'SERVER'), "EMAIL_SERVER"),
        set(sf('JcEmailData', 'NAME'), "EMAIL_NAME"),
        set(sf('JcEmailData', 'FROM'), "EMAIL_FROM"),
        set(sf('JcEmailData', 'TO'), "EMAIL_TO"),
        set(sf('JcEmailData', 'CC'), "EMAIL_CC"),
        set(sf('JcEmailData', 'BCC'), "EMAIL_BCC"),
        set(sf('JcEmailData', 'SUBJECT'), "EMAIL_SUBJECT"),
        set(sf('JcEmailData', 'CONTENT'), "EMAIL_CONTENT")]).

    
jmethod('JcEmailData', s, jnew, [],
    [ret(alloc('JcEmailData', jinit_JcEmailData, [], false))]).

jmethod('JcEmailData', i, jinit_JcEmailData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

