module BruceLee where
import PdePreludat 

type NombreDelAtaque = String
type IntensidadDelAtaque = Number
data NombreMovimientos = Golpe | Patada | TripleAtaque | ToqueDeLaMuerte | Descanso deriving (Show, Eq)
type Ataque = (NombreMovimientos, IntensidadDelAtaque)
type VidaDeBruceLee = Number
vidaDeBruceLee :: VidaDeBruceLee
vidaDeBruceLee = 200

movimientos :: [Ataque]
movimientos = [(Golpe, 0), (Patada, 0), (ToqueDeLaMuerte, 0), (Descanso, 0)]

data Peleador = Peleador {
    nombre :: String, 
    puntosVida :: Number, 
    resistencia :: Number,
    ataques :: [Ataque]
} deriving (Show, Eq)

bruceLee = Peleador {
    nombre = "Bruce Lee",
    puntosVida = vidaDeBruceLee,
    resistencia = 25,
    ataques = [
        (Golpe, 0), (TripleAtaque, 0), (ToqueDeLaMuerte, 0), (Descanso, 0)
    ]
}

-- 1) 

estaMuerto :: Peleador -> Bool
estaMuerto peleador = puntosVida peleador <= 0

esHabil :: Peleador -> Bool
esHabil peleador = 
    length (ataques peleador) > 10 &&
    resistencia peleador > 15

perderVida :: Number -> Peleador -> Peleador
perderVida danio peleador 
    | danio > puntosVida peleador = peleador { puntosVida = 0 }
    | otherwise = peleador { puntosVida = puntosVida peleador - danio }

perderVidaPor3 :: Number -> Peleador -> Peleador
perderVidaPor3 danio peleador 
    | danio > puntosVida peleador = peleador { puntosVida = 0 }
    | otherwise = peleador { puntosVida = puntosVida peleador - (danio * 3)}

-- 2) 

obtenerDanioDeGolpe :: Peleador -> Peleador -> Number
obtenerDanioDeGolpe peleador oponente = snd (head (ataques peleador)) / resistencia oponente

obtenerDanioDePatada :: Peleador -> Peleador -> Number
obtenerDanioDePatada peleador oponente = snd (head (tail(ataques peleador))) / resistencia oponente

movimientoGolpe :: Peleador -> Peleador -> Peleador
movimientoGolpe peleador oponente = perderVida (obtenerDanioDeGolpe peleador oponente) oponente

movimientoToqueDeLaMuerte :: Peleador -> Peleador -> Peleador
movimientoToqueDeLaMuerte peleador oponente = perderVida (puntosVida oponente) oponente

obtenerDanioDeTripleAtaque :: Peleador -> Ataque -> Peleador -> Number
obtenerDanioDeTripleAtaque peleador ataqueRealizado oponente = snd (ataqueRealizado) / resistencia oponente

movimintoTripleAtaque :: Peleador -> Peleador -> Peleador
movimintoTripleAtaque peleador oponente = perderVidaPor3 (puntosVida oponente) oponente

{--

movimientoPatada :: Peleador -> Peleador -> Peleador
movimientoPatada

--}

-- 3) 

movimientoDescanso :: Peleador -> Peleador
movimientoDescanso peleador = peleador { puntosVida = vidaDeBruceLee }

