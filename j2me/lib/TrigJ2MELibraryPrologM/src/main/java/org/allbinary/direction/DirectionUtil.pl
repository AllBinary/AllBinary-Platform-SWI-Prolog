% Generated Code Do Not Modify

jclass('JcDirectionUtil', 'JObject', [], [f_directionArray = null, f_directionArray2 = null], ['instance' = null], 'org.allbinary.direction', class).

jmethod('JcDirectionUtil', s, jclinit, [],
    [nop,
        set(sf('JcDirectionUtil', 'instance'), new('JcDirectionUtil', []))]).

    
jmethod('JcDirectionUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDirectionUtil', 'instance'))]).

    
jmethod('JcDirectionUtil', s, jnew, [],
    [ret(alloc('JcDirectionUtil', jinit_JcDirectionUtil, [], false))]).

jmethod('JcDirectionUtil', i, jinit_JcDirectionUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_directionArray), newarr([10], null)),
        set(fld(this, f_directionArray2), newarr([10], null)),
        local(l_angleFactory, scall('JcAngleFactory', jm_getInstance, [])),
        local(l_directionFactory, scall('JcDirectionFactory', jm_getInstance, [])),
        set(idx(fld(this, f_directionArray), send(fld(l_directionFactory, f_LEFT), jm_getValue, [])), fld(l_angleFactory, f_LEFT)),
        set(idx(fld(this, f_directionArray), send(fld(l_directionFactory, f_RIGHT), jm_getValue, [])), fld(l_angleFactory, f_RIGHT)),
        set(idx(fld(this, f_directionArray), send(fld(l_directionFactory, f_UP), jm_getValue, [])), fld(l_angleFactory, f_UP)),
        set(idx(fld(this, f_directionArray), send(fld(l_directionFactory, f_DOWN), jm_getValue, [])), fld(l_angleFactory, f_DOWN)),
        set(idx(fld(this, f_directionArray2), send(fld(l_directionFactory, f_LEFT), jm_getValue, [])), fld(l_angleFactory, f_LEFT)),
        set(idx(fld(this, f_directionArray2), send(fld(l_directionFactory, f_RIGHT), jm_getValue, [])), fld(l_angleFactory, f_RIGHT)),
        set(idx(fld(this, f_directionArray2), send(fld(l_directionFactory, f_UP), jm_getValue, [])), fld(l_angleFactory, f_UP)),
        set(idx(fld(this, f_directionArray2), send(fld(l_directionFactory, f_DOWN), jm_getValue, [])), fld(l_angleFactory, f_DOWN))]).

    
jmethod('JcDirectionUtil', i, jm_getAngle, [l_direction],
    [nop,
        ret(idx(fld(this, f_directionArray2), send(l_direction, jm_getValue, [])))]).

    
jmethod('JcDirectionUtil', i, jm_getFrameAngle, [l_direction],
    [nop,
        ret(idx(fld(this, f_directionArray), send(l_direction, jm_getValue, [])))]).

