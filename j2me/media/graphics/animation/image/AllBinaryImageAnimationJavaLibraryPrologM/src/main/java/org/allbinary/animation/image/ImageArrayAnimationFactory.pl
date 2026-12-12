% Generated Code Do Not Modify

jclass('JcImageArrayAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_dx = 0, f_dy = 0, f_imageArray = null, f_animationBehaviorFactory = null], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArrayAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcImageArrayAnimationFactory', s, jnew, [l_imageArray, l_dx, l_dy, l_animationBehaviorFactory],
    [ret(alloc('JcImageArrayAnimationFactory', jinit_JcImageArrayAnimationFactory, [l_imageArray, l_dx, l_dy, l_animationBehaviorFactory], false))]).

jmethod('JcImageArrayAnimationFactory', i, jinit_JcImageArrayAnimationFactory, [l_imageArray, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_dx), 0),
        set(fld(this, f_dy), 0),
        set(fld(this, f_imageArray), l_imageArray),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcImageArrayAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        if(or(ne(fld(this, f_dx), 0), ne(fld(this, f_dy), 0)), [
            ret(new('JcAdjustedImageArrayAnimation', [fld(this, f_imageArray), fld(this, f_dx), fld(this, f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcImageArrayAnimation', [fld(this, f_imageArray), scall('JcAnimationBehavior', jm_getInstance, [])]))])]).

    
jmethod('JcImageArrayAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

