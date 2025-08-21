#region mudança estados
switch (estados_motoboy) {
case ESTADOS.IDLE:

if _pressionado == true and global.dinheiro >= global.custo_viagem {
	estados_motoboy = ESTADOS.SAINDO
	global.dinheiro -= global.custo_viagem
}

break

case ESTADOS.SAINDO:

if x >= -32 {
	hspeed = -10
}else{
	estados_motoboy = ESTADOS.OFF_SCENE
}
break

case ESTADOS.OFF_SCENE:
hspeed = 0
x = room_width + 50

tempo--;
if tempo == 0 {
	estados_motoboy = ESTADOS.CHEGANDO
}

break

case ESTADOS.CHEGANDO:

tempo = global.tempo_corrida * 60
hspeed = -10

if x <= 800 {
hspeed = 0
global.dinheiro += global.valor_ganho
estados_motoboy = ESTADOS.IDLE
}


break
}
#endregion
