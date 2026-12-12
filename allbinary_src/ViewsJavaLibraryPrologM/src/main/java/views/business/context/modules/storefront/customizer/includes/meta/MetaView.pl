% Generated Code Do Not Modify

jclass('JcMetaView', 'JcHttpStoreComponentView', ['JcDomNodeInterface'], [f_logUtil_MetaView = null, f_metasValidation = null], [], 'views.business.context.modules.storefront.customizer.includes.meta', class).

jmethod('JcMetaView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcMetaView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcMetaView', jinit_JcMetaView, [l_transformInfoInterface], false))]).

jmethod('JcMetaView', i, jinit_JcMetaView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_MetaView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_metasValidation), new('JcMetasValidation', [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])]))]).

    
jmethod('JcMetaView', i, jm_addDomNodeInterfaces, [],
    [nop,
        do(send(this, jm_addDomNodeInterface, [fld(this, f_metasValidation)]))]).

    
jmethod('JcMetaView', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            ret(send(fld(this, f_metasValidation), jm_toXmlNode, [l_document]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_XSLLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil_MetaView), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "toXmlNode", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcMetaView', i, jm_view, [],
    [nop,
        try([
            do(send(this, jm_addDomNodeInterfaces, [])),
            ret(sup(this, 'JcHttpStoreComponentView', jm_view, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_MetaView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

