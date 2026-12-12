% Generated Code Do Not Modify

jclass('JcPaymentProcessHelper', 'JcTagHelper', [], [f_paymentProcessorComponent = null], [], 'admin.taghelpers', class).

jmethod('JcPaymentProcessHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcPaymentProcessHelper', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcPaymentProcessHelper', jinit_JcPaymentProcessHelper, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcPaymentProcessHelper', i, jinit_JcPaymentProcessHelper, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        local(l_transformInfoInterface, scall('JcTransformInfoHttpFactory', jm_getInstance, [l_propertiesHashMap, l_pageContext])),
        set(fld(this, f_paymentProcessorComponent), new('JcPaymentProcessorComponent', [l_transformInfoInterface]))]).

    
jmethod('JcPaymentProcessHelper', i, jm_process, [],
    [nop,
        ret(send(fld(this, f_paymentProcessorComponent), jm_view, []))]).

