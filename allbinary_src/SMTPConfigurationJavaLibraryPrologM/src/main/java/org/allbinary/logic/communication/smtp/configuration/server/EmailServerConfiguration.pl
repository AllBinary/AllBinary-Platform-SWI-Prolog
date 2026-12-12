% Generated Code Do Not Modify

jclass('JcEmailServerConfiguration', 'JObject', ['JcEmailServerConfigurationInterface'], [f_logUtil = null, f_accountName = null, f_password = null, f_smtpServer = null], [], 'org.allbinary.logic.communication.smtp.configuration.server', class).

jmethod('JcEmailServerConfiguration', s, jclinit, [],
    [nop]).

    
jmethod('JcEmailServerConfiguration', s, jnew, [],
    [ret(alloc('JcEmailServerConfiguration', jinit_JcEmailServerConfiguration, [], false))]).

jmethod('JcEmailServerConfiguration', i, jinit_JcEmailServerConfiguration, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, fld(l_commonStrings, f_CONSTRUCTOR)]))], []),
        do(send(this, jm_setSmtpServer, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcEmailServerConfiguration', s, jnew, [l_hashMap],
    [ret(alloc('JcEmailServerConfiguration', jinit_JcEmailServerConfiguration, [l_hashMap], false))]).

jmethod('JcEmailServerConfiguration', i, jinit_JcEmailServerConfiguration, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, "EmailServerConfiguration(HashMap)"]))], []),
        do(send(this, jm_setAccountName, [send(l_hashMap, jm_get, [sf('JcEmailServerConfigurationData', 'ACCOUNT')])])),
        do(send(this, jm_setPassword, [send(l_hashMap, jm_get, [sf('JcEmailServerConfigurationData', 'PASSWORD')])])),
        do(send(this, jm_setSmtpServer, [send(l_hashMap, jm_get, [sf('JcEmailServerConfigurationData', 'SERVER')])])),
        do(send(this, jm_log, []))]).

    
jmethod('JcEmailServerConfiguration', s, jnew, [l_account, l_password, l_server],
    [ret(alloc('JcEmailServerConfiguration', jinit_JcEmailServerConfiguration, [l_account, l_password, l_server], false))]).

jmethod('JcEmailServerConfiguration', i, jinit_JcEmailServerConfiguration, [l_account, l_password, l_server],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, "EmailServerConfiguration(HashMap)"]))], []),
        do(send(this, jm_setAccountName, [l_account])),
        do(send(this, jm_setPassword, [l_password])),
        do(send(this, jm_setSmtpServer, [l_server])),
        do(send(this, jm_log, []))]).

    
jmethod('JcEmailServerConfiguration', i, jm_setSmtpServer, [l_value],
    [nop,
        set(fld(this, f_smtpServer), l_value)]).

    
jmethod('JcEmailServerConfiguration', i, jm_getSmtpServer, [],
    [nop,
        ret(fld(this, f_smtpServer))]).

    
jmethod('JcEmailServerConfiguration', i, jm_getAccountName, [],
    [nop,
        ret(fld(this, f_accountName))]).

    
jmethod('JcEmailServerConfiguration', i, jm_setAccountName, [l_accountName],
    [nop,
        set(fld(this, f_accountName), l_accountName)]).

    
jmethod('JcEmailServerConfiguration', i, jm_getPassword, [],
    [nop,
        ret(fld(this, f_password))]).

    
jmethod('JcEmailServerConfiguration', i, jm_setPassword, [l_password],
    [nop,
        set(fld(this, f_password), l_password)]).

    
jmethod('JcEmailServerConfiguration', i, jm_log, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_EMAILLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [send(this, jm_toString, []), this, "EmailServerConfiguration"]))], [])]).

    
jmethod('JcEmailServerConfiguration', i, jm_toString, [],
    [nop,
        ret(cat(str(cat(str(cat(str(cat(str(cat(str(cat(str(jesc("Email Server Configuration:\\n")), str(jesc("Smtp Server: \\n")))), str(send(this, jm_getSmtpServer, [])))), str(jesc("\\nAccount Name: ")))), str(send(this, jm_getAccountName, [])))), str(jesc("\\nPassword: ")))), str(send(this, jm_getPassword, []))))]).

