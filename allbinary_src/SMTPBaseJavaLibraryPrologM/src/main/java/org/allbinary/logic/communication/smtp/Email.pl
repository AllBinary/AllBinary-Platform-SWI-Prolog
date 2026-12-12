% Generated Code Do Not Modify

jclass('JcEmail', 'JObject', ['JcEmailInterface'], [f_logUtil = null, f_commonStrings = null, f_msg = null, f_properties = null, f_bs = null, f_isDebug = false], ['DEBUG' = null, 'SMTP_HOST' = null, 'SMTP_PORT' = null, 'SMTP_USER' = null, 'SMTP_RETURN_ADDRESS' = null, 'SMTP_LOCAL_HOST' = null], 'org.allbinary.logic.communication.smtp', class).

jmethod('JcEmail', s, jclinit, [],
    [nop,
        set(sf('JcEmail', 'DEBUG'), "mail.debug"),
        set(sf('JcEmail', 'SMTP_HOST'), "mail.smtp.host"),
        set(sf('JcEmail', 'SMTP_PORT'), "mail.smtp.port"),
        set(sf('JcEmail', 'SMTP_USER'), "mail.smtp.user"),
        set(sf('JcEmail', 'SMTP_RETURN_ADDRESS'), "mail.from"),
        set(sf('JcEmail', 'SMTP_LOCAL_HOST'), "mail.smtp.localhost")]).

    
jmethod('JcEmail', s, jnew, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase],
    [ret(alloc('JcEmail', jinit_JcEmail, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase], false))]).

jmethod('JcEmail', i, jinit_JcEmail, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_isDebug), false),
        do(send(this, jm_init, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase]))]).

    
jmethod('JcEmail', s, jnew, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, l_isDebug],
    [ret(alloc('JcEmail', jinit_JcEmail, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, l_isDebug], false))]).

jmethod('JcEmail', i, jinit_JcEmail, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, l_isDebug],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_isDebug), l_isDebug),
        do(send(this, jm_init, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase]))]).

    
jmethod('JcEmail', i, jm_init, [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase],
    [nop,
        try([
            local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
            local(l_mimeBodyParts, newarr([cond(not(send(l_stringValidationUtil, jm_isEmpty, [l_htmlAttachment])), 2, 1)], null)),
            set(idx(l_mimeBodyParts, 0), new('JcMimeBodyPart', [])),
            do(send(idx(l_mimeBodyParts, 0), jm_setText, [l_textBody])),
            if(not(send(l_stringValidationUtil, jm_isEmpty, [l_htmlAttachment])), [
                local(l_internetHeaders, new('JcInternetHeaders', [])),
                do(send(l_internetHeaders, jm_addHeader, ["Content-Type", "text/html"])),
                if(not(send(l_stringValidationUtil, jm_isEmpty, [l_contentBase])), [
                    do(send(l_internetHeaders, jm_addHeader, ["Content-Base", l_contentBase]))], []),
                set(idx(l_mimeBodyParts, 1), new('JcMimeBodyPart', [l_internetHeaders, send(l_htmlAttachment, jm_getBytes, [])]))], []),
            do(send(this, jm_init, [l_server, null, arr([new('JcInternetAddress', [l_from])]), arr([new('JcInternetAddress', [l_to])]), null, null, l_subject, l_mimeBodyParts]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "emailConstructor", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcEmail', i, jm_init, [l_server, l_authenticator, l_addresses_from, l_addresses_to, l_addresses_cc, l_addresses_bcc, l_subject, l_mimeBodyParts],
    [nop,
        set(fld(this, f_properties), new('JcProperties', [])),
        do(send(fld(this, f_properties), jm_put, [sf('JcEmail', 'SMTP_HOST'), l_server])),
        try([
            local(l_hostName, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_hostName]), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Unable to get HostName so using fake", this, "init()"]))], []),
                do(send(fld(this, f_properties), jm_put, [sf('JcEmail', 'SMTP_LOCAL_HOST'), "FakeHostName"]))], [])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Continuing on Exception: Unable to get HostName", this, "init()", l_e]))], []),
            do(send(fld(this, f_properties), jm_put, [sf('JcEmail', 'SMTP_LOCAL_HOST'), "FakeHostName"]))])], none),
        if(fld(this, f_isDebug), [
            do(send(fld(this, f_properties), jm_put, [sf('JcEmail', 'DEBUG'), "true"]))], []),
        local(l_session, scall('JcSession', jm_getInstance, [fld(this, f_properties), l_authenticator])),
        if(fld(this, f_isDebug), [
            do(send(l_session, jm_setDebug, [true])),
            set(fld(this, f_bs), new('JcByteArrayOutputStream', [])),
            local(l_printStream, new('JcPrintStream', [fld(this, f_bs)])),
            do(send(l_session, jm_setDebugOut, [l_printStream]))], []),
        set(fld(this, f_msg), new('JcMimeMessage', [l_session])),
        do(send(fld(this, f_msg), jm_addFrom, [l_addresses_from])),
        do(send(fld(this, f_msg), jm_setRecipients, [fld(sf('JcMessage', 'RecipientType'), f_TO), l_addresses_to])),
        do(send(fld(this, f_msg), jm_setRecipients, [fld(sf('JcMessage', 'RecipientType'), f_CC), l_addresses_cc])),
        do(send(fld(this, f_msg), jm_setRecipients, [fld(sf('JcMessage', 'RecipientType'), f_BCC), l_addresses_bcc])),
        do(send(fld(this, f_msg), jm_setSubject, [l_subject])),
        local(l_mimeMultipart, new('JcMimeMultipart', [])),
        for([local(l_i, 0)], cmp(lt, l_i, alen(l_mimeBodyParts)), [do(pre(l_i, i, 1))], [
            do(send(l_mimeMultipart, jm_addBodyPart, [idx(l_mimeBodyParts, l_i)]))]),
        do(send(fld(this, f_msg), jm_setContent, [l_mimeMultipart]))]).

    
