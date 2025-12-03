// Aplicar gravidade
velocidade_vertical += grav;

// Limitar velocidade
velocidade_vertical = clamp(velocidade_vertical, -20, 20);

// Se a caixa nao tem chao ela vai cair
if (!place_meeting(x, y + velocidade_vertical, colisoes)) 
{
    y += velocidade_vertical;
} 
else 
{
    // No caso usamos o while(enquanto) e o sign para enquanto a caixa nao tiver a tocar no chao
    // vamos aproximando suavemente para evitar que a caixa afunde no chao
    // O while + sign() move 1 pixel de cada vez na direção da queda,
    // até que o próximo pixel seja uma colisão.
    while (!place_meeting(x, y + sign(velocidade_vertical), colisoes)) 
    {
        y += sign(velocidade_vertical);
    }
    //Para a queda quando encostar no chao
    velocidade_vertical = 0;
}