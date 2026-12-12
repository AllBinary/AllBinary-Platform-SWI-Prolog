% Generated Code Do Not Modify

jclass('JcAbEmail', 'JObject', ['JcEmailInterface'], [f_email = null], [], 'org.allbinary.logic.communication.smtp', class).

jmethod('JcAbEmail', s, jclinit, [],
    [nop]).

    
jmethod('JcAbEmail', s, jnew, [l_server, l_from, l_to, l_subject, l_textBody, l_htmlAttachment, l_contentBase],
    [ret(alloc('JcAbEmail', jinit_JcAbEmail, [l_server, l_from, l_to, l_subject, l_textBody, l_htmlAttachment, l_contentBase], false))]).

jmethod('JcAbEmail', i, jinit_JcAbEmail, [l_server, l_from, l_to, l_subject, l_textBody, l_htmlAttachment, l_contentBase],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
            set(fld(this, f_email), new('JcEmail', [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase, true]))], [
            set(fld(this, f_email), new('JcEmail', [l_from, l_to, l_subject, l_server, l_textBody, l_htmlAttachment, l_contentBase]))])]).

    
jmethod('JcAbEmail', i, jm_getMimeMessage, [],
    [nop,
        ret(send(fld(this, f_email), jm_getMimeMessage, []))]).

    
jmethod('JcAbEmail', i, jm_getDebugInfo, [],
    [nop,
        ret(send(fld(this, f_email), jm_getDebugInfo, []))]).

    
jmethod('JcAbEmail', i, jm_log, [],
    [nop,
        ret(send(fld(this, f_email), jm_log, []))]).

    
jmethod('JcAbEmail', i, jm_toHashMap, [],
    [nop,
        ret(send(fld(this, f_email), jm_toHashMap, []))]).

    
jmethod('JcAbEmail', i, jm_toXmlNode, [l_document],
    [nop,
        ret(send(fld(this, f_email), jm_toXmlNode, [l_document]))]).

    
jmethod('JcAbEmail', i, jm_getEmail, [],
    [nop,
        ret(fld(this, f_email))]).

    
jmethod('JcAbEmail', i, jm_toXmlDoc, [],
    [nop,
        ret(send(fld(this, f_email), jm_toXmlDoc, []))]).

