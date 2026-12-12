% Generated Code Do Not Modify

jclass('JcMotionGestureReceiveInterfaceFactory', 'JObject', [], [], [], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcMotionGestureReceiveInterfaceFactory', s, jclinit, [],
    [nop]).

jmethod('JcMotionGestureReceiveInterfaceFactory', s, jnew, [],
    [ret(alloc('JcMotionGestureReceiveInterfaceFactory', jinit_JcMotionGestureReceiveInterfaceFactory, [], false))]).

jmethod('JcMotionGestureReceiveInterfaceFactory', i, jinit_JcMotionGestureReceiveInterfaceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMotionGestureReceiveInterfaceFactory', s, jm_getInstance, [],
    [nop,
        local(l_configuration, scall('JcMotionGestureConfigurationFactory', jm_getInstance, [])),
        if(not(send(l_configuration, jm_isExecutingActionsAllowed, [])), [
            ret(new('JcNullCompleteMotionGestureReceiver', []))], [
            ret(new('JcResolveCompleteMotionGestureListener', []))])]).

