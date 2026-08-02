//Atualizando os segundos
global.second = delta_time / 1000000

//Usando o método de tempo
make_motion()

//Debug de restart
if(keyboard_check_pressed(ord("R"))) room_restart()