jmethod('JcEmail', i, jm_getMimeMessage, [],
    [nop,
        ret(fld(this, f_msg))]).

    
jmethod('JcEmail', i, jm_getDebugInfo, [],
    [nop,
        if(fld(this, f_isDebug), [
            ret(cat(str("More Logging Before This To Standard Out: "), str(rt(newString, [send(fld(this, f_bs), jm_toString, [])]))))], [
            ret("Debugging Is Off")])]).

    
jmethod('JcEmail', i, jm_log, [],
    [nop,
        ret(cat(str(jesc("\\nHashMap: ")), str(send(send(this, jm_toHashMap, []), jm_toString, []))))]).

    
jmethod('JcEmail', i, jm_toHashMap, [],
    [nop,
        try([
            local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
            do(send(l_hashMap, jm_put, [sf('JcEmailData', 'SERVER'), send(fld(this, f_properties), jm_get, [sf('JcEmail', 'SMTP_HOST')])])),
            local(l_addresses, send(fld(this, f_msg), jm_getFrom, [])),
            if(ne(l_addresses, null), [
                for([local(l_index, 0)], cmp(lt, l_index, alen(l_addresses)), [do(pre(l_index, i, 1))], [
                    do(send(l_hashMap, jm_put, [sf('JcEmailData', 'FROM'), send(idx(l_addresses, l_index), jm_toString, [])]))])], []),
            set(l_addresses, send(fld(this, f_msg), jm_getRecipients, [fld(sf('JcMessage', 'RecipientType'), f_TO)])),
            if(ne(l_addresses, null), [
                for([local(l_index, 0)], cmp(lt, l_index, alen(l_addresses)), [do(pre(l_index, i, 1))], [
                    do(send(l_hashMap, jm_put, [sf('JcEmailData', 'TO'), send(idx(l_addresses, l_index), jm_toString, [])]))])], []),
            set(l_addresses, send(fld(this, f_msg), jm_getRecipients, [fld(sf('JcMessage', 'RecipientType'), f_CC)])),
            if(ne(l_addresses, null), [
                for([local(l_index, 0)], cmp(lt, l_index, alen(l_addresses)), [do(pre(l_index, i, 1))], [
                    do(send(l_hashMap, jm_put, [sf('JcEmailData', 'CC'), send(idx(l_addresses, l_index), jm_toString, [])]))])], []),
            set(l_addresses, send(fld(this, f_msg), jm_getRecipients, [fld(sf('JcMessage', 'RecipientType'), f_BCC)])),
            if(ne(l_addresses, null), [
                for([local(l_index, 0)], cmp(lt, l_index, alen(l_addresses)), [do(pre(l_index, i, 1))], [
                    do(send(l_hashMap, jm_put, [sf('JcEmailData', 'BCC'), send(idx(l_addresses, l_index), jm_toString, [])]))])], []),
            do(send(l_hashMap, jm_put, [sf('JcEmailData', 'SUBJECT'), send(fld(this, f_msg), jm_getSubject, [])])),
            local(l_mimeMultipart, send(fld(this, f_msg), jm_getContent, [])),
            if(ne(l_mimeMultipart, null), [
                for([local(l_index, 0)], cmp(lt, l_index, send(l_mimeMultipart, jm_getCount, [])), [do(pre(l_index, i, 1))], [
                    local(l_content, send(send(l_mimeMultipart, jm_getBodyPart, [l_index]), jm_getContent, [])),
                    do(send(l_hashMap, jm_put, [sf('JcEmailData', 'CONTENT'), l_content]))])], []),
            ret(l_hashMap)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toHashMap()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcEmail', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcEmailData', 'NAME'), send(this, jm_toHashMap, [])])),
        ret(l_node)]).

    
jmethod('JcEmail', i, jm_toXmlDoc, [],
    [nop,
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

