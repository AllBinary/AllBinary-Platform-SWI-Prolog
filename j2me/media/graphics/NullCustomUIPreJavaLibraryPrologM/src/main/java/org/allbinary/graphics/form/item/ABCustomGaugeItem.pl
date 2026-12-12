% Generated Code Do Not Modify

jclass('JcABCustomGaugeItem', 'JcABCustomItem', [], [], ['NULL_GAUGE_ITEM' = null], 'org.allbinary.graphics.form.item', class).

jmethod('JcABCustomGaugeItem', s, jclinit, [],
    [nop,
        do(scall('JcABCustomItem', jclinit, [])),
        set(sf('JcABCustomGaugeItem', 'NULL_GAUGE_ITEM'), new('JcABCustomGaugeItem', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), 1, 0, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_BLACK), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)]))]).

    
jmethod('JcABCustomGaugeItem', s, jnew, [l_label, l_maxValue, l_initialValue, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcABCustomGaugeItem', jinit_JcABCustomGaugeItem, [l_label, l_maxValue, l_initialValue, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcABCustomGaugeItem', i, jinit_JcABCustomGaugeItem, [l_label, l_maxValue, l_initialValue, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcABCustomItem', jinit_JcABCustomItem, [l_label, l_backgroundBasicColor, l_foregroundBasicColor]))]).

