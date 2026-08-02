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
	
	//Segue o alvo
	cam_x = lerp(cam_x,global.camera_target.x - xborder,0.25)
	cam_y = lerp(cam_y,global.camera_target.y - yborder,0.1)
	
	//Limitando
	cam_x = clamp(cam_x,0,room_width)
	cam_y = clamp(cam_y,0,room_height)
	
	//Atualiza
	camera_set_view_pos(view_camera[0],cam_x,cam_y)
}