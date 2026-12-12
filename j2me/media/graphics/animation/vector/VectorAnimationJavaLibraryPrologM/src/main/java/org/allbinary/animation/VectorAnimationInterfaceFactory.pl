% Generated Code Do Not Modify

jclass('JcVectorAnimationInterfaceFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_currentPoints = null, f_basicColor = null, f_animationBehaviorFactory = null], [], 'org.allbinary.animation', class).

jmethod('JcVectorAnimationInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcVectorAnimationInterfaceFactory', s, jnew, [l_currentPoints, l_basicColor, l_animationBehaviorFactory],
    [ret(alloc('JcVectorAnimationInterfaceFactory', jinit_JcVectorAnimationInterfaceFactory, [l_currentPoints, l_basicColor, l_animationBehaviorFactory], false))]).

jmethod('JcVectorAnimationInterfaceFactory', i, jinit_JcVectorAnimationInterfaceFactory, [l_currentPoints, l_basicColor, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)),
        set(fld(this, f_currentPoints), l_currentPoints),
        do(send(this, jm_setBasicColorP, [l_basicColor])),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory)]).

    
jmethod('JcVectorAnimationInterfaceFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(new('JcVectorAnimation', [fld(this, f_currentPoints), send(this, jm_getBasicColorP, []), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

    
jmethod('JcVectorAnimationInterfaceFactory', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcVectorAnimationInterfaceFactory', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

    
jmethod('JcVectorAnimationInterfaceFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

