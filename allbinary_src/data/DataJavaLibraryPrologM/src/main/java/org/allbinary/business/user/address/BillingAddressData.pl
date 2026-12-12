% Generated Code Do Not Modify

jclass('JcBillingAddressData', 'JObject', [], [], ['MAX' = 0, 'MIN' = 0, 'MULTIPLE' = null, 'STATES' = null, 'SETTOSHIPPINGADDRESS' = null, 'SELECT' = null, 'SETTOSHIPPINGADDRESSNAME' = null, 'BILLINGADDRESSES' = null, 'BILLINGADDRESS' = null, 'ID' = null, 'ADDRESS' = null, 'NAME' = null, 'STREET' = null, 'CITY' = null, 'STATE' = null, 'CODE' = null, 'COUNTRY' = null], 'org.allbinary.business.user.address', class).

jmethod('JcBillingAddressData', s, jclinit, [],
    [nop,
        set(sf('JcBillingAddressData', 'MAX'), 255),
        set(sf('JcBillingAddressData', 'MIN'), 0),
        set(sf('JcBillingAddressData', 'MULTIPLE'), "BILLINGADDRESSES"),
        set(sf('JcBillingAddressData', 'STATES'), "BILLINGADDRESS_STATES"),
        set(sf('JcBillingAddressData', 'SETTOSHIPPINGADDRESS'), "Set To Shipping Address"),
        set(sf('JcBillingAddressData', 'SELECT'), "Select Billing Address"),
        set(sf('JcBillingAddressData', 'SETTOSHIPPINGADDRESSNAME'), "SETTOSHIPPINGADDRESS"),
        set(sf('JcBillingAddressData', 'BILLINGADDRESSES'), "BILLINGADDRESSES"),
        set(sf('JcBillingAddressData', 'BILLINGADDRESS'), "BILLINGADDRESS"),
        set(sf('JcBillingAddressData', 'ID'), "BILLINGADDRESS_ID"),
        set(sf('JcBillingAddressData', 'ADDRESS'), "BILLINGADDRESS_ADDRESS"),
        set(sf('JcBillingAddressData', 'NAME'), "BILLINGADDRESS_NAME"),
        set(sf('JcBillingAddressData', 'STREET'), "BILLINGADDRESS_STREET"),
        set(sf('JcBillingAddressData', 'CITY'), "BILLINGADDRESS_CITY"),
        set(sf('JcBillingAddressData', 'STATE'), "BILLINGADDRESS_STATE"),
        set(sf('JcBillingAddressData', 'CODE'), "BILLINGADDRESS_CODE"),
        set(sf('JcBillingAddressData', 'COUNTRY'), "BILLINGADDRESS_COUNTRY")]).

    
jmethod('JcBillingAddressData', s, jnew, [],
    [ret(alloc('JcBillingAddressData', jinit_JcBillingAddressData, [], false))]).

jmethod('JcBillingAddressData', i, jinit_JcBillingAddressData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

