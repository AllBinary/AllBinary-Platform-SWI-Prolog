% Generated Code Do Not Modify

jclass('JcStreetAddressData', 'JObject', [], [], ['MAX' = 0, 'MIN' = 0, 'FORM' = null, 'STATES' = null, 'NUMBEROFADDRESSES' = null, 'ID' = null, 'DEFAULT' = null, 'ADDRESS' = null, 'NAME' = null, 'STREET' = null, 'CITY' = null, 'STATE' = null, 'CODE' = null, 'COUNTRY' = null], 'org.allbinary.business.user.address', class).

jmethod('JcStreetAddressData', s, jclinit, [],
    [nop,
        set(sf('JcStreetAddressData', 'MAX'), 255),
        set(sf('JcStreetAddressData', 'MIN'), 0),
        set(sf('JcStreetAddressData', 'FORM'), "FORM"),
        set(sf('JcStreetAddressData', 'STATES'), "STATES"),
        set(sf('JcStreetAddressData', 'NUMBEROFADDRESSES'), "STREETADDRESS_NUMBEROFADDRESSES"),
        set(sf('JcStreetAddressData', 'ID'), "STREETADDRESS_ID"),
        set(sf('JcStreetAddressData', 'DEFAULT'), "STREETADDRESS_DEFAULT_ADDRESS"),
        set(sf('JcStreetAddressData', 'ADDRESS'), "STREETADDRESS_ADDRESS"),
        set(sf('JcStreetAddressData', 'NAME'), "STREETADDRESS_NAME"),
        set(sf('JcStreetAddressData', 'STREET'), "STREETADDRESS_STREET"),
        set(sf('JcStreetAddressData', 'CITY'), "STREETADDRESS_CITY"),
        set(sf('JcStreetAddressData', 'STATE'), "STREETADDRESS_STATE"),
        set(sf('JcStreetAddressData', 'CODE'), "STREETADDRESS_CODE"),
        set(sf('JcStreetAddressData', 'COUNTRY'), "STREETADDRESS_COUNTRY")]).

    
jmethod('JcStreetAddressData', s, jnew, [],
    [ret(alloc('JcStreetAddressData', jinit_JcStreetAddressData, [], false))]).

jmethod('JcStreetAddressData', i, jinit_JcStreetAddressData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

