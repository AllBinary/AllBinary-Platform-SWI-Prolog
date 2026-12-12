% Generated Code Do Not Modify

jclass('JcGameInputMotionEventProcessorFactory', 'JObject', [], [], [], 'org.allbinary.android.input.motion', class).

jmethod('JcGameInputMotionEventProcessorFactory', s, jclinit, [],
    [nop]).

jmethod('JcGameInputMotionEventProcessorFactory', s, jnew, [],
    [ret(alloc('JcGameInputMotionEventProcessorFactory', jinit_JcGameInputMotionEventProcessorFactory, [], false))]).

jmethod('JcGameInputMotionEventProcessorFactory', i, jinit_JcGameInputMotionEventProcessorFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameInputMotionEventProcessorFactory', s, jm_getInstance, [],
    [nop,
        local(l_SDK_VERSION, send(scall('JcAndroidInfoFactory', jm_getInstance, []), jm_getVersion, [])),
        if(cmp(le, l_SDK_VERSION, 4), [
            ret(scall('JcGameInputMotionEventProcessorAPI1', jm_getInstance, []))], [
            ret(scall('JcGameInputMotionEventProcessorAPI5', jm_getInstance, []))])]).

