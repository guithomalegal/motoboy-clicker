
#region variaveis
_pressionado = noone

tempo = global.tempo_corrida * 60
#endregion

#region estados_motoboy
enum ESTADOS {
IDLE,
SAINDO,
OFF_SCENE,
CHEGANDO
}

estados_motoboy = ESTADOS.IDLE
#endregion

