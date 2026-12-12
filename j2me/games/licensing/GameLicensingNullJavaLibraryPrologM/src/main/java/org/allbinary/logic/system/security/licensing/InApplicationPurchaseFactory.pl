% Generated Code Do Not Modify

jclass('JcInApplicationPurchaseFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcInApplicationPurchaseFactory', s, jclinit, [],
    [nop,
        set(sf('JcInApplicationPurchaseFactory', 'instance'), new('JcInApplicationPurchaseFactory', []))]).

    
jmethod('JcInApplicationPurchaseFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInApplicationPurchaseFactory', 'instance'))]).

    
jmethod('JcInApplicationPurchaseFactory', s, jnew, [],
    [ret(alloc('JcInApplicationPurchaseFactory', jinit_JcInApplicationPurchaseFactory, [], false))]).

jmethod('JcInApplicationPurchaseFactory', i, jinit_JcInApplicationPurchaseFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_init, [l_anyType, l_stateObject],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_onCreate, [l_anyType, l_stateObject],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_onStart, [],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_onResult, [l_requestCode, l_resultCode, l_data],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_onSaveState, [l_anyType],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_onStop, [],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_onDestroy, [],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_purchase, [l_lockableFeature],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_isPurchased, [l_lockableFeature],
    [nop,
        ret(false)]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_add, [l_lockableFeature],
    [nop]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_getUserName, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcInApplicationPurchaseFactory', i, jm_isEnabled, [],
    [nop,
        ret(false)]).

