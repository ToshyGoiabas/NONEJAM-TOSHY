//Constante para variaveis com valor nulo
#macro NULL -999

///Tamanho da janela
global.window_width = 1152
global.window_height = 648
//Escala da camera
global.camera_scale = 3
//Tamanho da camera
global.camera_width = NULL
global.camera_height = NULL

//Definindo o tamanho da janela
window_set_size(global.window_width,global.window_height)
surface_resize(application_surface,global.window_width,global.window_height)
window_center()

//Tempo do jogo
#macro FRAMES 60

//Definindo o tempo
game_set_speed(FRAMES,gamespeed_fps)

//Variavel de tempo
global.second = delta_time / 1000000

//Variavel do "movimento" do jogo
global.motion = 1 //1 por padrão
global.slow_motion_seconds = 0
global.slow_motion_insta = false

///@method set_slow_motion(speed,seconds,instananeous)
function set_slow_motion(spd,sec,is_insta = false)
{
	global.motion = spd / 100
	global.slow_motion_seconds = sec
	global.slow_motion_insta = is_insta
}

function make_motion()
{
	//Fazendo o efeito de slow motion
	if(global.motion < 1)
	{
		global.slow_motion_seconds-=global.second
	
		if(global.slow_motion_seconds <= 0) 
		global.motion = global.slow_motion_insta == false ? lerp(global.motion,1,0.2) : 1
	}

	else 
	{
		//"Reseta" as variaveis
		global.motion = 1
		global.slow_motion_seconds = 0
	}	
}