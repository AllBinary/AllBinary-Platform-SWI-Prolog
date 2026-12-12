% Generated Code Do Not Modify

jclass('JcR', 'JObject', [], [], [], 'org.allbinary.game.testgamedemo', class).

jclass('JcR_attr', 'JObject', [], [], [], 'org.allbinary.game.testgamedemo', class).

jmethod('JcR_attr', s, jclinit, [],
    [nop]).

jmethod('JcR_attr', s, jnew, [],
    [ret(alloc('JcR_attr', jinit_JcR_attr, [], false))]).

jmethod('JcR_attr', i, jinit_JcR_attr, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

jclass('JcR_drawable', 'JObject', [], [], ['testgamedemo_icon' = 0, 'testgamedemo_wait_256_by_256' = 0], 'org.allbinary.game.testgamedemo', class).

jmethod('JcR_drawable', s, jclinit, [],
    [nop,
        set(sf('JcR_drawable', 'testgamedemo_icon'), conv(i, 0x7F020000)),
        set(sf('JcR_drawable', 'testgamedemo_wait_256_by_256'), conv(i, 0x7F020001))]).

jmethod('JcR_drawable', s, jnew, [],
    [ret(alloc('JcR_drawable', jinit_JcR_drawable, [], false))]).

jmethod('JcR_drawable', i, jinit_JcR_drawable, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

jclass('JcR_id', 'JObject', [], [], ['ad_area_bottom' = 0, 'ad_area_left' = 0, 'ad_area_right' = 0, 'ad_area_top' = 0, 'testgamedemo' = 0, 'testgamedemo_gl' = 0], 'org.allbinary.game.testgamedemo', class).

jmethod('JcR_id', s, jclinit, [],
    [nop,
        set(sf('JcR_id', 'ad_area_bottom'), conv(i, 0x7F060002)),
        set(sf('JcR_id', 'ad_area_left'), conv(i, 0x7F060003)),
        set(sf('JcR_id', 'ad_area_right'), conv(i, 0x7F060004)),
        set(sf('JcR_id', 'ad_area_top'), conv(i, 0x7F060001)),
        set(sf('JcR_id', 'testgamedemo'), conv(i, 0x7F060000)),
        set(sf('JcR_id', 'testgamedemo_gl'), conv(i, 0x7F060005))]).

jmethod('JcR_id', s, jnew, [],
    [ret(alloc('JcR_id', jinit_JcR_id, [], false))]).

jmethod('JcR_id', i, jinit_JcR_id, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

jclass('JcR_layout', 'JObject', [], [], ['testgamedemo_ad_overlay_layout' = 0, 'testgamedemo_gl_layout' = 0, 'testgamedemo_layout' = 0], 'org.allbinary.game.testgamedemo', class).

jmethod('JcR_layout', s, jclinit, [],
    [nop,
        set(sf('JcR_layout', 'testgamedemo_ad_overlay_layout'), conv(i, 0x7F030000)),
        set(sf('JcR_layout', 'testgamedemo_gl_layout'), conv(i, 0x7F030001)),
        set(sf('JcR_layout', 'testgamedemo_layout'), conv(i, 0x7F030002))]).

jmethod('JcR_layout', s, jnew, [],
    [ret(alloc('JcR_layout', jinit_JcR_layout, [], false))]).

jmethod('JcR_layout', i, jinit_JcR_layout, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

jclass('JcR_raw', 'JObject', [], [], ['error' = 0, 'licenseinitdata' = 0, 'partner' = 0, 'select' = 0, 'test' = 0, 'testgamedemo_wait_256_by_256' = 0, 'ouya_a' = 0, 'ouya_key' = 0, 'ouya_o' = 0, 'ouya_u' = 0, 'ouya_y' = 0, 'touch_button_128_by_128' = 0, 'touch_button_64_by_64' = 0, 'touch_button_create_128_by_128' = 0, 'touch_button_create_64_by_64' = 0, 'touch_button_down_arrow_128_by_128' = 0, 'touch_button_down_arrow_64_by_64' = 0, 'touch_button_generic_action_128_by_128' = 0, 'touch_button_generic_action_64_by_64' = 0, 'touch_button_join_128_by_128' = 0, 'touch_button_join_64_by_64' = 0, 'touch_button_leave_128_by_128' = 0, 'touch_button_leave_64_by_64' = 0, 'touch_button_login_128_by_128' = 0, 'touch_button_login_64_by_64' = 0, 'touch_button_next_128_by_128' = 0, 'touch_button_next_64_by_64' = 0, 'touch_button_refresh_128_by_128' = 0, 'touch_button_refresh_64_by_64' = 0, 'touch_button_start_128_by_128' = 0, 'touch_button_start_64_by_64' = 0, 'touch_button_add_local_player_128_by_128' = 0, 'touch_button_add_local_player_64_by_64' = 0, 'touch_button_strafe_left_arrow_128_by_128' = 0, 'touch_button_strafe_left_arrow_64_by_64' = 0, 'touch_button_strafe_right_arrow_128_by_128' = 0, 'touch_button_strafe_right_arrow_64_by_64' = 0, 'touch_button_turn_left_arrow_128_by_128' = 0, 'touch_button_turn_left_arrow_64_by_64' = 0, 'touch_button_turn_right_arrow_128_by_128' = 0, 'touch_button_turn_right_arrow_64_by_64' = 0, 'touch_button_up_arrow_128_by_128' = 0, 'touch_button_up_arrow_64_by_64' = 0, 'touch_button_generic_action_arrow_64_by_64' = 0], 'org.allbinary.game.testgamedemo', class).

jmethod('JcR_raw', s, jclinit, [],
    [nop,
        set(sf('JcR_raw', 'error'), conv(i, 0x7F040000)),
        set(sf('JcR_raw', 'licenseinitdata'), conv(i, 0x7F040001)),
        set(sf('JcR_raw', 'partner'), conv(i, 0x7F040002)),
        set(sf('JcR_raw', 'select'), conv(i, 0x7F040003)),
        set(sf('JcR_raw', 'test'), conv(i, 0x7F040004)),
        set(sf('JcR_raw', 'testgamedemo_wait_256_by_256'), conv(i, 0x7F040005)),
        set(sf('JcR_raw', 'ouya_a'), conv(i, 0x7F040012)),
        set(sf('JcR_raw', 'ouya_key'), conv(i, 0x7F040013)),
        set(sf('JcR_raw', 'ouya_o'), conv(i, 0x7F040014)),
        set(sf('JcR_raw', 'ouya_u'), conv(i, 0x7F040015)),
        set(sf('JcR_raw', 'ouya_y'), conv(i, 0x7F040016)),
        set(sf('JcR_raw', 'touch_button_128_by_128'), conv(i, 0x7F040026)),
        set(sf('JcR_raw', 'touch_button_64_by_64'), conv(i, 0x7F040027)),
        set(sf('JcR_raw', 'touch_button_create_128_by_128'), conv(i, 0x7F040028)),
        set(sf('JcR_raw', 'touch_button_create_64_by_64'), conv(i, 0x7F040029)),
        set(sf('JcR_raw', 'touch_button_down_arrow_128_by_128'), conv(i, 0x7F04002A)),
        set(sf('JcR_raw', 'touch_button_down_arrow_64_by_64'), conv(i, 0x7F04002B)),
        set(sf('JcR_raw', 'touch_button_generic_action_128_by_128'), conv(i, 0x7F04002C)),
        set(sf('JcR_raw', 'touch_button_generic_action_64_by_64'), conv(i, 0x7F04002D)),
        set(sf('JcR_raw', 'touch_button_join_128_by_128'), conv(i, 0x7F04002E)),
        set(sf('JcR_raw', 'touch_button_join_64_by_64'), conv(i, 0x7F04002F)),
        set(sf('JcR_raw', 'touch_button_leave_128_by_128'), conv(i, 0x7F040030)),
        set(sf('JcR_raw', 'touch_button_leave_64_by_64'), conv(i, 0x7F040031)),
        set(sf('JcR_raw', 'touch_button_login_128_by_128'), conv(i, 0x7F040032)),
        set(sf('JcR_raw', 'touch_button_login_64_by_64'), conv(i, 0x7F040033)),
        set(sf('JcR_raw', 'touch_button_next_128_by_128'), conv(i, 0x7F040034)),
        set(sf('JcR_raw', 'touch_button_next_64_by_64'), conv(i, 0x7F040035)),
        set(sf('JcR_raw', 'touch_button_refresh_128_by_128'), conv(i, 0x7F040036)),
        set(sf('JcR_raw', 'touch_button_refresh_64_by_64'), conv(i, 0x7F040037)),
        set(sf('JcR_raw', 'touch_button_start_128_by_128'), conv(i, 0x7F040038)),
        set(sf('JcR_raw', 'touch_button_start_64_by_64'), conv(i, 0x7F040039)),
        set(sf('JcR_raw', 'touch_button_add_local_player_128_by_128'), conv(i, 0x7F040038)),
        set(sf('JcR_raw', 'touch_button_add_local_player_64_by_64'), conv(i, 0x7F040039)),
        set(sf('JcR_raw', 'touch_button_strafe_left_arrow_128_by_128'), conv(i, 0x7F04003A)),
        set(sf('JcR_raw', 'touch_button_strafe_left_arrow_64_by_64'), conv(i, 0x7F04003B)),
        set(sf('JcR_raw', 'touch_button_strafe_right_arrow_128_by_128'), conv(i, 0x7F04003C)),
        set(sf('JcR_raw', 'touch_button_strafe_right_arrow_64_by_64'), conv(i, 0x7F04003D)),
        set(sf('JcR_raw', 'touch_button_turn_left_arrow_128_by_128'), conv(i, 0x7F04003E)),
        set(sf('JcR_raw', 'touch_button_turn_left_arrow_64_by_64'), conv(i, 0x7F04003F)),
        set(sf('JcR_raw', 'touch_button_turn_right_arrow_128_by_128'), conv(i, 0x7F040040)),
        set(sf('JcR_raw', 'touch_button_turn_right_arrow_64_by_64'), conv(i, 0x7F040041)),
        set(sf('JcR_raw', 'touch_button_up_arrow_128_by_128'), conv(i, 0x7F040042)),
        set(sf('JcR_raw', 'touch_button_up_arrow_64_by_64'), conv(i, 0x7F040043)),
        set(sf('JcR_raw', 'touch_button_generic_action_arrow_64_by_64'), conv(i, 0x7F040009))]).

jmethod('JcR_raw', s, jnew, [],
    [ret(alloc('JcR_raw', jinit_JcR_raw, [], false))]).

jmethod('JcR_raw', i, jinit_JcR_raw, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

jclass('JcR_string', 'JObject', [], [], ['progressbar_in_title_string' = 0, 'testgamedemo_app_name' = 0], 'org.allbinary.game.testgamedemo', class).

jmethod('JcR_string', s, jclinit, [],
    [nop,
        set(sf('JcR_string', 'progressbar_in_title_string'), conv(i, 0x7F050001)),
        set(sf('JcR_string', 'testgamedemo_app_name'), conv(i, 0x7F050000))]).

jmethod('JcR_string', s, jnew, [],
    [ret(alloc('JcR_string', jinit_JcR_string, [], false))]).

jmethod('JcR_string', i, jinit_JcR_string, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

jmethod('JcR', s, jclinit, [],
    [nop]).

jmethod('JcR', s, jnew, [],
    [ret(alloc('JcR', jinit_JcR, [], false))]).

jmethod('JcR', i, jinit_JcR, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

