% Generated Code Do Not Modify

jclass('JcThirdPartyInApplicationPurchase', 'JObject', ['JcThirdPartyInApplicationPurchaseInterface'], [], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcThirdPartyInApplicationPurchase', s, jclinit, [],
    [nop]).

jmethod('JcThirdPartyInApplicationPurchase', s, jnew, [],
    [ret(alloc('JcThirdPartyInApplicationPurchase', jinit_JcThirdPartyInApplicationPurchase, [], false))]).

jmethod('JcThirdPartyInApplicationPurchase', i, jinit_JcThirdPartyInApplicationPurchase, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_isPurchased, [l_lockableFeature],
    [nop,
        ret(false)]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_onCreate, [l_anyType, l_stateObject],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_onDestroy, [],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_onStart, [],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_onActivityResult, [l_requestCode, l_resultCode, l_dataObject],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_onSaveInstanceState, [l_anyType],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_onStop, [],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_requestPurchase, [l_lockableFeature],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_requestReceipts, [],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_add, [l_lockableFeature],
    [nop]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_getUserName, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_isEnabled, [],
    [nop,
        ret(false)]).

    
jmethod('JcThirdPartyInApplicationPurchase', i, jm_requestProducts, [],
    [nop]).

