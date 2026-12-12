% Generated Code Do Not Modify

jclass('JcNewPasswordEmail', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_abeClientInformation = null, f_userInterface = null, f_newPassword = null], [], 'org.allbinary.logic.communication.smtp.email', class).

jmethod('JcNewPasswordEmail', s, jclinit, [],
    [nop]).

    
jmethod('JcNewPasswordEmail', s, jnew, [l_abeClientInformation, l_userInterface, l_newPassword],
    [ret(alloc('JcNewPasswordEmail', jinit_JcNewPasswordEmail, [l_abeClientInformation, l_userInterface, l_newPassword], false))]).

jmethod('JcNewPasswordEmail', i, jinit_JcNewPasswordEmail, [l_abeClientInformation, l_userInterface, l_newPassword],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        set(fld(this, f_userInterface), l_userInterface),
        set(fld(this, f_newPassword), l_newPassword)]).

    
jmethod('JcNewPasswordEmail', i, jm_process, [],
    [nop,
        do(send(this, jm_notifyStoreAdmin, [])),
        do(send(this, jm_notifyUser, []))]).

    
jmethod('JcNewPasswordEmail', i, jm_notifyStoreAdmin, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["notifyStoreAdmin", this, "notifyStoreAdmin"]))], []),
            local(l_emailSubject, cat(str("New Password For User: "), str(send(fld(this, f_userInterface), jm_getUserName, [])))),
            local(l_emailBody, cat(str("New Password: "), str(fld(this, f_newPassword)))),
            local(l_basicEmailInfo, new('JcAdminEmailInfo', [l_emailSubject, l_emailBody])),
            local(l_emailInfo, new('JcEmailInfo', [l_basicEmailInfo])),
            local(l_adminUserEmailEventHandler, send(scall('JcAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), sf('JcUserEmailEventNameData', 'NEWPASSWORD')])),
            do(send(l_adminUserEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'NEWPASSWORD'), l_emailInfo]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "emailAdmin", l_e]))], [])])], none)]).

    
jmethod('JcNewPasswordEmail', i, jm_notifyUser, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Email User", this, "notifyUser()"]))], []),
            local(l_subject, "New Password"),
            local(l_body, cat(str("New Password: "), str(fld(this, f_newPassword)))),
            local(l_basicEmailInfo, new('JcAdminEmailInfo', [l_subject, l_body])),
            local(l_emailInfo, new('JcEmailInfo', [l_basicEmailInfo])),
            local(l_userEmailEventHandler, send(scall('JcUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), sf('JcUserEmailEventNameData', 'NEWPASSWORD'), fld(this, f_userInterface)])),
            do(send(l_userEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'NEWPASSWORD'), l_emailInfo]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGINGERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "notifyUser", l_e]))], []),
            throw(l_e)])], none)]).

