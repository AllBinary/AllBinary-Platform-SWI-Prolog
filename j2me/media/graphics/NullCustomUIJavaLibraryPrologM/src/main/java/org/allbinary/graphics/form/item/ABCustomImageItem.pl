% Generated Code Do Not Modify

jclass('JcABCustomImageItem', 'JcABCustomItem', [], [f_yOffset = 0], [], 'org.allbinary.graphics.form.item', class).

jmethod('JcABCustomImageItem', s, jclinit, [],
    [nop,
        do(scall('JcABCustomItem', jclinit, []))]).

    
jmethod('JcABCustomImageItem', s, jnew, [l_label, l_image, l_layout, l_altText, l_basicColor, l_yOffset],
    [ret(alloc('JcABCustomImageItem', jinit_JcABCustomImageItem, [l_label, l_image, l_layout, l_altText, l_basicColor, l_yOffset], false))]).

jmethod('JcABCustomImageItem', i, jinit_JcABCustomImageItem, [l_label, l_image, l_layout, l_altText, l_basicColor, l_yOffset],
    [nop,
        do(nv(this, 'JcABCustomItem', jinit_JcABCustomItem, [l_label, l_basicColor, l_basicColor])),
        set(fld(this, f_yOffset), 0)]).

    
jmethod('JcABCustomImageItem', i, jm_getImage, [],
    [nop,
        ret(sf('JcNullImage', 'NULL_IMAGE'))]).

