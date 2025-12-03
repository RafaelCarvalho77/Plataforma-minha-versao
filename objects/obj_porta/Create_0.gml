estado = "fechada";

//ps_porta_abrindo
 ps = part_system_create();
part_system_draw_order(ps, true);

//Emitter
ptype1 = part_type_create();
part_type_shape(ptype1, pt_shape_pixel);
part_type_size(ptype1, 5, 10, 0.05, 0.2);
part_type_scale(ptype1, 0.1, 0.1);
part_type_speed(ptype1, 0.1, 0.5, 0.01, 0);
part_type_direction(ptype1, 25, 228, 0, 0);
part_type_gravity(ptype1, 0, 270);
part_type_orientation(ptype1, 0, 0, 0, 0, false);
part_type_colour3(ptype1, $995359, $CC6E77, $743F44);
part_type_alpha3(ptype1, 1, 1, 0.471);
part_type_blend(ptype1, true);
part_type_life(ptype1, 20, 40);






//Estado parada
maquina_estados = function()
{
    switch(estado)
    {
        //Estado da porta fechada
        case "fechada":
        {
            
        }
        //terminei o estado eu dou break
        break;
        
        //Estado da porta abrindo
        case "abrindo":
        {
            //Vou descer a porta
            vspeed = +0.2
            if(!audio_is_playing(snd_porta))
            {
            audio_play_sound(snd_porta, 0, 1)
            }
            
            //Criando a minha particula manualmente
            var _x = x + random_range(-sprite_width / 2, sprite_width / 2);
            part_particles_create(ps, _x, ystart, ptype1, 1);
            
            screenshake(3)
            
            //Vou criar o meu sistema de particulas se ele ainda nao existe
           //if(!part_system_exists(ps))
        //{
            ////Eu crio o sistema de particulas
            //ps = part_system_create(ps_porta_abrindo)
            ////colocando ele na posiçao correta
            //part_system_position(ps, x, y - 15)
        //}
             
            
            
            x = xstart + random_range(-1, 1)
         
            
            if(y >= ystart + 32)
        {
            //eu desci a minha altura inteira
            
            estado = "aberta"
            
            //Mudei de estado eu mando ele rodar o alarme em 1 segundo
            alarm[0] = FPS;
            
            
        }
            
        }
        //terminei o estado eu dou break
        break;
        
        //Estado da porta fechada
        case "aberta":
        {
          
            audio_stop_sound(snd_porta)
        
            
            vspeed = 0
            
            //resetando o meu x
            x = xstart
        }
        //terminei o estado eu dou break
        break;
    }
}


//Estado abrindo, a porta vai descer para tras do tileset level, para liberar o caminho do jogador



//Aberta