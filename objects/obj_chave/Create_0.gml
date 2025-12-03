//Identificando quem é o player
alvo_chave = noone;
ps = part_system_create()


//Indo para a cabeça do player
movendo = function()
{
    //Eu so rodo se somente se eu tiver um alvo
    if(!alvo_chave) return; 
    //se eu estou sem alvo o codigo daqui para baixo nao roda
    
    //Esse codigo so roda se eu tenho alvo
    x = alvo_chave.x 
    y = alvo_chave.y - 40
    
    audio_play_sound(snd_pickup_chave, 0, 0)
    
    ps = part_system_create(ps_chave)

    part_system_position(ps, x, y)
    
    alarm[0] = 110
}

