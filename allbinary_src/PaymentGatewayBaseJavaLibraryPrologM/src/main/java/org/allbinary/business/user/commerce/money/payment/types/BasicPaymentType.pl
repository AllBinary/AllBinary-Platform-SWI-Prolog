% Generated Code Do Not Modify

jclass('JcBasicPaymentType', 'JObject', [], [f_name = null, f_value = null, f_paymentGatewayInterfaceFactoryInterface = null, f_paymentGatewayDomNodeFactoryInterface = null], [], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcBasicPaymentType', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicPaymentType', s, jnew, [l_paymentMethod],
    [ret(alloc('JcBasicPaymentType', jinit_JcBasicPaymentType, [l_paymentMethod], false))]).

jmethod('JcBasicPaymentType', i, jinit_JcBasicPaymentType, [l_paymentMethod],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_init, [l_paymentMethod]))]).

    
jmethod('JcBasicPaymentType', s, jnew, [l_paymentMethod, l_paymentGatewayInterfaceFactoryInterface, l_paymentGatewayDomNodeFactoryInterface],
    [ret(alloc('JcBasicPaymentType', jinit_JcBasicPaymentType, [l_paymentMethod, l_paymentGatewayInterfaceFactoryInterface, l_paymentGatewayDomNodeFactoryInterface], false))]).

jmethod('JcBasicPaymentType', i, jinit_JcBasicPaymentType, [l_paymentMethod, l_paymentGatewayInterfaceFactoryInterface, l_paymentGatewayDomNodeFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_init, [l_paymentMethod])),
        set(fld(this, f_paymentGatewayInterfaceFactoryInterface), l_paymentGatewayInterfaceFactoryInterface),
        set(fld(this, f_paymentGatewayDomNodeFactoryInterface), l_paymentGatewayDomNodeFactoryInterface)]).

    
jmethod('JcBasicPaymentType', i, jm_init, [l_paymentMethod],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_UNDERSCORE, "_"),
        do(send(l_hashMap, jm_put, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE), l_UNDERSCORE])),
        do(send(l_hashMap, jm_put, [fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP), l_UNDERSCORE])),
        do(send(l_hashMap, jm_put, ["-", l_UNDERSCORE])),
        local(l_replace, new('JcReplace', [l_hashMap])),
        set(fld(this, f_name), send(l_replace, jm_all, [l_paymentMethod])),
        set(fld(this, f_value), l_paymentMethod),
        do(send(scall('JcBasicPaymentTypeUtil', jm_getInstance, []), jm_add, [this]))]).

    
jmethod('JcBasicPaymentType', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcBasicPaymentType', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcBasicPaymentType', i, jm_getPaymentGatewayInterfaceFactoryInterface, [],
    [nop,
        if(eq(fld(this, f_paymentGatewayInterfaceFactoryInterface), null), [
            throw(new('JcException', ["PaymentGatewayInterfaceFactoryInterface is Null"]))], []),
        ret(fld(this, f_paymentGatewayInterfaceFactoryInterface))]).

    
jmethod('JcBasicPaymentType', i, jm_getPaymentGatewayDomNodeFactoryInterface, [],
    [nop,
        if(eq(fld(this, f_paymentGatewayDomNodeFactoryInterface), null), [
            throw(new('JcException', ["PaymentGatewayDomNodeFactoryInterface is Null"]))], []),
        ret(fld(this, f_paymentGatewayDomNodeFactoryInterface))]).

    
jmethod('JcBasicPaymentType', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getName, []))]).

    
jmethod('JcBasicPaymentType', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [fld(this, f_name)])),
        do(send(l_vector, jm_add, [fld(this, f_value)])),
        ret(l_vector)]).

    
jmethod('JcBasicPaymentType', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), fld(this, f_name)])),
        do(send(l_hashMap, jm_put, [send(sf('JcPaymentGatewayData', 'VALUE'), jm_toString, []), fld(this, f_value)])),
        ret(l_hashMap)]).

    
jmethod('JcBasicPaymentType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

