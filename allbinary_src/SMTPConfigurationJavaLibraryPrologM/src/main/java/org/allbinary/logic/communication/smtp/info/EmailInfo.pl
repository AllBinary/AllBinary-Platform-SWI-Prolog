% Generated Code Do Not Modify

jclass('JcEmailInfo', 'JObject', [], [f_logUtil = null, f_basicEmailInfo = null, f_htmlAttachment = null, f_contentBase = null], [], 'org.allbinary.logic.communication.smtp.info', class).

jmethod('JcEmailInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcEmailInfo', s, jnew, [l_basicEmailInfo],
    [ret(alloc('JcEmailInfo', jinit_JcEmailInfo, [l_basicEmailInfo], false))]).

jmethod('JcEmailInfo', i, jinit_JcEmailInfo, [l_basicEmailInfo],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_CONSTRUCTOR)]))], []),
        do(send(this, jm_init, [l_basicEmailInfo, null, null]))]).

    
jmethod('JcEmailInfo', s, jnew, [l_basicEmailInfo, l_htmlAttachment, l_contentBase],
    [ret(alloc('JcEmailInfo', jinit_JcEmailInfo, [l_basicEmailInfo, l_htmlAttachment, l_contentBase], false))]).

jmethod('JcEmailInfo', i, jinit_JcEmailInfo, [l_basicEmailInfo, l_htmlAttachment, l_contentBase],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_CONSTRUCTOR)]))], []),
        do(send(this, jm_init, [l_basicEmailInfo, null, null]))]).

    
jmethod('JcEmailInfo', i, jm_init, [l_basicEmailInfo, l_htmlAttachment, l_contentBase],
    [nop,
        set(fld(this, f_basicEmailInfo), l_basicEmailInfo),
        set(fld(this, f_htmlAttachment), l_htmlAttachment),
        set(fld(this, f_contentBase), l_contentBase)]).

    
jmethod('JcEmailInfo', i, jm_getBasicEmailInfo, [],
    [nop,
        ret(fld(this, f_basicEmailInfo))]).

    
jmethod('JcEmailInfo', i, jm_getHtmlAttachment, [],
    [nop,
        ret(fld(this, f_htmlAttachment))]).

    
jmethod('JcEmailInfo', i, jm_getContentBase, [],
    [nop,
        ret(fld(this, f_contentBase))]).

    
jmethod('JcEmailInfo', i, jm_toString, [],
    [nop,
        ret(cat(str(jesc("Email Info: \\n ")), str(send(send(this, jm_getBasicEmailInfo, []), jm_toString, []))))]).

