// ============================================================
//  oFactoryConveyor — esteira da fábrica.
//
//  Este Create não existia. O Draw_0 já lia belt_speed na segunda
//  linha ("if (belt_speed == 0) exit;"), mas ninguém criava a
//  variável — então toda esteira derrubava o jogo no primeiro frame
//  em que era desenhada, e a Fase 2 tem nove delas.
//
//  O que belt_speed significa, lendo o Draw_0:
//    0        = esteira parada (o Draw sai fora, sem reflexo correndo)
//    positivo = os reflexos correm no sentido do image_xscale
//    negativo = correm no sentido contrário
//  O módulo é a velocidade da animação.
//
//  Como o oFactoryConveyorStart e o oFactoryConveyorEnd herdam deste
//  objeto e não têm Create próprio, eles pegam este aqui de graça.
//
//  É também daqui que a sucata tira pra que lado andar, então mudar
//  este número no editor muda o puzzle junto com o visual.
// ============================================================

belt_speed = 1;
