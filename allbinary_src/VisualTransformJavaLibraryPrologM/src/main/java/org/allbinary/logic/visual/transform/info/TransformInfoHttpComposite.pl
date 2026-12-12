% Generated Code Do Not Modify

jclass('JcTransformInfoHttpComposite', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_transformInfoInterface = null], [], 'org.allbinary.logic.visual.transform.info', class).

jmethod('JcTransformInfoHttpComposite', s, jclinit, [],
    [nop]).

    
jmethod('JcTransformInfoHttpComposite', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcTransformInfoHttpComposite', jinit_JcTransformInfoHttpComposite, [l_transformInfoInterface], false))]).

jmethod('JcTransformInfoHttpComposite', i, jinit_JcTransformInfoHttpComposite, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(l_transformInfoInterface, jm_getName, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface)]).

    
jmethod('JcTransformInfoHttpComposite', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(fld(this, f_transformInfoInterface))]).

    
jmethod('JcTransformInfoHttpComposite', i, jm_getWeblisketSession, [],
    [nop,
        ret(new('JcWeblisketSession', [send(this, jm_getPropertiesHashMap, []), send(this, jm_getPageContext, [])]))]).

    
jmethod('JcTransformInfoHttpComposite', i, jm_getPageContext, [],
    [nop,
        ret(send(fld(this, f_transformInfoInterface), jm_getPageContext, []))]).

    
jmethod('JcTransformInfoHttpComposite', i, jm_getPropertiesHashMap, [],
    [nop,
        ret(send(fld(this, f_transformInfoInterface), jm_getPropertiesHashMap, []))]).

