% Generated Code Do Not Modify

jclass('JcGameInputMotionInfoFactory', 'JObject', [], [], [], 'org.allbinary.android.input.motion', class).

jmethod('JcGameInputMotionInfoFactory', s, jclinit, [],
    [nop]).

jmethod('JcGameInputMotionInfoFactory', s, jnew, [],
    [ret(alloc('JcGameInputMotionInfoFactory', jinit_JcGameInputMotionInfoFactory, [], false))]).

jmethod('JcGameInputMotionInfoFactory', i, jinit_JcGameInputMotionInfoFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameInputMotionInfoFactory', s, jm_getInstance, [],
    [nop,
        local(l_SDK_VERSION, send(scall('JcAndroidInfoFactory', jm_getInstance, []), jm_getVersion, [])),
        if(cmp(le, l_SDK_VERSION, 4), [
            ret(scall('JcGameInputMotionInfoAPI1', jm_getInstance, []))], [
            ret(scall('JcGameInputMotionInfoAPI5', jm_getInstance, []))])]).

