% Generated Code Do Not Modify

jclass('JcShippingAddressData', 'JObject', [], [], ['SETTOBILLINGADDRESS' = null, 'SELECT' = null, 'SELECTNAME' = null, 'MULTIPLE' = null, 'SHIPPINGADDRESSES' = null, 'SHIPPINGADDRESS' = null, 'ID' = null, 'ADDRESS' = null, 'NAME' = null, 'STREET' = null, 'CITY' = null, 'STATE' = null, 'CODE' = null, 'COUNTRY' = null, 'TAX' = null], 'org.allbinary.business.user.address', class).

jmethod('JcShippingAddressData', s, jclinit, [],
    [nop,
        set(sf('JcShippingAddressData', 'SETTOBILLINGADDRESS'), "Set To Billing Address"),
        set(sf('JcShippingAddressData', 'SELECT'), "Select Shipping Address"),
        set(sf('JcShippingAddressData', 'SELECTNAME'), "SELECTSHIPPINGADDRESS"),
        set(sf('JcShippingAddressData', 'MULTIPLE'), "SHIPPINGADDRESSES"),
        set(sf('JcShippingAddressData', 'SHIPPINGADDRESSES'), "SHIPPINGADDRESSES"),
        set(sf('JcShippingAddressData', 'SHIPPINGADDRESS'), "SHIPPINGADDRESS"),
        set(sf('JcShippingAddressData', 'ID'), "SHIPPINGADDRESS_ID"),
        set(sf('JcShippingAddressData', 'ADDRESS'), "SHIPPINGADDRESS_ADDRESS"),
        set(sf('JcShippingAddressData', 'NAME'), "SHIPPINGADDRESS_NAME"),
        set(sf('JcShippingAddressData', 'STREET'), "SHIPPINGADDRESS_STREET"),
        set(sf('JcShippingAddressData', 'CITY'), "SHIPPINGADDRESS_CITY"),
        set(sf('JcShippingAddressData', 'STATE'), "SHIPPINGADDRESS_STATE"),
        set(sf('JcShippingAddressData', 'CODE'), "SHIPPINGADDRESS_CODE"),
        set(sf('JcShippingAddressData', 'COUNTRY'), "SHIPPINGADDRESS_COUNTRY"),
        set(sf('JcShippingAddressData', 'TAX'), "SHIPPINGADDRESS_TAX")]).

    
jmethod('JcShippingAddressData', s, jnew, [],
    [ret(alloc('JcShippingAddressData', jinit_JcShippingAddressData, [], false))]).

jmethod('JcShippingAddressData', i, jinit_JcShippingAddressData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

