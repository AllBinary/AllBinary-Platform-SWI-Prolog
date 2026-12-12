% Generated Code Do Not Modify

jclass('JcUserData', 'JObject', [], [], ['MAXLEN' = 0, 'NAME' = null, 'USERNAME' = null, 'PASSWORD' = null, 'PREFIXNAME' = null, 'FIRSTNAME' = null, 'LASTNAME' = null, 'MIDDLENAME' = null, 'SUFFIXNAME' = null, 'COMPANY' = null, 'POSITIONATCOMPANY' = null, 'MAINEMAIL' = null, 'SECONDARYEMAIL' = null, 'HOMEPHONE' = null, 'CELLPHONE' = null, 'WORKPHONE' = null, 'OTHERCONTACT' = null, 'ELECTRONICDEVICE' = null, 'FAX' = null, 'SECRET' = null, 'PERMISSIONS' = null, 'CONFIGURATION' = null], 'org.allbinary.business.user', class).

jmethod('JcUserData', s, jclinit, [],
    [nop,
        set(sf('JcUserData', 'MAXLEN'), 250),
        set(sf('JcUserData', 'NAME'), "USER_NAME"),
        set(sf('JcUserData', 'USERNAME'), "CUSTOMER_USER_NAME"),
        set(sf('JcUserData', 'PASSWORD'), "CUSTOMER_PASSWORD"),
        set(sf('JcUserData', 'PREFIXNAME'), "CUSTOMER_PREFIX_NAME"),
        set(sf('JcUserData', 'FIRSTNAME'), "CUSTOMER_FIRST_NAME"),
        set(sf('JcUserData', 'LASTNAME'), "CUSTOMER_LAST_NAME"),
        set(sf('JcUserData', 'MIDDLENAME'), "CUSTOMER_MIDDLE_NAME"),
        set(sf('JcUserData', 'SUFFIXNAME'), "CUSTOMER_SUFFIX_NAME"),
        set(sf('JcUserData', 'COMPANY'), "CUSTOMER_COMPANY"),
        set(sf('JcUserData', 'POSITIONATCOMPANY'), "CUSTOMER_POSITION_AT_COMPANY"),
        set(sf('JcUserData', 'MAINEMAIL'), "CUSTOMER_MAIN_EMAIL"),
        set(sf('JcUserData', 'SECONDARYEMAIL'), "CUSTOMER_SECONDARY_EMAIL"),
        set(sf('JcUserData', 'HOMEPHONE'), "CUSTOMER_HOME_PHONE"),
        set(sf('JcUserData', 'CELLPHONE'), "CUSTOMER_CELL_PHONE"),
        set(sf('JcUserData', 'WORKPHONE'), "CUSTOMER_WORK_PHONE"),
        set(sf('JcUserData', 'OTHERCONTACT'), "CUSTOMER_OTHER_CONTACT"),
        set(sf('JcUserData', 'ELECTRONICDEVICE'), "CUSTOMER_ELECTRONIC_DEVICE"),
        set(sf('JcUserData', 'FAX'), "CUSTOMER_FAX"),
        set(sf('JcUserData', 'SECRET'), "CUSTOMER_SECRET"),
        set(sf('JcUserData', 'PERMISSIONS'), "CUSTOMER_PERMISSIONS"),
        set(sf('JcUserData', 'CONFIGURATION'), "CUSTOMER_CONFIGURATION")]).

    
jmethod('JcUserData', s, jnew, [],
    [ret(alloc('JcUserData', jinit_JcUserData, [], false))]).

jmethod('JcUserData', i, jinit_JcUserData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

