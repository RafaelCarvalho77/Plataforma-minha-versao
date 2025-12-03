texto = noone

desenhar_texto = noone;

destruir = false;

//Criar a maquina de escrever
typist = scribble_typist();
typist.in(0.5, 10);

//Ajustando Animaçoes
scribble_anim_wave(1, 1, 0.15)
scribble_anim_rainbow(1, 0.005)
scribble_anim_shake(1, 0.2)

image_alpha = 0;
image_xscale = .1;
image_yscale = .1;

//Meu metodo de iniciar o dialogo
iniciando = function ()
{
   //Fazendo ele esticar
    //Eu so vou fazer isso se o me destruir for false
    image_xscale = lerp(image_xscale, 2.5, .2);
    image_alpha = lerp(image_alpha, .8, .1);
    image_yscale = lerp(image_yscale, 1, .1);
    //Fazendo ele subir um pouco
    
    y = lerp(y, ystart - 27, .2)

//Checando se o y chegou proximo o suficiente da posiçao final dele
if(y <= ystart - 26.9)
{
    desenhar_texto = true
} 
}

finalizando = function ()
{
    //Ficando fino
    image_xscale = lerp(image_xscale, 0, .2);
    
    
    
    //Ficando invisel
    image_alpha = lerp(image_alpha, 0, .1);
    
    image_yscale = lerp(image_yscale, 0, .1);
    
    //Fazendo ele voltar para baixo
    y = lerp(y, ystart, .2);
    
    
    
    //eu para de desenhar meu texto
    desenhar_texto = false;
    
    //Se eu sumi completamente eu me destruo
    if(image_alpha <= 0)
{
    instance_destroy()
}
    
}