% Generated Code Do Not Modify

jclass('JcColorLevel', 'JObject', [], [], ['COLOR_MASK' = 0, 'MIN' = 0, 'AVG' = 0, 'LIGHT' = 0, 'HIGH' = 0], 'org.allbinary.graphics.color', class).

jmethod('JcColorLevel', s, jclinit, [],
    [nop,
        set(sf('JcColorLevel', 'COLOR_MASK'), conv(i, 0x00FFFFFF)),
        set(sf('JcColorLevel', 'MIN'), 0x44),
        set(sf('JcColorLevel', 'AVG'), 0x77),
        set(sf('JcColorLevel', 'LIGHT'), 0xAA),
        set(sf('JcColorLevel', 'HIGH'), 0xEE)]).

    
jmethod('JcColorLevel', s, jnew, [],
    [ret(alloc('JcColorLevel', jinit_JcColorLevel, [], false))]).

jmethod('JcColorLevel', i, jinit_JcColorLevel, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

