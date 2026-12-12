% Generated Code Do Not Modify

jclass('JcVectorRotationAnimationInterfaceFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_currentPoints = null, f_basicColor = null, f_animationBehaviorFactory = null], [], 'org.allbinary.animation', class).

jmethod('JcVectorRotationAnimationInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcVectorRotationAnimationInterfaceFactory', s, jnew, [l_currentPoints, l_basicColor, l_animationBehaviorFactory],
    [ret(alloc('JcVectorRotationAnimationInterfaceFactory', jinit_JcVectorRotationAnimationInterfaceFactory, [l_currentPoints, l_basicColor, l_animationBehaviorFactory], false))]).

jmethod('JcVectorRotationAnimationInterfaceFactory', i, jinit_JcVectorRotationAnimationInterfaceFactory, [l_currentPoints, l_basicColor, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_currentPoints), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY_ARRAY)),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)),
        set(fld(this, f_currentPoints), l_currentPoints),
        do(send(this, jm_setBasicColorP, [l_basicColor])),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory)]).

    
jmethod('JcVectorRotationAnimationInterfaceFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(new('JcVectorRotationAnimation', [fld(this, f_currentPoints), send(this, jm_getBasicColorP, []), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

    
jmethod('JcVectorRotationAnimationInterfaceFactory', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcVectorRotationAnimationInterfaceFactory', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcVectorRotationAnimationInterfaceFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

