% Generated Code Do Not Modify

jclass('JcOrderIdGenerator', 'JcUniqueIdGenerator', [], [f_IDFILE = null], [], 'org.allbinary.data.generator', class).

jmethod('JcOrderIdGenerator', s, jclinit, [],
    [nop,
        do(scall('JcUniqueIdGenerator', jclinit, []))]).

    
jmethod('JcOrderIdGenerator', s, jnew, [],
    [ret(alloc('JcOrderIdGenerator', jinit_JcOrderIdGenerator, [], false))]).

jmethod('JcOrderIdGenerator', i, jinit_JcOrderIdGenerator, [],
    [nop,
        do(nv(this, 'JcUniqueIdGenerator', jinit_JcUniqueIdGenerator, [])),
        set(fld(this, f_IDFILE), "orderId"),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IDFILE)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUniqueIdGenerator', 'EXT')])),
        do(sup(this, 'JcUniqueIdGenerator', jm_setFile, [send(l_stringBuffer, jm_toString, []), fld(this, f_IDFILE)]))]).

