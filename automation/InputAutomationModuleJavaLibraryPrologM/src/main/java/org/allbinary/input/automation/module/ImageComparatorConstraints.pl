% Generated Code Do Not Modify

jclass('JcImageComparatorConstraints', 'JObject', ['JcImageComparatorConstraintsInterface'], [f_logUtil = null, f_avoidVector = null, f_maxNonMatchingPixelDeltas = 0, f_doImageComparisonEveryNthFrame = 0], [], 'org.allbinary.input.automation.module', class).

jmethod('JcImageComparatorConstraints', s, jclinit, [],
    [nop]).

    
jmethod('JcImageComparatorConstraints', s, jnew, [l_doImageComparisonEveryNthFrame],
    [ret(alloc('JcImageComparatorConstraints', jinit_JcImageComparatorConstraints, [l_doImageComparisonEveryNthFrame], false))]).

jmethod('JcImageComparatorConstraints', i, jinit_JcImageComparatorConstraints, [l_doImageComparisonEveryNthFrame],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_doImageComparisonEveryNthFrame), l_doImageComparisonEveryNthFrame),
        do(send(this, jm_setAvoidVector, [new('JcBasicArrayListD', [])]))]).

    
jmethod('JcImageComparatorConstraints', i, jm_getAvoidVector, [],
    [nop,
        ret(fld(this, f_avoidVector))]).

    
jmethod('JcImageComparatorConstraints', i, jm_isColorAllowed, [l_frame, l_point, l_color],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcImageComparatorConstraints', i, jm_isCollisionWithAvoidRectangles, [l_rectangle],
    [ret(overload(this, [jm_isCollisionWithAvoidRectangles__1, jm_isCollisionWithAvoidRectangles__2], [['L:JcRectangle'], ['L:JcGPoint']], [l_rectangle]))]).

jmethod('JcImageComparatorConstraints', i, jm_isCollisionWithAvoidRectangles__1, [l_rectangle],
    [nop,
        local(l_isCollsionWithAvoidRectangles, false),
        local(l_avoidVector, send(this, jm_getAvoidVector, [])),
        local(l_size, send(l_avoidVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_avoidRectangle, send(l_avoidVector, jm_get, [l_index])),
            if(scall('JcRectangleCollisionUtil', jm_isCollision, [l_avoidRectangle, l_rectangle]), [
                set(l_isCollsionWithAvoidRectangles, true)], [])]),
        ret(l_isCollsionWithAvoidRectangles)]).

    
jmethod('JcImageComparatorConstraints', i, jm_isCollisionWithAvoidRectangles__2, [l_point],
    [nop,
        local(l_isCollsionWithAvoidRectangles, false),
        local(l_avoidVector, send(this, jm_getAvoidVector, [])),
        local(l_size, send(l_avoidVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_avoidRectangle, send(l_avoidVector, jm_get, [l_index])),
            if(scall('JcRectangleCollisionUtil', jm_isCollision, [l_avoidRectangle, l_point]), [
                set(l_isCollsionWithAvoidRectangles, true),
                break], [])]),
        ret(l_isCollsionWithAvoidRectangles)]).

    
jmethod('JcImageComparatorConstraints', i, jm_setAvoidVector, [l_avoidVector],
    [nop,
        set(fld(this, f_avoidVector), l_avoidVector)]).

    
jmethod('JcImageComparatorConstraints', i, jm_getMaxNonMatchingPixelDeltas, [],
    [nop,
        ret(fld(this, f_maxNonMatchingPixelDeltas))]).

    
jmethod('JcImageComparatorConstraints', i, jm_setMaxNonMatchingPixelDeltas, [l_maxNonMatchingPixelDeltas],
    [nop,
        set(fld(this, f_maxNonMatchingPixelDeltas), l_maxNonMatchingPixelDeltas)]).

    
jmethod('JcImageComparatorConstraints', i, jm_isFrameAllowed, [l_frame],
    [nop,
        local(l_remainder, bin(i, rem, bin(i, add, l_frame, 1), fld(this, f_doImageComparisonEveryNthFrame))),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(cat(str(cat(str(" Frame: "), str(l_frame))), str(" remainder: "))), str(l_remainder))), str(" this.doImageComparisonEveryNthFrame: "))), str(fld(this, f_doImageComparisonEveryNthFrame))), this, "isCollisionWithAvoidRectangles"])),
        if(eq(l_remainder, 0), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcImageComparatorConstraints', i, jm_isImageValid, [l_bufferedImage],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcImageComparatorConstraints', i, jm_log, [],
    [nop,
        local(l_avoidVector, send(this, jm_getAvoidVector, [])),
        local(l_size, send(l_avoidVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_avoidRectangle, send(l_avoidVector, jm_get, [l_index])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Avoid Rectangle: "), str(l_avoidRectangle)), this, "log"]))])]).

