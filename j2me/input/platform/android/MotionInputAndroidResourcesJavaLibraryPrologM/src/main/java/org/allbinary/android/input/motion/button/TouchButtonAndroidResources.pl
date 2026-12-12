% Generated Code Do Not Modify

jclass('JcTouchButtonAndroidResources', 'JcInit', [], [], [], 'org.allbinary.android.input.motion.button', class).

jmethod('JcTouchButtonAndroidResources', s, jclinit, [],
    [nop,
        do(scall('JcInit', jclinit, []))]).

jmethod('JcTouchButtonAndroidResources', s, jnew, [],
    [ret(alloc('JcTouchButtonAndroidResources', jinit_JcTouchButtonAndroidResources, [], false))]).

jmethod('JcTouchButtonAndroidResources', i, jinit_JcTouchButtonAndroidResources, [],
    [do(nv(this, 'JcInit', jinit_JcInit, []))]).

    
jmethod('JcTouchButtonAndroidResources', i, jm_init, [],
    [nop,
        local(l_resourceUtil, scall('JcResourceUtil', jm_getInstance, [])),
        local(l_androidResources, scall('JcAndroidResources', jm_getInstance, [])),
        local(l_RESOURCE_STRING_ARRAY, arr([scall('JcTouchButtonBlankResource', jm_getInstance, []), scall('JcTouchButtonGenericActionResource', jm_getInstance, []), scall('JcTouchButtonStartResource', jm_getInstance, []), scall('JcTouchButtonUpResource', jm_getInstance, []), scall('JcTouchButtonDownResource', jm_getInstance, []), scall('JcTouchButtonTurnLeftResource', jm_getInstance, []), scall('JcTouchButtonTurnRightResource', jm_getInstance, []), scall('JcTouchButtonStrafeLeftResource', jm_getInstance, []), scall('JcTouchButtonStrafeRightResource', jm_getInstance, [])])),
        local(l_RESOURCE_ARRAY, newarr([alen(l_RESOURCE_STRING_ARRAY)], 0)),
        if(eq(fld(scall('JcCommonButtons', jm_getInstance, []), f_STANDARD_BUTTON_SIZE), 128), [
            set(idx(l_RESOURCE_ARRAY, 0), fld(fld(l_androidResources, f_raw), f_touch_button_128_by_128)),
            set(idx(l_RESOURCE_ARRAY, 1), fld(fld(l_androidResources, f_raw), f_touch_button_generic_action_128_by_128)),
            set(idx(l_RESOURCE_ARRAY, 2), fld(fld(l_androidResources, f_raw), f_touch_button_start_128_by_128)),
            set(idx(l_RESOURCE_ARRAY, 3), fld(fld(l_androidResources, f_raw), f_touch_button_up_arrow_128_by_128)),
            set(idx(l_RESOURCE_ARRAY, 4), fld(fld(l_androidResources, f_raw), f_touch_button_down_arrow_128_by_128)),
            set(idx(l_RESOURCE_ARRAY, 5), fld(fld(l_androidResources, f_raw), f_touch_button_turn_left_arrow_128_by_128)),
            set(idx(l_RESOURCE_ARRAY, 6), fld(fld(l_androidResources, f_raw), f_touch_button_turn_right_arrow_128_by_128)),
            set(idx(l_RESOURCE_ARRAY, 7), fld(fld(l_androidResources, f_raw), f_touch_button_strafe_left_arrow_128_by_128)),
            set(idx(l_RESOURCE_ARRAY, 8), fld(fld(l_androidResources, f_raw), f_touch_button_strafe_right_arrow_128_by_128)),
            if(send(send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, []), jm_isOverScan, []), [
                do(send(l_resourceUtil, jm_addResource, [fld(idx(l_RESOURCE_STRING_ARRAY, 2), f_HINT), fld(fld(l_androidResources, f_raw), f_ouya_o)]))], [])], [
            set(idx(l_RESOURCE_ARRAY, 0), fld(fld(l_androidResources, f_raw), f_touch_button_64_by_64)),
            set(idx(l_RESOURCE_ARRAY, 1), fld(fld(l_androidResources, f_raw), f_touch_button_generic_action_64_by_64)),
            set(idx(l_RESOURCE_ARRAY, 2), fld(fld(l_androidResources, f_raw), f_touch_button_start_64_by_64)),
            set(idx(l_RESOURCE_ARRAY, 3), fld(fld(l_androidResources, f_raw), f_touch_button_up_arrow_64_by_64)),
            set(idx(l_RESOURCE_ARRAY, 4), fld(fld(l_androidResources, f_raw), f_touch_button_down_arrow_64_by_64)),
            set(idx(l_RESOURCE_ARRAY, 5), fld(fld(l_androidResources, f_raw), f_touch_button_turn_left_arrow_64_by_64)),
            set(idx(l_RESOURCE_ARRAY, 6), fld(fld(l_androidResources, f_raw), f_touch_button_turn_right_arrow_64_by_64)),
            set(idx(l_RESOURCE_ARRAY, 7), fld(fld(l_androidResources, f_raw), f_touch_button_strafe_left_arrow_64_by_64)),
            set(idx(l_RESOURCE_ARRAY, 8), fld(fld(l_androidResources, f_raw), f_touch_button_strafe_right_arrow_64_by_64))]),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_RESOURCE_ARRAY)), [do(pre(l_index, i, 1))], [
            do(send(l_resourceUtil, jm_addResource, [fld(idx(l_RESOURCE_STRING_ARRAY, l_index), f_RESOURCE), idx(l_RESOURCE_ARRAY, l_index)]))])]).

