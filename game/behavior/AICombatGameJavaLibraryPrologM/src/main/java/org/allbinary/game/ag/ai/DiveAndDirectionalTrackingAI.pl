% Generated Code Do Not Modify

jclass('JcDiveAndDirectionalTrackingAI', 'JcBasicAI', ['JcTrackingEventListenerInterface', 'JcDestroyedEventListenerInterface'], [f_mathUtil = null, f_directionFactory = null, f_gameTickTimeDelayHelper = null, f_timeDelayHelper = null, f_list = null, f_directionalInterface = null, f_velocityInterface = null, f_directionToKeyMap = null, f_initialDropped = false, f_diveP = false, f_directionOfTarget = null, f_MIN_DISTANCE = 0, f_lastTrackingLayerInterface = null, f_artificialIntelligenceInterface = null, f_aiVistor = null, f_lastDirection = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcDiveAndDirectionalTrackingAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', s, jnew, [l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitor],
    [ret(alloc('JcDiveAndDirectionalTrackingAI', jinit_JcDiveAndDirectionalTrackingAI, [l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitor], false))]).

jmethod('JcDiveAndDirectionalTrackingAI', i, jinit_JcDiveAndDirectionalTrackingAI, [l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitor],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_mathUtil), scall('JcMathUtil', jm_getInstance, [])),
        set(fld(this, f_directionFactory), scall('JcDirectionFactory', jm_getInstance, [])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [500])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_directionToKeyMap), arr([sf('JcCanvas', 'LEFT'), sf('JcCanvas', 'DOWN'), sf('JcCanvas', 'UP'), sf('JcCanvas', 'RIGHT')])),
        set(fld(this, f_directionOfTarget), scall('JcDirection', jm_getInstance, [0])),
        set(fld(this, f_MIN_DISTANCE), 40),
        set(fld(this, f_lastTrackingLayerInterface), sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')),
        set(fld(this, f_lastDirection), fld(scall('JcDirectionFactory', jm_getInstance, []), f_NO_DIRECTION)),
        set(fld(this, f_aiVistor), l_visitor),
        set(fld(this, f_artificialIntelligenceInterface), l_artificialIntelligenceInterface),
        local(l_directionalCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
        set(fld(this, f_directionalInterface), send(l_directionalCompositeInterface, jm_getDirectionalInterface, [])),
        local(l_velocityInterfaceCompositeInterface, send(this, jm_getOwnerLayerInterface, [])),
        set(fld(this, f_velocityInterface), send(l_velocityInterfaceCompositeInterface, jm_getVelocityProperties, [])),
        do(send(scall('JcDestroyedEventHandler', jm_getInstance, []), jm_addListenerInterface, [this])),
        do(send(this, jm_init, []))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        if(send(this, jm_isBeyondTarget, []), [
            do(send(this, jm_init, [])),
            do(send(fld(this, f_velocityInterface), jm_zero, []))], []),
        if(not(fld(this, f_diveP)), [
            do(send(this, jm_target, [l_allBinaryLayerManager]))], [
            do(send(this, jm_dive, [])),
            do(send(this, jm_attack, []))]),
        do(send(fld(this, f_list), jm_clear, []))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_init, [],
    [nop,
        set(fld(this, f_diveP), false),
        set(fld(this, f_directionOfTarget), fld(scall('JcDirectionFactory', jm_getInstance, []), f_NOT_BORDERED_WITH)),
        do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_target, [l_allBinaryLayerManager],
    [nop,
        if(eq(send(fld(this, f_list), jm_size, []), 0), [
            ret], []),
        local(l_lastTrackingEvent, send(fld(this, f_list), jm_removeAt, [0])),
        set(fld(this, f_lastTrackingLayerInterface), send(l_lastTrackingEvent, jm_getLayerInterface, [])),
        local(l_layerInterface, fld(this, f_lastTrackingLayerInterface)),
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        local(l_groupArray, send(l_layerInterface, jm_getGroupInterface, [])),
        local(l_ownerGroupArray, send(l_ownerLayerInterface, jm_getGroupInterface, [])),
        if(eq(l_groupArray, l_ownerGroupArray), [
            ret], []),
        local(l_x, send(fld(this, f_lastTrackingLayerInterface), jm_getXP, [])),
        local(l_y, send(fld(this, f_lastTrackingLayerInterface), jm_getYP, [])),
        local(l_yDistance, bin(i, sub, bin(i, sub, send(l_ownerLayerInterface, jm_getYP, []), l_y), send(l_ownerLayerInterface, jm_getHeight, []))),
        local(l_xDistance, bin(i, sub, bin(i, sub, send(l_ownerLayerInterface, jm_getXP, []), l_x), send(l_ownerLayerInterface, jm_getWidth, []))),
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        if(cmp(gt, send(fld(this, f_mathUtil), jm_abs, [l_yDistance]), send(fld(this, f_mathUtil), jm_abs, [l_xDistance])), [
            if(cmp(gt, l_yDistance, fld(this, f_MIN_DISTANCE)), [
                set(fld(this, f_directionOfTarget), fld(l_directionFactory, f_UP))], [
                if(cmp(lt, l_yDistance, neg(i, fld(this, f_MIN_DISTANCE))), [
                set(fld(this, f_directionOfTarget), fld(l_directionFactory, f_DOWN))], [])])], [
            if(cmp(gt, l_xDistance, fld(this, f_MIN_DISTANCE)), [
                set(fld(this, f_directionOfTarget), fld(l_directionFactory, f_LEFT))], [
                if(cmp(lt, l_xDistance, neg(i, fld(this, f_MIN_DISTANCE))), [
                set(fld(this, f_directionOfTarget), fld(l_directionFactory, f_RIGHT))], [])])]),
        if(and(not(fld(this, f_initialDropped)), ne(fld(this, f_directionOfTarget), fld(l_directionFactory, f_NOT_BORDERED_WITH))), [
            do(send(this, jm_drop, []))], []),
        if(fld(this, f_initialDropped), [
            if(or(eq(fld(this, f_directionOfTarget), fld(l_directionFactory, f_UP)), eq(fld(this, f_directionOfTarget), fld(l_directionFactory, f_DOWN))), [
                do(send(this, jm_verticalTargeting, [l_x]))], [
                if(or(eq(fld(this, f_directionOfTarget), fld(l_directionFactory, f_LEFT)), eq(fld(this, f_directionOfTarget), fld(l_directionFactory, f_RIGHT))), [
                do(send(this, jm_horizontalTargeting, [l_y]))], [
                do(send(fld(this, f_artificialIntelligenceInterface), jm_processAI, [l_allBinaryLayerManager]))])])], [])]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_verticalTargeting, [l_x],
    [nop,
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        if(cmp(lt, send(l_ownerLayerInterface, jm_getXP, []), l_x), [
            do(send(this, jm_moveRight, []))], []),
        if(cmp(gt, send(l_ownerLayerInterface, jm_getXP, []), l_x), [
            do(send(this, jm_moveLeft, []))], []),
        if(and(cmp(gt, send(l_ownerLayerInterface, jm_getXP, []), bin(i, sub, l_x, 3)), cmp(lt, send(l_ownerLayerInterface, jm_getXP, []), bin(i, add, l_x, 3))), [
            do(send(this, jm_setDive, []))], [])]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_horizontalTargeting, [l_y],
    [nop,
        local(l_ownerLayerInterface, send(this, jm_getOwnerLayerInterface, [])),
        if(cmp(lt, send(l_ownerLayerInterface, jm_getYP, []), l_y), [
            do(send(this, jm_moveDown, []))], []),
        if(cmp(gt, send(l_ownerLayerInterface, jm_getYP, []), l_y), [
            do(send(this, jm_moveUp, []))], []),
        if(and(cmp(gt, send(l_ownerLayerInterface, jm_getYP, []), bin(i, sub, l_y, 3)), cmp(lt, send(l_ownerLayerInterface, jm_getYP, []), bin(i, add, l_y, 3))), [
            do(send(this, jm_setDive, []))], [])]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_setDive, [],
    [nop,
        set(fld(this, f_diveP), true),
        do(send(fld(this, f_velocityInterface), jm_zero, [])),
        do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_removeListener, [this]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_moveRight, [],
    [nop,
        do(send(this, jm_setLastDirection, [fld(fld(this, f_directionFactory), f_RIGHT)])),
        do(send(fld(this, f_directionalInterface), jm_setFrameByDirection, [fld(this, f_lastDirection)])),
        do(send(fld(this, f_aiVistor), jm_visit, [this]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_moveLeft, [],
    [nop,
        do(send(this, jm_setLastDirection, [fld(fld(this, f_directionFactory), f_LEFT)])),
        do(send(fld(this, f_directionalInterface), jm_setFrameByDirection, [fld(this, f_lastDirection)])),
        do(send(fld(this, f_aiVistor), jm_visit, [this]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_moveDown, [],
    [nop,
        do(send(this, jm_setLastDirection, [fld(fld(this, f_directionFactory), f_DOWN)])),
        do(send(fld(this, f_directionalInterface), jm_setFrameByDirection, [fld(this, f_lastDirection)])),
        do(send(fld(this, f_aiVistor), jm_visit, [this]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_moveUp, [],
    [nop,
        do(send(this, jm_setLastDirection, [fld(fld(this, f_directionFactory), f_UP)])),
        do(send(fld(this, f_directionalInterface), jm_setFrameByDirection, [fld(this, f_lastDirection)])),
        do(send(fld(this, f_aiVistor), jm_visit, [this]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_dive, [],
    [nop,
        do(send(fld(this, f_directionalInterface), jm_setFrameByDirection, [fld(this, f_directionOfTarget)])),
        do(send(fld(this, f_aiVistor), jm_visit, [this]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_attack, [],
    [nop,
        do(sup(this, 'JcBasicAI', jm_processKeyAI, [sf('JcCanvas', 'KEY_NUM1')]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_drop, [],
    [nop,
        if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
            set(fld(this, f_initialDropped), true),
            do(send(fld(this, f_aiVistor), jm_visit, [this]))], [])]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_isBeyondTarget, [],
    [nop,
        if(eq(fld(this, f_directionOfTarget), fld(fld(this, f_directionFactory), f_DOWN)), [
            if(cmp(gt, send(send(this, jm_getOwnerLayerInterface, []), jm_getYP, []), bin(i, add, send(fld(this, f_lastTrackingLayerInterface), jm_getYP, []), fld(this, f_MIN_DISTANCE))), [
                ret(true)], [
                ret(false)])], [
            if(eq(fld(this, f_directionOfTarget), fld(fld(this, f_directionFactory), f_UP)), [
            if(cmp(lt, send(send(this, jm_getOwnerLayerInterface, []), jm_getYP, []), bin(i, add, send(fld(this, f_lastTrackingLayerInterface), jm_getYP, []), fld(this, f_MIN_DISTANCE))), [
                ret(true)], [
                ret(false)])], [
            if(eq(fld(this, f_directionOfTarget), fld(fld(this, f_directionFactory), f_RIGHT)), [
            if(cmp(gt, send(send(this, jm_getOwnerLayerInterface, []), jm_getXP, []), bin(i, add, send(fld(this, f_lastTrackingLayerInterface), jm_getXP, []), fld(this, f_MIN_DISTANCE))), [
                ret(true)], [
                ret(false)])], [
            if(eq(fld(this, f_directionOfTarget), fld(fld(this, f_directionFactory), f_LEFT)), [
            if(cmp(lt, send(send(this, jm_getOwnerLayerInterface, []), jm_getXP, []), bin(i, add, send(fld(this, f_lastTrackingLayerInterface), jm_getXP, []), fld(this, f_MIN_DISTANCE))), [
                ret(true)], [
                ret(false)])], [
            ret(false)])])])])]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_onMovement, [l_trackingEvent],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_trackingEvent]))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_onDestroyed, [l_destroyedEvent],
    [nop,
        if(eq(send(this, jm_getOwnerLayerInterface, []), send(l_destroyedEvent, jm_getLayerInterface, [])), [
            do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_removeListener, [this])),
            do(send(scall('JcDestroyedEventHandler', jm_getInstance, []), jm_removeListener, [this]))], [])]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_setLastDirection, [l_lastDirection],
    [nop,
        set(fld(this, f_lastDirection), l_lastDirection),
        local(l_value, send(send(this, jm_getLastDirection, []), jm_getValue, [])),
        if(cmp(lt, l_value, 4), [
            do(sup(this, 'JcBasicAI', jm_setLastKey, [idx(fld(this, f_directionToKeyMap), l_value)]))], [])]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_setLastKey, [l_lastKey],
    [nop,
        do(sup(this, 'JcBasicAI', jm_setLastKey, [l_lastKey])),
        if(eq(send(this, jm_getLastKey, []), sf('JcCanvas', 'LEFT')), [
            set(fld(this, f_lastDirection), fld(scall('JcDirectionFactory', jm_getInstance, []), f_LEFT))], [
            if(eq(send(this, jm_getLastKey, []), sf('JcCanvas', 'DOWN')), [
            set(fld(this, f_lastDirection), fld(scall('JcDirectionFactory', jm_getInstance, []), f_DOWN))], [
            if(eq(send(this, jm_getLastKey, []), sf('JcCanvas', 'UP')), [
            set(fld(this, f_lastDirection), fld(scall('JcDirectionFactory', jm_getInstance, []), f_UP))], [
            if(eq(send(this, jm_getLastKey, []), sf('JcCanvas', 'RIGHT')), [
            set(fld(this, f_lastDirection), fld(scall('JcDirectionFactory', jm_getInstance, []), f_RIGHT))], [])])])])]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_getLastDirection, [],
    [nop,
        ret(fld(this, f_lastDirection))]).

    
jmethod('JcDiveAndDirectionalTrackingAI', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcBasicAI', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [" LastDirection: "])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(this, jm_getLastDirection, [])])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

