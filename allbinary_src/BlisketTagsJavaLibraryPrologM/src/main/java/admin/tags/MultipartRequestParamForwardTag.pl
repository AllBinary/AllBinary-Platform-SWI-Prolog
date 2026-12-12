% Generated Code Do Not Modify

jclass('JcMultipartRequestParamForwardTag', 'JcCustomTagSupport', [], [f_page = null, f_command = null, f_paramVector = null], [], 'admin.tags', class).

jmethod('JcMultipartRequestParamForwardTag', s, jclinit, [],
    [nop,
        do(scall('JcCustomTagSupport', jclinit, []))]).

jmethod('JcMultipartRequestParamForwardTag', s, jnew, [],
    [ret(alloc('JcMultipartRequestParamForwardTag', jinit_JcMultipartRequestParamForwardTag, [], false))]).

jmethod('JcMultipartRequestParamForwardTag', i, jinit_JcMultipartRequestParamForwardTag, [],
    [do(nv(this, 'JcCustomTagSupport', jinit_JcCustomTagSupport, []))]).

    
jmethod('JcMultipartRequestParamForwardTag', i, jm_setPage, [l_page],
    [nop,
        set(fld(this, f_page), l_page)]).

    
jmethod('JcMultipartRequestParamForwardTag', i, jm_setCommand, [l_command],
    [nop,
        set(fld(this, f_command), l_command)]).

    
jmethod('JcMultipartRequestParamForwardTag', i, jm_setParamVector, [l_paramVector],
    [nop,
        set(fld(this, f_paramVector), l_paramVector)]).

    
jmethod('JcMultipartRequestParamForwardTag', i, jm_doStartTag, [],
    [nop,
        try([
            local(l_parentTag, send(this, jm_getParent, [])),
            do(send(scall('JcParentInventoryTagHelper', jm_getInstance, []), jm_isValid, [this, l_parentTag])),
            local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_hashMap, jm_put, [sf('JcAbTagData', 'PARENT'), l_parentTag])),
            local(l_multipartRequestParamForwardHelper, new('JcMultipartRequestParamForwardHelper', [l_parentTag, fld(this, f_page), fld(this, f_command), fld(this, f_paramVector), fld(this, f_pageContext)])),
            do(send(l_multipartRequestParamForwardHelper, jm_forward, [])),
            ret(sf('JcTag', 'SKIP_BODY'))], [c(['JcLicensingException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagLicensingRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTag', 'SKIP_BODY'))]), c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTag', 'SKIP_BODY'))])], none)]).

