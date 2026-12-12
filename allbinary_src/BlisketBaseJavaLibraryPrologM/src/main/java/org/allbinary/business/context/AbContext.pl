% Generated Code Do Not Modify

jclass('JcAbContext', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_propertiesHashMap = null, f_pageContext = null], [], 'org.allbinary.business.context', class).

jmethod('JcAbContext', s, jclinit, [],
    [nop]).

    
jmethod('JcAbContext', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcAbContext', jinit_JcAbContext, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcAbContext', i, jinit_JcAbContext, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Properties HashMap: "), str(send(l_propertiesHashMap, jm_toString, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        set(fld(this, f_propertiesHashMap), l_propertiesHashMap),
        set(fld(this, f_pageContext), l_pageContext)]).

    
jmethod('JcAbContext', i, jm_getWeblisketSession, [],
    [nop,
        ret(new('JcWeblisketSession', [fld(this, f_propertiesHashMap), fld(this, f_pageContext)]))]).

    
jmethod('JcAbContext', i, jm_getPageContext, [],
    [nop,
        ret(fld(this, f_pageContext))]).

    
jmethod('JcAbContext', i, jm_getPropertiesHashMap, [],
    [nop,
        ret(fld(this, f_propertiesHashMap))]).

