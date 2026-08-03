//Camera
global.camera_target = noone

//Função pra seguir o alvo da camera
function camera_follow_target()
{
	//Posição
	static cam_x = 0
	static cam_y = 0	
	//Borda
	static xborder = global.camera_width / 2
	static yborder = global.camera_height / 2
	
	if(instance_exists(global.camera_target))
	{
		var _obj_index = global.camera_target.object_index
		var _x = global.camera_target.x
		var _y = global.camera_target.y
		
		if(_obj_index == obj_player)
		{
			//Segue o alvo
			cam_x = lerp(cam_x,_x - xborder,0.25)
			cam_y = lerp(cam_y,_y - yborder,0.1)
		}
		
		else if(_obj_index == obj_lancer)
		{
			cam_x = lerp(cam_x,_x - xborder,0.1)
			cam_y = lerp(cam_y,_y - yborder,0.08)
		}
	}
	
	//Limitando
	cam_x = clamp(cam_x,0,room_width)
	cam_y = clamp(cam_y,0,room_height)
	
	//Atualiza
	camera_set_view_pos(view_camera[0],cam_x,cam_y)
}

//Estado dos canhoes
enum states
{
	IDLE,
	RUN,
	FALLING,
	UP,
	INTIAL,
	NORMAL
}

//Lista de canhoes
global.lancers = ds_list_create()
global.lancer_index = 0

//Sistema de ativar canhoes
function lancer_active()
{
	var _current = global.lancers[|global.lancer_index]
	
	global.camera_target = _current
	
	with(_current)
	{
		activate = true	
	}
}