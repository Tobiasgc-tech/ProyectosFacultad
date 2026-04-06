module PPON where

import Documento

data PPON
  = TextoPP String
  | IntPP Int
  | ObjetoPP [(String, PPON)]
  deriving (Eq, Show)

pponAtomico :: PPON -> Bool
pponAtomico ppon = case ppon of
      IntPP _ -> True
      TextoPP _ -> True
      _ -> False


pponObjetoSimple :: PPON -> Bool
pponObjetoSimple ppon = case ppon of
    ObjetoPP datos -> all (pponAtomico . snd) datos
    _ -> False

intercalar :: Doc -> [Doc] -> Doc
intercalar s xs = if null xs then vacio else foldr1 (\x y -> x <+> s <+> y) xs

entreLlaves :: [Doc] -> Doc
entreLlaves [] = texto "{ }"
entreLlaves ds =
 texto "{"
   <+> indentar
     2
     ( linea
         <+> intercalar (texto "," <+> linea) ds
     )
   <+> linea
   <+> texto "}"

aplanar :: Doc -> Doc
aplanar = foldDoc vacio (\x rec -> texto x <+> rec) (\_ rec -> texto " " <+> rec)

pponADoc :: PPON -> Doc
pponADoc ppon = case ppon of
  TextoPP s -> texto (show s)
  IntPP i   -> texto (show i)
  ObjetoPP campos ->
    if pponObjetoSimple ppon
      then aplanar (entreLlaves (map mostrarCampo campos))
      else entreLlaves (map mostrarCampo campos)
  where
    mostrarCampo (clave, valor) =
      texto (show clave ++ ": ") <+> pponADoc valor
{-
En los casos donde el argumento ppon es de tipo IntPP y TextoPP, se devuelve un valor independiente a la función pponADoc, por lo que viendo únicamente estos casos "base" todavía estamos dentro del marco de una recursion estructural. Sin embargo, cuando ppon es de tipo ObjetoPP se debe realizar un recursion sobre la lista que lo compone y a su vez hacer recursion en cada elemento de esta, ya que por como esta definido el tipo, hay recursion sobre su constructor. Luego, el tipo de recursion es global, dado a que necesitamos realizarla no solo sobre la estructura principal, que en ObjetoPP es una lista, sino también dentro de los elementos de esta.
Esto se debe a que se tiene que acceder manualmente en cada elemento de la lista al segundo elemento de la tupla, para poder trabajar con el tipo recursivo PPON
-}