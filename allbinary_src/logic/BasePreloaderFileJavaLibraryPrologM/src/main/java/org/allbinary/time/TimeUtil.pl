% Generated Code Do Not Modify

jclass('JcTimeUtil', 'JObject', [], [], ['instance' = null, 'calendar' = null], 'org.allbinary.time', class).

jmethod('JcTimeUtil', s, jclinit, [],
    [nop,
        set(sf('JcTimeUtil', 'instance'), new('JcTimeUtil', [])),
        set(sf('JcTimeUtil', 'calendar'), scall('JcCalendar', jm_getInstance, []))]).

jmethod('JcTimeUtil', s, jnew, [],
    [ret(alloc('JcTimeUtil', jinit_JcTimeUtil, [], false))]).

jmethod('JcTimeUtil', i, jinit_JcTimeUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTimeUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTimeUtil', 'instance'))]).

    
jmethod('JcTimeUtil', i, jm_setCalendar, [l_calendar, l_yearString, l_monthString, l_dayString, l_hourString],
    [nop,
        local(l_year, send(l_yearString, jm_intValue, [])),
        local(l_month, send(l_monthString, jm_intValue, [])),
        local(l_day, send(l_dayString, jm_intValue, [])),
        local(l_hour, send(l_hourString, jm_intValue, [])),
        do(send(l_calendar, jm_set, [l_year, l_month, l_day, l_hour, 0]))]).

    
jmethod('JcTimeUtil', i, jm_setCalendarWithTime, [l_calendar, l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString],
    [nop,
        local(l_year, send(l_yearString, jm_intValue, [])),
        local(l_month, send(l_monthString, jm_intValue, [])),
        local(l_day, send(l_dayString, jm_intValue, [])),
        local(l_hour, send(l_hourString, jm_intValue, [])),
        local(l_minute, send(l_minuteString, jm_intValue, [])),
        local(l_second, send(l_secondString, jm_intValue, [])),
        do(send(l_calendar, jm_set, [l_year, l_month, l_day, l_hour, l_minute, l_second]))]).

    
jmethod('JcTimeUtil', i, jm_setExpirationCalendar, [l_calendar, l_yearsString, l_monthsString, l_daysString, l_hoursString, l_minutesString, l_secondsString],
    [nop,
        local(l_year, bin(i, add, send(l_calendar, jm_get, [sf('JcCalendar', 'YEAR')]), send(l_yearsString, jm_intValue, []))),
        local(l_month, bin(i, add, send(l_calendar, jm_get, [sf('JcCalendar', 'MONTH')]), send(l_monthsString, jm_intValue, []))),
        local(l_day, bin(i, add, send(l_calendar, jm_get, [sf('JcCalendar', 'DAY_OF_MONTH')]), send(l_daysString, jm_intValue, []))),
        local(l_hour, bin(i, add, send(l_calendar, jm_get, [sf('JcCalendar', 'HOUR')]), send(l_hoursString, jm_intValue, []))),
        local(l_minute, bin(i, add, send(l_calendar, jm_get, [sf('JcCalendar', 'MINUTE')]), send(l_minutesString, jm_intValue, []))),
        local(l_second, bin(i, add, send(l_calendar, jm_get, [sf('JcCalendar', 'SECOND')]), send(l_secondsString, jm_intValue, []))),
        do(send(l_calendar, jm_set, [l_year, l_month, l_day, l_hour, l_minute, l_second]))]).

    
jmethod('JcTimeUtil', i, jm_getTotalTime, [l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString],
    [nop,
        local(l_time, send(sf('JcTimeUtil', 'calendar'), jm_getTimeInMillis, [])),
        do(send(this, jm_setExpirationCalendar, [sf('JcTimeUtil', 'calendar'), l_yearString, l_monthString, l_dayString, l_hourString, l_minuteString, l_secondString])),
        local(l_timeDelta, send(sf('JcTimeUtil', 'calendar'), jm_getTimeInMillis, [])),
        ret(bin(l, sub, l_timeDelta, l_time))]).

