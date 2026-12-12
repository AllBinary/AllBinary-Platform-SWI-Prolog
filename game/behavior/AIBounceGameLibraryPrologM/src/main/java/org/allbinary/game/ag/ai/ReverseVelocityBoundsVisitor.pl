% Generated Code Do Not Modify

jclass('JcReverseVelocityBoundsVisitor', 'JObject', ['JcBoundsVisitorInterface'], [f_logUtil = null, f_velocityInterface = null, f_layerInterface = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcReverseVelocityBoundsVisitor', s, jclinit, [],
    [nop]).

    
jmethod('JcReverseVelocityBoundsVisitor', s, jnew, [l_layerInterface],
    [ret(alloc('JcReverseVelocityBoundsVisitor', jinit_JcReverseVelocityBoundsVisitor, [l_layerInterface], false))]).

jmethod('JcReverseVelocityBoundsVisitor', i, jinit_JcReverseVelocityBoundsVisitor, [l_layerInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_layerInterface), l_layerInterface),
        local(l_velocityInterfaceCompositeInterface, l_layerInterface),
        set(fld(this, f_velocityInterface), send(l_velocityInterfaceCompositeInterface, jm_getVelocityProperties, []))]).

    
jmethod('JcReverseVelocityBoundsVisitor', i, jm_getX, [],
    [nop,
        ret(send(fld(this, f_layerInterface), jm_getXP, []))]).

    
jmethod('JcReverseVelocityBoundsVisitor', i, jm_getY, [],
    [nop,
        ret(send(fld(this, f_layerInterface), jm_getYP, []))]).

    
jmethod('JcReverseVelocityBoundsVisitor', i, jm_minX, [],
    [nop,
        if(cmp(lt, send(send(fld(this, f_velocityInterface), jm_getVelocityXBasicDecimalP, []), jm_getUnscaled, []), 0), [
            do(send(send(fld(this, f_velocityInterface), jm_getVelocityXBasicDecimalP, []), jm_multiplyint, [neg(i, 1)]))], [])]).

    
jmethod('JcReverseVelocityBoundsVisitor', i, jm_maxX, [],
    [nop,
        if(cmp(gt, send(send(fld(this, f_velocityInterface), jm_getVelocityXBasicDecimalP, []), jm_getUnscaled, []), 0), [
            do(send(send(fld(this, f_velocityInterface), jm_getVelocityXBasicDecimalP, []), jm_multiplyint, [neg(i, 1)]))], [])]).

    
jmethod('JcReverseVelocityBoundsVisitor', i, jm_minY, [],
    [nop,
        if(cmp(lt, send(send(fld(this, f_velocityInterface), jm_getVelocityYBasicDecimalP, []), jm_getUnscaled, []), 0), [
            do(send(send(fld(this, f_velocityInterface), jm_getVelocityYBasicDecimalP, []), jm_multiplyint, [neg(i, 1)]))], [])]).

    
jmethod('JcReverseVelocityBoundsVisitor', i, jm_maxY, [],
    [nop,
        if(cmp(gt, send(send(fld(this, f_velocityInterface), jm_getVelocityYBasicDecimalP, []), jm_getUnscaled, []), 0), [
            do(send(send(fld(this, f_velocityInterface), jm_getVelocityYBasicDecimalP, []), jm_multiplyint, [neg(i, 1)]))], [])]).

