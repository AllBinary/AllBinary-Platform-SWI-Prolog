% Generated Code Do Not Modify

jclass('JcPaymentType', 'JObject', [], [f_basicPaymentType = null, f_paymentTransactionInterfaceFactoryInterface = null, f_paymentProcessorInterfaceFactoryInterface = null], [], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcPaymentType', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentType', s, jnew, [l_basicPaymentType],
    [ret(alloc('JcPaymentType', jinit_JcPaymentType, [l_basicPaymentType], false))]).

jmethod('JcPaymentType', i, jinit_JcPaymentType, [l_basicPaymentType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicPaymentType), l_basicPaymentType),
        set(fld(this, f_paymentTransactionInterfaceFactoryInterface), null),
        set(fld(this, f_paymentProcessorInterfaceFactoryInterface), null),
        do(send(scall('JcPaymentTypeUtil', jm_getInstance, []), jm_add, [this]))]).

    
jmethod('JcPaymentType', s, jnew, [l_basicPaymentType, l_paymentTransactionInterfaceFactoryInterface, l_paymentProcessorInterfaceFactoryInterface],
    [ret(alloc('JcPaymentType', jinit_JcPaymentType, [l_basicPaymentType, l_paymentTransactionInterfaceFactoryInterface, l_paymentProcessorInterfaceFactoryInterface], false))]).

jmethod('JcPaymentType', i, jinit_JcPaymentType, [l_basicPaymentType, l_paymentTransactionInterfaceFactoryInterface, l_paymentProcessorInterfaceFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicPaymentType), l_basicPaymentType),
        set(fld(this, f_paymentTransactionInterfaceFactoryInterface), l_paymentTransactionInterfaceFactoryInterface),
        set(fld(this, f_paymentProcessorInterfaceFactoryInterface), l_paymentProcessorInterfaceFactoryInterface),
        do(send(scall('JcPaymentTypeUtil', jm_getInstance, []), jm_add, [this]))]).

    
jmethod('JcPaymentType', i, jm_getPaymentTransactionInterfaceFactoryInterface, [],
    [nop,
        if(eq(fld(this, f_paymentTransactionInterfaceFactoryInterface), null), [
            throw(new('JcException', ["PaymentTransactionInterfaceFactoryInterface is Null"]))], []),
        ret(fld(this, f_paymentTransactionInterfaceFactoryInterface))]).

    
jmethod('JcPaymentType', i, jm_getPaymentProcessorInterfaceFactoryInterface, [],
    [nop,
        if(eq(fld(this, f_paymentProcessorInterfaceFactoryInterface), null), [
            throw(new('JcException', ["PaymentProcessorInterfaceFactoryInterface is Null"]))], []),
        ret(fld(this, f_paymentProcessorInterfaceFactoryInterface))]).

    
jmethod('JcPaymentType', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_addAllList, [send(send(this, jm_getBasicPaymentType, []), jm_toVector, [])])),
        if(ne(fld(this, f_paymentTransactionInterfaceFactoryInterface), null), [
            do(send(l_vector, jm_add, [send(send(fld(this, f_paymentTransactionInterfaceFactoryInterface), jm_getClass, []), jm_getName, [])]))], []),
        if(ne(fld(this, f_paymentProcessorInterfaceFactoryInterface), null), [
            do(send(l_vector, jm_add, [send(send(fld(this, f_paymentProcessorInterfaceFactoryInterface), jm_getClass, []), jm_getName, [])]))], []),
        ret(l_vector)]).

    
jmethod('JcPaymentType', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_putAll, [send(send(this, jm_getBasicPaymentType, []), jm_toHashMap, [])])),
        if(ne(fld(this, f_paymentTransactionInterfaceFactoryInterface), null), [
            do(send(l_hashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE'), jm_toString, []), send(send(fld(this, f_paymentTransactionInterfaceFactoryInterface), jm_getClass, []), jm_getName, [])]))], []),
        if(ne(fld(this, f_paymentProcessorInterfaceFactoryInterface), null), [
            do(send(l_hashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PAYMENTPROCESSORINTERFACEFACTORYINTERFACE'), jm_toString, []), send(send(fld(this, f_paymentProcessorInterfaceFactoryInterface), jm_getClass, []), jm_getName, [])]))], []),
        ret(l_hashMap)]).

    
jmethod('JcPaymentType', i, jm_getBasicPaymentType, [],
    [nop,
        ret(fld(this, f_basicPaymentType))]).

