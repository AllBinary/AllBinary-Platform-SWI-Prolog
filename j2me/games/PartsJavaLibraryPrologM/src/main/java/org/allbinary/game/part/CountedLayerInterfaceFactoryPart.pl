% Generated Code Do Not Modify

jclass('JcCountedLayerInterfaceFactoryPart', 'JObject', ['JcPartInterface', 'JcUpdateMyFontInterface'], [f_updateMyFontProcessor = null, f_myFontProcessor = null, f_animationInterface = null, f_total = 0, f_totalString = null, f_xOffset = 0, f_countedPickedUpLayerInterfaceFactory = null, f_primitiveLongUtil = null], ['NULL_COUNTED_LAYER_INTERFACE_FACTORY' = null], 'org.allbinary.game.part', class).

jmethod('JcCountedLayerInterfaceFactoryPart', s, jclinit, [],
    [nop,
        set(sf('JcCountedLayerInterfaceFactoryPart', 'NULL_COUNTED_LAYER_INTERFACE_FACTORY'), new('JcCountedLayerInterfaceFactoryPart', [0, sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')]))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', s, jnew, [l_total, l_countedPickedUpLayerInterfaceFactory],
    [ret(alloc('JcCountedLayerInterfaceFactoryPart', jinit_JcCountedLayerInterfaceFactoryPart, [l_total, l_countedPickedUpLayerInterfaceFactory], false))]).

jmethod('JcCountedLayerInterfaceFactoryPart', i, jinit_JcCountedLayerInterfaceFactoryPart, [l_total, l_countedPickedUpLayerInterfaceFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_animationInterface), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_totalString), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_CHAR_ARRAY)),
        set(fld(this, f_countedPickedUpLayerInterfaceFactory), sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [1000])),
        do(send(this, jm_init, [l_total, l_countedPickedUpLayerInterfaceFactory]))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        do(send(this, jm_setXOffset, [bin(i, add, send(l_font, jm_charsWidth, [fld(this, f_totalString), 0, send(fld(this, f_primitiveLongUtil), jm_getCurrentTotalDigits, [])]), bin(i, shr, send(l_font, jm_getSize, []), 1))])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_init, [l_total, l_countedPickedUpLayerInterfaceFactory],
    [nop,
        do(send(this, jm_setCountedPickedUpLayerInterfaceFactory, [l_countedPickedUpLayerInterfaceFactory])),
        set(fld(this, f_total), l_total)]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_getInstance, [l_hashtable, l_x, l_y, l_z],
    [nop,
        if(cmp(gt, fld(this, f_total), 0), [
            do(send(this, jm_setTotal, [bin(i, sub, fld(this, f_total), 1)])),
            ret(send(send(this, jm_getCountedPickedUpLayerInterfaceFactory, []), jm_getNextInstance, [l_hashtable, l_x, l_y, l_z]))], [
            throw(new('JcException', ["No more left. Could use a listener to automatically remove"]))])]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_getTotal, [],
    [nop,
        ret(fld(this, f_total))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_setTotal, [l_total],
    [nop,
        set(fld(this, f_total), l_total),
        set(fld(this, f_totalString), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [l_total])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics]))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_paintThreed, [l_graphics],
    [nop]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_getAnimationInterface, [],
    [nop,
        ret(fld(this, f_animationInterface))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_setAnimationInterface, [l_animationInterface],
    [nop,
        set(fld(this, f_animationInterface), l_animationInterface)]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_getXOffset, [],
    [nop,
        ret(fld(this, f_xOffset))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_setXOffset, [l_totalStringWidth],
    [nop,
        set(fld(this, f_xOffset), l_totalStringWidth)]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_getTotalString, [],
    [nop,
        ret(fld(this, f_totalString))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_getCountedPickedUpLayerInterfaceFactory, [],
    [nop,
        ret(fld(this, f_countedPickedUpLayerInterfaceFactory))]).

    
jmethod('JcCountedLayerInterfaceFactoryPart', i, jm_setCountedPickedUpLayerInterfaceFactory, [l_countedPickedUpLayerInterfaceFactory],
    [nop,
        set(fld(this, f_countedPickedUpLayerInterfaceFactory), l_countedPickedUpLayerInterfaceFactory)]).

