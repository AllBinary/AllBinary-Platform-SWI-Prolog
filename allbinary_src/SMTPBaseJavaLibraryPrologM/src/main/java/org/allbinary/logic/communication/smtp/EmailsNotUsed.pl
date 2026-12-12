% Generated Code Do Not Modify

jclass('JcEmailsNotUsed', 'JObject', ['JcDomNodeInterface'], [f_logUtil = null, f_commonStrings = null, f_emailInfoVector = null], [], 'org.allbinary.logic.communication.smtp', class).

jmethod('JcEmailsNotUsed', s, jclinit, [],
    [nop]).

    
jmethod('JcEmailsNotUsed', s, jnew, [],
    [ret(alloc('JcEmailsNotUsed', jinit_JcEmailsNotUsed, [], false))]).

jmethod('JcEmailsNotUsed', i, jinit_JcEmailsNotUsed, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_emailInfoVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcEmailsNotUsed', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENT)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "toXmlNode"]))], []),
            local(l_node, send(l_document, jm_createElement, [sf('JcEmailData', 'NAME')])),
            local(l_size, send(fld(this, f_emailInfoVector), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_email, send(fld(this, f_emailInfoVector), jm_get, [l_index])),
                local(l_emailNode, send(l_email, jm_toXmlNode, [l_document])),
                if(ne(l_emailNode, null), [
                    do(send(l_node, jm_appendChild, [l_emailNode]))], [])]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_PAYMENT)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, "toXmlNode()"]))], []),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode()", l_e]))], []),
            local(l_error, "Error Processing Order.  Please contact us if error persists.<p/>"),
            ret(scall('JcBasicErrorNodeUtil', jm_get, [l_document, l_error]))])], none)]).

