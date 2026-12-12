% Generated Code Do Not Modify

jclass('JcHelperTag', 'JcPropertiesTag', [], [f_logUtil_HelperTag = null, f_tagHelperFactoryInterface = null, f_anyType = null], [], 'tags', class).

jmethod('JcHelperTag', s, jclinit, [],
    [nop,
        do(scall('JcPropertiesTag', jclinit, []))]).

    
jmethod('JcHelperTag', s, jnew, [l_tagHelperFactoryInterface],
    [ret(alloc('JcHelperTag', jinit_JcHelperTag, [l_tagHelperFactoryInterface], false))]).

jmethod('JcHelperTag', i, jinit_JcHelperTag, [l_tagHelperFactoryInterface],
    [nop,
        do(nv(this, 'JcPropertiesTag', jinit_JcPropertiesTag, [])),
        set(fld(this, f_logUtil_HelperTag), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_HelperTag), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
        set(fld(this, f_tagHelperFactoryInterface), l_tagHelperFactoryInterface)]).

    
jmethod('JcHelperTag', i, jm_setHelper, [],
    [nop,
        if(eq(fld(this, f_anyType), null), [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
                do(send(fld(this, f_logUtil_HelperTag), jm_putF, [cat(str(jesc("Creating TagHelper with: \\n")), str(send(send(this, jm_getPropertiesHashMap, []), jm_toString, []))), this, "doStartTag"]))], []),
            set(fld(this, f_anyType), send(fld(this, f_tagHelperFactoryInterface), jm_getInstance, [send(this, jm_getPropertiesHashMap, []), fld(this, f_pageContext)]))], [])]).

    
jmethod('JcHelperTag', i, jm_getHelper, [],
    [nop,
        ret(fld(this, f_anyType))]).

    
jmethod('JcHelperTag', i, jm_doEndTag, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_JSPTAG)]), [
            do(send(fld(this, f_logUtil_HelperTag), jm_putF, ["Tag Ended", this, "doEndTag"]))], []),
        set(fld(this, f_anyType), null),
        ret(sup(this, 'JcPropertiesTag', jm_doEndTag, []))]).

