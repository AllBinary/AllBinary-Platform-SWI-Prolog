% Generated Code Do Not Modify

jclass('JcBasicEmail', 'JObject', ['JcEmailInterface'], [f_email = null], [], 'org.allbinary.logic.communication.smtp', class).

jmethod('JcBasicEmail', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicEmail', s, jnew, [l_emailInfo, l_to],
    [ret(alloc('JcBasicEmail', jinit_JcBasicEmail, [l_emailInfo, l_to], false))]).

jmethod('JcBasicEmail', i, jinit_JcBasicEmail, [l_emailInfo, l_to],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_basicEmailInfo, send(l_emailInfo, jm_getBasicEmailInfo, [])),
        set(fld(this, f_email), new('JcAbEmail', [send(send(l_basicEmailInfo, jm_getEmailServerConfigurationInterface, []), jm_getSmtpServer, []), send(send(l_basicEmailInfo, jm_getEmailServerConfigurationInterface, []), jm_getAccountName, []), l_to, send(l_basicEmailInfo, jm_getSubject, []), send(l_basicEmailInfo, jm_getTextBody, []), send(l_emailInfo, jm_getHtmlAttachment, []), send(l_emailInfo, jm_getContentBase, [])]))]).

    
jmethod('JcBasicEmail', i, jm_getEmail, [],
    [nop,
        ret(send(fld(this, f_email), jm_getEmail, []))]).

    
jmethod('JcBasicEmail', i, jm_getMimeMessage, [],
    [nop,
        ret(send(fld(this, f_email), jm_getMimeMessage, []))]).

    
jmethod('JcBasicEmail', i, jm_getDebugInfo, [],
    [nop,
        ret(send(fld(this, f_email), jm_getDebugInfo, []))]).

    
jmethod('JcBasicEmail', i, jm_log, [],
    [nop,
        ret(send(fld(this, f_email), jm_log, []))]).

    
jmethod('JcBasicEmail', i, jm_toHashMap, [],
    [nop,
        ret(send(fld(this, f_email), jm_toHashMap, []))]).

    
jmethod('JcBasicEmail', i, jm_toXmlNode, [l_document],
    [nop,
        ret(send(fld(this, f_email), jm_toXmlNode, [l_document]))]).

    
jmethod('JcBasicEmail', i, jm_toXmlDoc, [],
    [nop,
        ret(send(fld(this, f_email), jm_toXmlDoc, []))]).

