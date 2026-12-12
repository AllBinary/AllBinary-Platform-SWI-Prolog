% Generated Code Do Not Modify

jclass('JcOpenGLFeatureFactory', 'JObject', [], [f_OPENGL_OPTIONS = null, f_OPENGL = null, f_OPENGL_SURFACE_VIEW = null, f_OPENGL_2D = null, f_OPENGL_3D = null, f_OPENGL_2D_AND_3D = null, f_OPENGL_AUTO_SELECT = null, f_OPENGL_MINIMUM = null, f_OPENGL_AS_GAME_THREAD = null, f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = null, f_IMAGE_COLOR_DEPTH_4444 = null, f_IMAGE_COLOR_DEPTH_8888 = null, f_IMAGE_COLOR_DEPTH_565 = null, f_OPENGL_COLOR_DEPTH_4444 = null, f_OPENGL_COLOR_DEPTH_8888 = null, f_OPENGL_COLOR_DEPTH_565 = null, f_OPENGL_DRAW_TEXTURE = null, f_OPENGL_VERTEX_BUFFER_OBJECT = null, f_OPENGL_SIMPLE_OBJECT3D_PROCESSOR = null, f_OPENGL_COMPLEX_OBJECT3D_PROCESSOR = null, f_OPENGL_SIMPLE_TEXTURE_PROCESSOR = null, f_OPENGL_COMPLEX_TEXTURE_PROCESSOR = null], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLFeatureFactory', 'instance'), new('JcOpenGLFeatureFactory', []))]).

    
jmethod('JcOpenGLFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLFeatureFactory', 'instance'))]).

    
jmethod('JcOpenGLFeatureFactory', s, jnew, [],
    [ret(alloc('JcOpenGLFeatureFactory', jinit_JcOpenGLFeatureFactory, [], false))]).

jmethod('JcOpenGLFeatureFactory', i, jinit_JcOpenGLFeatureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_OPENGL_OPTIONS), new('JcOpenGLFeature', ["OpenGL Options"])),
        set(fld(this, f_OPENGL), new('JcOpenGLFeature', ["OpenGL"])),
        set(fld(this, f_OPENGL_SURFACE_VIEW), new('JcOpenGLFeature', ["GLSurfaceView"])),
        set(fld(this, f_OPENGL_2D), new('JcOpenGLFeature', ["OpenGL 2D"])),
        set(fld(this, f_OPENGL_3D), new('JcOpenGLFeature', ["OpenGL 3D"])),
        set(fld(this, f_OPENGL_2D_AND_3D), new('JcOpenGLFeature', ["OpenGL 2D/3D"])),
        set(fld(this, f_OPENGL_AUTO_SELECT), new('JcOpenGLFeature', ["Auto Select"])),
        set(fld(this, f_OPENGL_MINIMUM), new('JcOpenGLFeature', ["Minimum"])),
        set(fld(this, f_OPENGL_AS_GAME_THREAD), new('JcOpenGLFeature', ["As game thread"])),
        set(fld(this, f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS), new('JcOpenGLFeature', ["As different threads"])),
        set(fld(this, f_IMAGE_COLOR_DEPTH_4444), new('JcOpenGLFeature', ["4444"])),
        set(fld(this, f_IMAGE_COLOR_DEPTH_8888), new('JcOpenGLFeature', ["8888"])),
        set(fld(this, f_IMAGE_COLOR_DEPTH_565), new('JcOpenGLFeature', ["565"])),
        set(fld(this, f_OPENGL_COLOR_DEPTH_4444), new('JcOpenGLFeature', ["4444"])),
        set(fld(this, f_OPENGL_COLOR_DEPTH_8888), new('JcOpenGLFeature', ["8888"])),
        set(fld(this, f_OPENGL_COLOR_DEPTH_565), new('JcOpenGLFeature', ["565"])),
        set(fld(this, f_OPENGL_DRAW_TEXTURE), new('JcOpenGLFeature', ["GL_OES_draw_texture"])),
        set(fld(this, f_OPENGL_VERTEX_BUFFER_OBJECT), new('JcOpenGLFeature', ["vertex_buffer_object"])),
        set(fld(this, f_OPENGL_SIMPLE_OBJECT3D_PROCESSOR), new('JcOpenGLFeature', ["Simple Object3d Processor"])),
        set(fld(this, f_OPENGL_COMPLEX_OBJECT3D_PROCESSOR), new('JcOpenGLFeature', ["Complex Object3d Processor"])),
        set(fld(this, f_OPENGL_SIMPLE_TEXTURE_PROCESSOR), new('JcOpenGLFeature', ["Simple Texture Processor"])),
        set(fld(this, f_OPENGL_COMPLEX_TEXTURE_PROCESSOR), new('JcOpenGLFeature', ["Complex Texture Processor"]))]).

