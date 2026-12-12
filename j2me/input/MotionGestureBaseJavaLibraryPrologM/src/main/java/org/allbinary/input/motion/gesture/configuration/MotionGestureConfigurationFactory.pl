% Generated Code Do Not Modify

jclass('JcMotionGestureConfigurationFactory', 'JObject', [], [], ['config' = null], 'org.allbinary.input.motion.gesture.configuration', class).

jmethod('JcMotionGestureConfigurationFactory', s, jclinit, [],
    [nop,
        set(sf('JcMotionGestureConfigurationFactory', 'config'), new('JcMotionGestureConfiguration', []))]).

    
jmethod('JcMotionGestureConfigurationFactory', s, jnew, [],
    [ret(alloc('JcMotionGestureConfigurationFactory', jinit_JcMotionGestureConfigurationFactory, [], false))]).

jmethod('JcMotionGestureConfigurationFactory', i, jinit_JcMotionGestureConfigurationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMotionGestureConfigurationFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMotionGestureConfigurationFactory', 'config'))]).

