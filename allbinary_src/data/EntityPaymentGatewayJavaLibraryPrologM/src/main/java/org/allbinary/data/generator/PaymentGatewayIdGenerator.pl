% Generated Code Do Not Modify

jclass('JcPaymentGatewayIdGenerator', 'JcUniqueIdGenerator', [], [f_IDFILE = null], [], 'org.allbinary.data.generator', class).

jmethod('JcPaymentGatewayIdGenerator', s, jclinit, [],
    [nop,
        do(scall('JcUniqueIdGenerator', jclinit, []))]).

    
jmethod('JcPaymentGatewayIdGenerator', s, jnew, [],
    [ret(alloc('JcPaymentGatewayIdGenerator', jinit_JcPaymentGatewayIdGenerator, [], false))]).

jmethod('JcPaymentGatewayIdGenerator', i, jinit_JcPaymentGatewayIdGenerator, [],
    [nop,
        do(nv(this, 'JcUniqueIdGenerator', jinit_JcUniqueIdGenerator, [])),
        set(fld(this, f_IDFILE), "paymentgatewayId"),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IDFILE)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUniqueIdGenerator', 'EXT')])),
        do(sup(this, 'JcUniqueIdGenerator', jm_setFile, [send(l_stringBuffer, jm_toString, []), fld(this, f_IDFILE)]))]).

