% Generated Code Do Not Modify

jclass('JcUserTag', 'JcTableTag', [], [f_role = null, f_enable = null], [], 'admin.tags', class).

jmethod('JcUserTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcUserTag', s, jnew, [],
    [ret(alloc('JcUserTag', jinit_JcUserTag, [], false))]).

jmethod('JcUserTag', i, jinit_JcUserTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcUserHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcUserHelperFactory', [])]))]).

    
jmethod('JcUserTag', i, jm_setRole, [l_value],
    [nop,
        set(fld(this, f_role), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [sf('JcUserRoleData', 'NAME'), fld(this, f_role)]))]).

    
jmethod('JcUserTag', i, jm_setEnable, [l_value],
    [nop,
        set(fld(this, f_enable), l_value),
        do(send(send(this, jm_getPropertiesHashMap, []), jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE), fld(this, f_enable)]))]).

    
jmethod('JcUserTag', i, jm_doStartTag, [],
    [nop,
        try([
            if(send(this, jm_isEnabled, []), [
                ret(sup(this, 'JcTableTag', jm_doStartTag, []))], []),
            ret(sf('JcTableTag', 'SKIP_BODY'))], [c(['JcException'], l_e, [
            do(scall('JcAbResponseHandler', jm_sendJspTagRedirect, [fld(this, f_pageContext), l_e])),
            ret(sf('JcTableTag', 'SKIP_BODY'))])], none)]).

