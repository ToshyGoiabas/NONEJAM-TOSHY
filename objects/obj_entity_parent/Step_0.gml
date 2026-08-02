//Gravidade forçada
if(!place_meeting(x,y+1,obj_solid)) vspd+=grav

else
{
	//Para de cair direto
	if(vspd > 0) vspd = 0
}

//Limita a gravidade
if(vspd >= grav_max) vspd = grav_max

var _col = instance_place(x+hspd,y,obj_solid)

//Colisão
if(_col)
{
	if(hspd > 0)
	{
		x = _col.bbox_left + (x - bbox_right)	
	}
	
	if(hspd < 0)
	{
		x = _col.bbox_right + (x - bbox_left)	
	}
	
	//Para de movimentar
	hspd = 0	
}

var _col = instance_place(x,y+vspd,obj_solid)

//Colisão
if(_col)
{
	if(vspd > 0)
	{
		y = _col.bbox_top + (y - bbox_bottom)	
	}
	
	if(vspd < 0)
	{
		y = _col.bbox_bottom + (y - bbox_top)
	}
	
	//Para de movimentar
	vspd = 0	
}

//Aplicando movimentação
x+=hspd * global.motion
y+=vspd * global.motion

//Limitando minha posição
x = clamp(x,0 + (sprite_width / 2) * image_xscale,room_width - (sprite_width / 2) * image_xscale)
