% Generated Code Do Not Modify

jclass('JcProductIdGenerator', 'JcUniqueIdGenerator', [], [f_IDFILE = null], [], 'org.allbinary.data.generator', class).

jmethod('JcProductIdGenerator', s, jclinit, [],
    [nop,
        do(scall('JcUniqueIdGenerator', jclinit, []))]).

    
jmethod('JcProductIdGenerator', s, jnew, [],
    [ret(alloc('JcProductIdGenerator', jinit_JcProductIdGenerator, [], false))]).

jmethod('JcProductIdGenerator', i, jinit_JcProductIdGenerator, [],
    [nop,
        do(nv(this, 'JcUniqueIdGenerator', jinit_JcUniqueIdGenerator, [])),
        set(fld(this, f_IDFILE), "productId"),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_IDFILE)])),
        do(send(l_stringBuffer, jm_append, [sf('JcUniqueIdGenerator', 'EXT')])),
        do(sup(this, 'JcUniqueIdGenerator', jm_setFile, [send(l_stringBuffer, jm_toString, []), fld(this, f_IDFILE)]))]).

