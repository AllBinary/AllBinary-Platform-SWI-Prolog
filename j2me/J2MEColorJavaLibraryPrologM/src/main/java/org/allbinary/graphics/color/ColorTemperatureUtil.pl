% Generated Code Do Not Modify

jclass('JcColorTemperatureUtil', 'JObject', [], [f_basicColorFactory = null], ['instance' = null], 'org.allbinary.graphics.color', class).

jmethod('JcColorTemperatureUtil', s, jclinit, [],
    [nop,
        set(sf('JcColorTemperatureUtil', 'instance'), new('JcColorTemperatureUtil', []))]).

jmethod('JcColorTemperatureUtil', s, jnew, [],
    [ret(alloc('JcColorTemperatureUtil', jinit_JcColorTemperatureUtil, [], false))]).

jmethod('JcColorTemperatureUtil', i, jinit_JcColorTemperatureUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, []))]).

    
jmethod('JcColorTemperatureUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcColorTemperatureUtil', 'instance'))]).

    
jmethod('JcColorTemperatureUtil', i, jm_getBasicColor, [l_thirdTemp],
    [nop,
        local(l_basicColor, fld(fld(this, f_basicColorFactory), f_RED)),
        if(cmp(gt, l_thirdTemp, 3700), [
            set(l_basicColor, fld(fld(this, f_basicColorFactory), f_PURPLE))], [
            if(cmp(gt, l_thirdTemp, 3200), [
            set(l_basicColor, fld(fld(this, f_basicColorFactory), f_BLUE))], [
            if(cmp(gt, l_thirdTemp, 2700), [
            set(l_basicColor, fld(fld(this, f_basicColorFactory), f_PUCE))], [
            if(cmp(gt, l_thirdTemp, 2200), [
            set(l_basicColor, fld(fld(this, f_basicColorFactory), f_WHITE))], [
            if(cmp(gt, l_thirdTemp, 1700), [
            set(l_basicColor, fld(fld(this, f_basicColorFactory), f_GREEN))], [
            if(cmp(gt, l_thirdTemp, 1200), [
            set(l_basicColor, fld(fld(this, f_basicColorFactory), f_YELLOW))], [
            if(cmp(gt, l_thirdTemp, 700), [
            set(l_basicColor, fld(fld(this, f_basicColorFactory), f_ORANGE))], [])])])])])])]),
        ret(l_basicColor)]).

