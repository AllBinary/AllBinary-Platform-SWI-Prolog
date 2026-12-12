% Generated Code Do Not Modify

jclass('JcFtpConfigurationData', 'JObject', [], [], ['NAME' = null, 'SERVER' = null, 'PATH' = null, 'USERNAME' = null, 'PASSWORD' = null], 'org.allbinary.logic.communication.ftp.configuration', class).

jmethod('JcFtpConfigurationData', s, jclinit, [],
    [nop,
        set(sf('JcFtpConfigurationData', 'NAME'), "FTP_NAME"),
        set(sf('JcFtpConfigurationData', 'SERVER'), "FTP_SERVER"),
        set(sf('JcFtpConfigurationData', 'PATH'), "FTP_PATH"),
        set(sf('JcFtpConfigurationData', 'USERNAME'), "FTP_USERNAME"),
        set(sf('JcFtpConfigurationData', 'PASSWORD'), "FTP_PASSWORD")]).

    
jmethod('JcFtpConfigurationData', s, jnew, [],
    [ret(alloc('JcFtpConfigurationData', jinit_JcFtpConfigurationData, [], false))]).

jmethod('JcFtpConfigurationData', i, jinit_JcFtpConfigurationData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

