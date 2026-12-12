% Generated Code Do Not Modify

jclass('JcTimeTypeTest', 'JObject', [], [], [], 'org.allbinary.time', class).

jclass('JcTimeTypeTest_TestableTimeTypeUtil', 'JcTimeTypeUtil', [], [f_hour = 0], [], 'org.allbinary.time', class).

jmethod('JcTimeTypeTest_TestableTimeTypeUtil', s, jclinit, [],
    [nop,
        do(scall('JcTimeTypeUtil', jclinit, []))]).

        
jmethod('JcTimeTypeTest_TestableTimeTypeUtil', s, jnew, [l_hour],
    [ret(alloc('JcTimeTypeTest_TestableTimeTypeUtil', jinit_JcTimeTypeTest_TestableTimeTypeUtil, [l_hour], false))]).

jmethod('JcTimeTypeTest_TestableTimeTypeUtil', i, jinit_JcTimeTypeTest_TestableTimeTypeUtil, [l_hour],
    [nop,
        do(nv(this, 'JcTimeTypeUtil', jinit_JcTimeTypeUtil, [])),
            set(fld(this, f_hour), l_hour)]).

        
jmethod('JcTimeTypeTest_TestableTimeTypeUtil', i, jm_getHourOfDay, [],
    [nop,
            ret(fld(this, f_hour))]).

jmethod('JcTimeTypeTest', s, jclinit, [],
    [nop]).

jmethod('JcTimeTypeTest', s, jnew, [],
    [ret(alloc('JcTimeTypeTest', jinit_JcTimeTypeTest, [], false))]).

jmethod('JcTimeTypeTest', i, jinit_JcTimeTypeTest, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTimeTypeTest', s, jm_millisForHourLocal, [l_hour],
    [nop,
        local(l_cal, scall('JcCalendar', jm_getInstance, [])),
        do(send(l_cal, jm_set, [sf('JcCalendar', 'HOUR_OF_DAY'), l_hour])),
        do(send(l_cal, jm_set, [sf('JcCalendar', 'MINUTE'), 0])),
        do(send(l_cal, jm_set, [sf('JcCalendar', 'SECOND'), 0])),
        do(send(l_cal, jm_set, [sf('JcCalendar', 'MILLISECOND'), 0])),
        ret(send(l_cal, jm_getTimeInMillis, []))]).

    
jmethod('JcTimeTypeTest', i, jm_isNight_returnsTrue_for_hours_less_than_6, [],
    [nop,
        foreach(l_h, arr([0, 1, 2, 3, 4, 5]), [
            local(l_util, new('JcTimeTypeTest_TestableTimeTypeUtil', [l_h])),
            do(scall('JcAssertions', jm_assertTrue, [send(l_util, jm_isNight, []), cat(str("Expected night for hour="), str(l_h))]))])]).

    
jmethod('JcTimeTypeTest', i, jm_isNight_returnsTrue_for_hours_greater_than_18, [],
    [nop,
        foreach(l_h, arr([19, 20, 21, 22, 23]), [
            local(l_util, new('JcTimeTypeTest_TestableTimeTypeUtil', [l_h])),
            do(scall('JcAssertions', jm_assertTrue, [send(l_util, jm_isNight, []), cat(str("Expected night for hour="), str(l_h))]))])]).

    
jmethod('JcTimeTypeTest', i, jm_isNight_returnsFalse_for_boundary_hours_6_and_18, [],
    [nop,
        foreach(l_h, arr([6, 18]), [
            local(l_util, new('JcTimeTypeTest_TestableTimeTypeUtil', [l_h])),
            do(scall('JcAssertions', jm_assertFalse, [send(l_util, jm_isNight, []), cat(str("Expected day for boundary hour="), str(l_h))]))])]).

    
