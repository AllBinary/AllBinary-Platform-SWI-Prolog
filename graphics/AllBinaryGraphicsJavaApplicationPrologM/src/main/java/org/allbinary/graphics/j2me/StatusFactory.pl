% Generated Code Do Not Modify

jclass('JcStatusFactory', 'JObject', [], [f_logUtil = null, f_SETSTATUS = null, f_STATUS_LABEL = null], ['instance' = null], 'org.allbinary.graphics.j2me', class).

jmethod('JcStatusFactory', s, jclinit, [],
    [nop,
        set(sf('JcStatusFactory', 'instance'), new('JcStatusFactory', []))]).

jmethod('JcStatusFactory', s, jnew, [],
    [ret(alloc('JcStatusFactory', jinit_JcStatusFactory, [], false))]).

jmethod('JcStatusFactory', i, jinit_JcStatusFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_SETSTATUS), "setStatus"),
        set(fld(this, f_STATUS_LABEL), "Status: ")]).

    
jmethod('JcStatusFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStatusFactory', 'instance'))]).

    
jmethod('JcStatusFactory', i, jm_setStatusNoLog, [l_status],
    [nop,
        do(send(sf('JcMyFrame', 'statusJLabel'), jm_setText, [l_status]))]).

    
jmethod('JcStatusFactory', i, jm_setStatus, [l_status],
    [nop,
        do(send(this, jm_setStatusNoLog, [l_status])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(this, f_STATUS_LABEL)), str(l_status)), this, fld(this, f_SETSTATUS)]))]).

