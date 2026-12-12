% Generated Code Do Not Modify

jclass('JcActivityFractureControllerUtilFactory', 'JObject', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcActivityFractureControllerUtilFactory', s, jclinit, [],
    [nop]).

jmethod('JcActivityFractureControllerUtilFactory', s, jnew, [],
    [ret(alloc('JcActivityFractureControllerUtilFactory', jinit_JcActivityFractureControllerUtilFactory, [], false))]).

jmethod('JcActivityFractureControllerUtilFactory', i, jinit_JcActivityFractureControllerUtilFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcActivityFractureControllerUtilFactory', s, jm_getInstance, [],
    [nop,
        local(l_SDK_VERSION, send(scall('JcAndroidInfoFactory', jm_getInstance, []), jm_getVersion, [])),
        if(cmp(le, l_SDK_VERSION, 8), [
            ret(scall('JcAndroidAPI1KeyFactory', jm_getInstance, []))], [
            if(cmp(le, l_SDK_VERSION, 11), [
            ret(scall('JcAndroidAPI9KeyFactory', jm_getInstance, []))], [
            ret(scall('JcAndroidAPI12KeyFactory', jm_getAPI12Instance, []))])])]).

