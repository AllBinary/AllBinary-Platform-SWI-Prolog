% Generated Code Do Not Modify

jclass('JcBasicGenerator', 'JcTransformInfoObjectConfigGenerator', [], [f_logUtil = null], [], 'org.allbinary.logic.visual.transform.info.objectConfig.generator', class).

jmethod('JcBasicGenerator', s, jclinit, [],
    [nop,
        do(scall('JcTransformInfoObjectConfigGenerator', jclinit, []))]).

    
jmethod('JcBasicGenerator', s, jnew, [],
    [ret(alloc('JcBasicGenerator', jinit_JcBasicGenerator, [], false))]).

jmethod('JcBasicGenerator', i, jinit_JcBasicGenerator, [],
    [nop,
        do(nv(this, 'JcTransformInfoObjectConfigGenerator', jinit_JcTransformInfoObjectConfigGenerator, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicGenerator', i, jm_process, [l_input],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["Processing", this, fld(fld(this, f_commonStrings), f_PROCESS)]))], []),
        ret(l_input)]).

