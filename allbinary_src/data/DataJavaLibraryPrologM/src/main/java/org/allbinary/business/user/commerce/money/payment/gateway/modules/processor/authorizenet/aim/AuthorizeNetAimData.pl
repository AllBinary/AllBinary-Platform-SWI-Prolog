% Generated Code Do Not Modify

jclass('JcAuthorizeNetAimData', 'JObject', [], [], ['X_DELIM_DATA' = null, 'X_DELIM_CHAR' = null, 'X_ENCAP_CHAR' = null, 'X_AUTHENTICATION_INDICATOR' = null, 'X_CARDHOLDER_AUTHENTICATION_VALUE' = null, 'X_DRIVERS_LICENSE_NUM' = null, 'X_DRIVERS_LICENSE_STATE' = null, 'X_DRIVERS_LICENSE_DOB' = null], 'org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim', class).

jmethod('JcAuthorizeNetAimData', s, jclinit, [],
    [nop,
        set(sf('JcAuthorizeNetAimData', 'X_DELIM_DATA'), "x_delim_data"),
        set(sf('JcAuthorizeNetAimData', 'X_DELIM_CHAR'), "x_delim_char"),
        set(sf('JcAuthorizeNetAimData', 'X_ENCAP_CHAR'), "x_encap_char"),
        set(sf('JcAuthorizeNetAimData', 'X_AUTHENTICATION_INDICATOR'), "x_authentication_indicator"),
        set(sf('JcAuthorizeNetAimData', 'X_CARDHOLDER_AUTHENTICATION_VALUE'), "x_cardholder_authentication_value"),
        set(sf('JcAuthorizeNetAimData', 'X_DRIVERS_LICENSE_NUM'), "x_drivers_license_num"),
        set(sf('JcAuthorizeNetAimData', 'X_DRIVERS_LICENSE_STATE'), "x_drivers_license_state"),
        set(sf('JcAuthorizeNetAimData', 'X_DRIVERS_LICENSE_DOB'), "x_drivers_license_dob")]).

    
jmethod('JcAuthorizeNetAimData', s, jnew, [],
    [ret(alloc('JcAuthorizeNetAimData', jinit_JcAuthorizeNetAimData, [], false))]).

jmethod('JcAuthorizeNetAimData', i, jinit_JcAuthorizeNetAimData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

