% Generated Code Do Not Modify

jclass('JcActivityFractureInputUtilFactory', 'JObject', [], [], [], 'org.allbinary.android.input.motion', class).

jmethod('JcActivityFractureInputUtilFactory', s, jclinit, [],
    [nop]).

jmethod('JcActivityFractureInputUtilFactory', s, jnew, [],
    [ret(alloc('JcActivityFractureInputUtilFactory', jinit_JcActivityFractureInputUtilFactory, [], false))]).

jmethod('JcActivityFractureInputUtilFactory', i, jinit_JcActivityFractureInputUtilFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcActivityFractureInputUtilFactory', s, jm_getInstance, [],
    [nop,
        local(l_SDK_VERSION, send(scall('JcAndroidInfoFactory', jm_getInstance, []), jm_getVersion, [])),
        if(cmp(le, l_SDK_VERSION, 4), [
            ret(scall('JcActivityFractureUtilAPI1', jm_getInstance, []))], [
            if(cmp(le, l_SDK_VERSION, 15), [
            ret(scall('JcActivityFractureUtilAPI5', jm_getInstance, []))], [
            if(cmp(le, l_SDK_VERSION, 16), [
            ret(scall('JcActivityFractureUtilAPI16', jm_getInstance, []))], [
            ret(scall('JcActivityFractureUtilAPI19', jm_getInstance, []))])])])]).