jmethod('JcTimeTypeTest', i, jm_getNightOrDay_returns_expected_label, [],
    [nop,
        local(l_nightUtil, new('JcTimeTypeTest_TestableTimeTypeUtil', [0])),
        do(scall('JcAssertions', jm_assertEquals, [fld(l_nightUtil, f_NIGHT), send(l_nightUtil, jm_getNightOrDay, [])])),
        local(l_dayUtil, new('JcTimeTypeTest_TestableTimeTypeUtil', [12])),
        do(scall('JcAssertions', jm_assertEquals, [fld(l_dayUtil, f_DAY), send(l_dayUtil, jm_getNightOrDay, [])]))]).

    
jmethod('JcTimeTypeTest', i, jm_getHourOfDay_long_converts_epoch_to_local_hour, [],
    [nop,
        local(l_util, new('JcTimeTypeUtil', [])),
        foreach(l_h, arr([0, 6, 12, 18, 23]), [
            local(l_millis, scall('JcTimeTypeTest', jm_millisForHourLocal, [l_h])),
            do(scall('JcAssertions', jm_assertEquals, [l_h, send(l_util, jm_getHourOfDay, [l_millis]), cat(str("Hour mismatch for h="), str(l_h))]))])]).

    
jmethod('JcTimeTypeTest', i, jm_isNight_long_expected_ranges, [],
    [nop,
        local(l_util, new('JcTimeTypeUtil', [])),
        foreach(l_h, arr([0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23]), [
            local(l_millis, scall('JcTimeTypeTest', jm_millisForHourLocal, [l_h])),
            do(scall('JcAssertions', jm_assertTrue, [send(l_util, jm_isNight, [l_millis]), cat(str("Expected night for hour="), str(l_h))]))]),
        foreach(l_h, arr([6, 7, 12, 18]), [
            local(l_millis, scall('JcTimeTypeTest', jm_millisForHourLocal, [l_h])),
            do(scall('JcAssertions', jm_assertFalse, [send(l_util, jm_isNight, [l_millis]), cat(str("Expected day for hour="), str(l_h))]))])]).

    
jmethod('JcTimeTypeTest', i, jm_getNightOrDay_long_consistency, [],
    [nop,
        local(l_util, new('JcTimeTypeUtil', [])),
        local(l_nightMillis, scall('JcTimeTypeTest', jm_millisForHourLocal, [0])),
        local(l_dayMillis, scall('JcTimeTypeTest', jm_millisForHourLocal, [12])),
        do(scall('JcAssertions', jm_assertEquals, [fld(l_util, f_NIGHT), send(l_util, jm_getNightOrDay, [l_nightMillis])])),
        do(scall('JcAssertions', jm_assertEquals, [fld(l_util, f_DAY), send(l_util, jm_getNightOrDay, [l_dayMillis])]))]).

    
jmethod('JcTimeTypeTest', i, jm_boundaries_day_for_long_based_api, [],
    [nop,
        local(l_util, new('JcTimeTypeUtil', [])),
        foreach(l_h, arr([6, 18]), [
            local(l_millis, scall('JcTimeTypeTest', jm_millisForHourLocal, [l_h])),
            do(scall('JcAssertions', jm_assertFalse, [send(l_util, jm_isNight, [l_millis])])),
            do(scall('JcAssertions', jm_assertEquals, [fld(l_util, f_DAY), send(l_util, jm_getNightOrDay, [l_millis])]))])]).

    
jmethod('JcTimeTypeTest', i, jm_constants_accessible_and_stable, [],
    [nop,
        local(l_util, new('JcTimeTypeUtil', [])),
        do(scall('JcAssertions', jm_assertEquals, ["Night", fld(l_util, f_NIGHT)])),
        do(scall('JcAssertions', jm_assertEquals, ["Day", fld(l_util, f_DAY)]))]).

    
jmethod('JcTimeTypeTest', i, jm_getInstance_returns_same_singleton, [],
    [nop,
        local(l_a, scall('JcTimeTypeUtil', jm_getInstance, [])),
        local(l_b, scall('JcTimeTypeUtil', jm_getInstance, [])),
        do(scall('JcAssertions', jm_assertSame, [l_a, l_b]))]).

