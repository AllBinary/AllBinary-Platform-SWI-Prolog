% Generated Code Do Not Modify

jclass('JcTitleResource', 'JObject', [], [], ['RESOURCE_TITLE' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcTitleResource', s, jclinit, [],
    [nop,
        set(sf('JcTitleResource', 'RESOURCE_TITLE'), "/title_sprite_100_by_100.png")]).

jmethod('JcTitleResource', s, jnew, [],
    [ret(alloc('JcTitleResource', jinit_JcTitleResource, [], false))]).

jmethod('JcTitleResource', i, jinit_JcTitleResource, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

