module Documento
  ( Doc,
    vacio,
    linea,
    texto,
    foldDoc,
    (<+>),
    indentar,
    mostrar,
    imprimir,
  )
where

data Doc = Vacio | Texto String Doc | Linea Int Doc deriving (Eq, Show)

vacio :: Doc
vacio = Vacio

linea :: Doc
linea = Linea 0 Vacio

texto :: String -> Doc
texto t | '\n' `elem` t = error "El texto no debe contener saltos de línea"
texto [] = Vacio
texto t = Texto t Vacio

-- EJERCICIO 1
foldDoc :: a -> (String -> a -> a) -> (Int -> a -> a) -> Doc -> a
foldDoc fVacio fTexto fLinea doc = case doc of
                      Vacio -> fVacio
                      Texto x docRec -> fTexto x (rec docRec)
                      Linea x docRec -> fLinea x (rec docRec)
                      where rec = foldDoc fVacio fTexto fLinea

-- NOTA: Se declara `infixr 6 <+>` para que `d1 <+> d2 <+> d3` sea equivalente a `d1 <+> (d2 <+> d3)`
-- También permite que expresiones como `texto "a" <+> linea <+> texto "c"` sean válidas sin la necesidad de usar paréntesis.
infixr 6 <+>

(<+>) :: Doc -> Doc -> Doc
d1 <+> d2 = foldDoc d2 unirTexto Linea d1
  where
    unirTexto:: String -> Doc -> Doc
    unirTexto s d = case d of
      Vacio -> Texto s Vacio
      Texto t d2 -> Texto (s ++ t) d2
      Linea i d2 -> Texto s (Linea i d2)

{-
¿Por qué cumple el Invariante?
  Texto s d
    unirTexto s Vacio = Texto s Vacio, s proviene de un Texto por lo tanto 
    ya cumple con que s ≠ "" y no tiene \n.
    unirTexto s (Texto t d2) = Texto (s ++ t) d2, s y t son textos validos, asi que:
    s ++ t ≠ Vacio y ademas como s y t no tienen \n la union tampoco tiene \n, y d2 es Vacio
    o Linea.
    unirTexto s (Linea i d2) = Texto s (Linea i d2), s es un texto valido por lo tanto
    no es vacio y no tiene \n.
    (Linea i d2) no se modifica, si era valida antes, sigue siendola
  Linea i d
    En el foldDoc las lineas se copian igual a como estaban,
    si en d1 había un Linea i d, entonces i ya era ≥ 0.
-}


indentar :: Int -> Doc -> Doc
indentar i = foldDoc Vacio Texto (\x rec -> Linea (x+i) rec)
{-
Indentar cumple el invariante si:
  Texto s d:
    - s no debe ser un string vacio, s no debe contener saltos de linea y d debe ser Vacio o Linea i d': Esto no puede ocurrir porque los textos del Doc no son afectados nunca, entonces, salvo que el Doc pasado por argumento rompa el invariante, esto no puede suceder.
  Linea i d:
    - i >= 0: Como precondición del indentar se requiere que el número pasado como argumento sea mayor que cero y como el Doc tiene que tener i>=0 entonces un número positivo sumado a otro número positivo va a dar algo positivo y particularmente, va a ser >=1. A su vez, el rec también cumple el invariante, por lo que la totalidad del Linea (x+i) rec, lo cumple.
-}


mostrar :: Doc -> String
mostrar = foldDoc "" (++) (\x rec-> '\n' : replicate x ' ' ++ rec)

-- | Función dada que imprime un documento en pantalla

-- ghci> imprimir (Texto "abc" (Linea 2 (Texto "def" Vacio)))
-- abc
--   def

imprimir :: Doc -> IO ()
imprimir d = putStrLn (mostrar d)