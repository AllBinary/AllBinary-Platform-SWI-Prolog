% Generated Code Do Not Modify

jclass('JcPaymentIdGenerator', 'JcUniqueIdGenerator', [], [f_IDFILE = null], [], 'org.allbinary.data.generator', class).

jmethod('JcPaymentIdGenerator', s, jclinit, [],
    [nop,
        do(scall('JcUniqueIdGenerator', jclinit, []))]).

    
jmethod('JcPaymentIdGenerator', s, jnew, [],
    [ret(alloc('JcPaymentIdGenerator', jinit_JcPaymentIdGenerator, [], false))]).

jmethod('JcPaymentIdGenerator', i, jinit_JcPaymentIdGenerator, [],
    [nop,
        do(nv(this, 'JcUniqueIdGenerator', jinit_JcUniqueIdGenerator, [])),
        set(fld(this, f_IDFILE), "paymentId"),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IDFILE)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUniqueIdGenerator', 'EXT')])),
        do(sup(this, 'JcUniqueIdGenerator', jm_setFile, [send(l_stringBuffer, jm_toString, []), fld(this, f_IDFILE)]))]).

