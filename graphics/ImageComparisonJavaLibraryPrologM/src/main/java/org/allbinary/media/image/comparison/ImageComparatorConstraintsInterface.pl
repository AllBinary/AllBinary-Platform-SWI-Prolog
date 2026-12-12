% Generated Code Do Not Modify

jclass('JcImageComparatorConstraintsInterface', 'JObject', [], [], [], 'org.allbinary.media.image.comparison', interface).

jmethod('JcImageComparatorConstraintsInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcImageComparatorConstraintsInterface', i, jm_getMaxNonMatchingPixelDeltas, [],
    [abstract('JcImageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas')]).

    
jmethod('JcImageComparatorConstraintsInterface', i, jm_isCollisionWithAvoidRectangles, [l_rectangle],
    [ret(overload(this, [jm_isCollisionWithAvoidRectangles__1, jm_isCollisionWithAvoidRectangles__2], [['L:JcRectangle'], ['L:JcGPoint']], [l_rectangle]))]).

jmethod('JcImageComparatorConstraintsInterface', i, jm_isCollisionWithAvoidRectangles__1, [l_rectangle],
    [abstract('JcImageComparatorConstraintsInterface.isCollisionWithAvoidRectangles')]).

    
jmethod('JcImageComparatorConstraintsInterface', i, jm_isCollisionWithAvoidRectangles__2, [l_point],
    [abstract('JcImageComparatorConstraintsInterface.isCollisionWithAvoidRectangles')]).

    
jmethod('JcImageComparatorConstraintsInterface', i, jm_isColorAllowed, [l_frame, l_point, l_color],
    [abstract('JcImageComparatorConstraintsInterface.isColorAllowed')]).

    
jmethod('JcImageComparatorConstraintsInterface', i, jm_isImageValid, [l_bufferedImage],
    [abstract('JcImageComparatorConstraintsInterface.isImageValid')]).

    
jmethod('JcImageComparatorConstraintsInterface', i, jm_isFrameAllowed, [l_frame],
    [abstract('JcImageComparatorConstraintsInterface.isFrameAllowed')]).

