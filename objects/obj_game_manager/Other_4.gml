//Limpando a camera anterior
camera_destroy(view_camera[0])

//Definindo o tamanho da camera
global.camera_width = global.window_width div global.camera_scale
global.camera_height = global.window_height div global.camera_scale

//Habilitando a camera
view_enabled = true
view_visible[0] = true

//Criando uma camera
view_camera[0] = camera_create_view(0,0,global.camera_width,global.camera_height)

//iniciando a camera ja na posição certa
camera_set_view_pos(view_camera[0],global.camera_target.x - global.camera_width / 2,global.camera_target.y - global.camera_height / 2)

//Reseta variaveis
global.motion = 1
global.slow_motion_seconds = 0
global.slow_motion_insta = false
global.lancer_index = 0