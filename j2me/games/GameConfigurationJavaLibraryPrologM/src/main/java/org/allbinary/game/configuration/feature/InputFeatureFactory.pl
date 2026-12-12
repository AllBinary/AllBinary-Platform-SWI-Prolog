% Generated Code Do Not Modify

jclass('JcInputFeatureFactory', 'JObject', [], [f_REMOVE_DUPLICATE_KEY_PRESSES = null, f_INPUT_MAPPING = null, f_MULTI_KEY_PRESS = null, f_SINGLE_KEY_REPEAT_PRESS = null, f_SINGLE_KEY_PRESS = null], ['instance' = null], 'org.allbinary.game.configuration.feature', class).

jmethod('JcInputFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcInputFeatureFactory', 'instance'), new('JcInputFeatureFactory', []))]).

    
jmethod('JcInputFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputFeatureFactory', 'instance'))]).

    
jmethod('JcInputFeatureFactory', s, jnew, [],
    [ret(alloc('JcInputFeatureFactory', jinit_JcInputFeatureFactory, [], false))]).

jmethod('JcInputFeatureFactory', i, jinit_JcInputFeatureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_REMOVE_DUPLICATE_KEY_PRESSES), new('JcInputFeature', ["Remove Duplicate Key Presses"])),
        set(fld(this, f_INPUT_MAPPING), new('JcInputFeature', ["Input Mapping"])),
        set(fld(this, f_MULTI_KEY_PRESS), new('JcInputFeature', ["Multi Key Press"])),
        set(fld(this, f_SINGLE_KEY_REPEAT_PRESS), new('JcInputFeature', ["Single Key Repeat Press"])),
        set(fld(this, f_SINGLE_KEY_PRESS), new('JcInputFeature', ["Single Key Press"]))]).

    
jmethod('JcInputFeatureFactory', i, jm_isSingleKeyProcessing, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(or(send(l_features, jm_isFeature, [fld(this, f_SINGLE_KEY_REPEAT_PRESS)]), send(l_features, jm_isFeature, [fld(this, f_SINGLE_KEY_PRESS)])), [
            ret(true)], [
            ret(false)])]).

