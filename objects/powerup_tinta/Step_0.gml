// a animaçao so ocorre se eu n tiver alvo
if(!alvo)
{
    //Aumenta a variável tempo, que controla o andamento do movimento
    tempo += vel;
    
    //Calcula a posição vertical:
    //sin(tempo) gera um valor que sobe e desce suavemente entre -1 e 1
    //Multiplicamos pela altura desejada para controlar o quanto sobe e desce
    //Somamos y_base para que o movimento seja em torno da posição original
    y = y_base + sin(tempo) * altura;
}
//Se eu tenho um alvo
//Eu vou começar a ficar transparente ate sumir
else
{
    image_alpha -= 0.01;
    
    if(image_alpha <= 0)
    {
        instance_destroy(id)
        
    }
}