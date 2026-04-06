module Main (main) where

import Documento
import PPON
import Test.HUnit
import PPON (entreLlaves)
import Documento (mostrar)

main :: IO ()
main = runTestTTAndExit allTests

allTests :: Test
allTests =
  test
    [ "Ejercicio 2" ~: testsEj2,
      "Ejercicio 3" ~: testsEj3,
      "Ejercicio 4" ~: testsEj4,
      "Ejercicio 6" ~: testsEj6,
      "Ejercicio 7" ~: testsEj7,
      "Ejercicio 8" ~: testsEj8,
      "Ejercicio 9" ~: testsEj9
    ]

{-
Consideramos no necesario hacer tests del ej1 porque es foldDoc, la cual es utilizada en la mayor parte de las funciones de los demás ejercicios.

Si hubiera un problema con esta función, habría problemas en todo el resto de los tests.
-}


testsEj2 :: Test
testsEj2 =
  test
    [ vacio <+> vacio ~?= vacio,
      texto "a" <+> texto "b" ~?= texto "ab",
      texto "q" <+> vacio ~?= texto "q",
      vacio <+> texto "q" ~?= texto "q",
      linea <+> texto "b" ~?= linea <+> texto "b",
      texto "a" <+> linea ~?= texto "a" <+> linea ,
      texto "a" <+> texto "bbbb" ~?= texto "abbbb",
      (texto "a" <+> texto "bb") <+> texto "cc" ~?= texto "abbcc",
      (texto "a" <+> linea) <+> texto "b" ~?= texto "a" <+> (linea <+> texto "b"),
      ((texto "a" <+> linea) <+> texto "b") <+> vacio ~?= texto "a" <+> (linea <+> texto "b"),
        let largo = foldr1 (<+>) (replicate 1000 (texto "x")) in mostrar largo ~?= replicate 1000 'x'
    ]

testsEj3 :: Test
testsEj3 =
  test
    [ indentar 2 vacio ~?= vacio,
      indentar 1 (texto "a") ~?= texto "a",
      indentar 2 (texto "a" <+> vacio) ~?= texto "a",
      indentar 2 (texto "a" <+> linea <+> texto "b") ~?= texto "a" <+> indentar 2 (linea <+> texto "b"),
      indentar 5 (texto "a" <+> linea <+> texto "b") ~?= texto "a" <+> indentar 5 (linea <+> texto "b"),
      indentar 2 (linea <+> texto "a") ~?= indentar 1 (indentar 1 (linea <+> texto "a")),
      indentar 1 (indentar 2 (texto "a" <+> texto "b")) ~?= indentar 3 (texto "a" <+> texto "b"),
      mostrar (indentar 1000 (texto "a" <+> linea <+> texto "b")) ~?= "a\n" ++ replicate 1000 ' ' ++ "b",
      indentar 1 (indentar 2 (texto "a" <+> linea <+> texto "b")) ~?= texto "a" <+> indentar 3 (linea <+> texto "b")
    ]

testsEj4 :: Test
testsEj4 =
  test
    [ mostrar vacio ~?= "",
      mostrar linea ~?= "\n",
      mostrar (indentar 2 (texto "a" <+> linea <+> texto "b")) ~?= "a\n  b",
      mostrar (indentar 1 (linea <+> linea <+> linea)) ~?= "\n \n \n ",
      mostrar (texto "a" <+> linea <+> vacio <+> texto "d" <+> indentar 3 (texto "b")) ~?= "a\ndb",
      mostrar (texto "a" <+> linea <+> vacio <+> texto "d" <+> indentar 3 (texto "b")) ~?= mostrar ((texto "a" <+> linea <+> vacio) <+> texto "d" <+> indentar 1 (indentar 2 (texto "b"))),
      mostrar (texto (replicate 10000 'z')) ~?= replicate 10000 'z'
      --imprimir vacio ~?= "",
      --imprimir linea ~?= "\n",
      --imprimir (indentar 2 (texto "a" <+> linea <+> texto "b")) ~?= "a\n  b",
      --imprimir (indentar 1 (linea <+> linea <+> linea)) ~?= "\n \n \n ",
      --imprimir (texto "a" <+> linea <+> vacio <+> texto "d" <+> indentar 3 (texto "b")) ~?= "a\nd   b"
    ]

pericles, merlina, addams, familias, homero, marge, bart, lisa, maggie, hijosSimpsons, simpsons :: PPON
pericles = ObjetoPP [("nombre", TextoPP "Pericles"), ("edad", IntPP 30)]
merlina = ObjetoPP [("nombre", TextoPP "Merlina"), ("edad", IntPP 24)]
addams = ObjetoPP [("0", pericles), ("1", merlina)]
homero = ObjetoPP [("nombre", TextoPP "Homero"), ("apellido", TextoPP "Simpson"), ("edad", IntPP 68), ("hijos", hijosSimpsons)]
marge = ObjetoPP [("nombre", TextoPP "Marge"), ("apellido", TextoPP "Simpson"), ("edad", IntPP 68), ("hijos", hijosSimpsons)]
bart = ObjetoPP [("nombre", TextoPP "Bart"), ("apellido", TextoPP "Simpson"), ("edad", IntPP 44)]
lisa = ObjetoPP [("nombre", TextoPP "Lisa"), ("apellido", TextoPP "Simpson"), ("edad", IntPP 42)]
maggie = ObjetoPP [("nombre", TextoPP "Maggie"), ("apellido", TextoPP "Simpson"), ("edad", IntPP 33)]
hijosSimpsons = ObjetoPP [("0", bart), ("1", lisa), ("2", maggie)]
simpsons = ObjetoPP [("Madre", marge), ("Padre", homero)]
familias = ObjetoPP [("Addams", addams), ("Simpson", simpsons)]
nombre1 = TextoPP "hector"
nombre2 = TextoPP "daniel"
numero1 = IntPP 25
numero2 = IntPP 14210


testsEj5 :: Test
testsEj5 =
  test
    [ pponAtomico nombre1 ~?= True,
      pponAtomico nombre2 ~?= True,
      pponAtomico nombre1 && pponAtomico nombre2 ~?= True,
      pponAtomico pericles ~?= False,
      pponAtomico numero1 ~?= True,
      pponAtomico numero2 ~?= True,
      pponAtomico nombre1 && pponAtomico numero1 ~?= True,
      pponAtomico numero2 && pponAtomico merlina ~?= False

    ]

testsEj6 :: Test
testsEj6 =
  test
    [ pponObjetoSimple pericles ~?= True,
      pponObjetoSimple lisa ~?= True,
      pponObjetoSimple addams ~?= False,
      pponObjetoSimple (ObjetoPP [("clave", ObjetoPP [])]) ~?= False,
      pponObjetoSimple familias ~?= False,
      pponObjetoSimple (ObjetoPP (replicate 100 (("clave", IntPP 1)))) ~?= True

    ]

a, b, c, d :: Doc
a = texto "a"
b = texto "b"
c = texto "c"
d = texto "d"

testsEj7 :: Test
testsEj7 =
  test
    [ mostrar (intercalar (texto ", ") []) ~?= "",
      mostrar (intercalar (texto ", ") [a, b, c]) ~?= "a, b, c",
      mostrar (entreLlaves []) ~?= "{ }",
      mostrar (entreLlaves [a, b, c]) ~?= "{\n  a,\n  b,\n  c\n}",
      mostrar (aplanar (entreLlaves [a, b, c, d])) ~?= "{ a, b, c, d }"
    ]

testsEj8 :: Test
testsEj8 =
  test
    [ mostrar (aplanar vacio) ~?= "",
      mostrar (aplanar (indentar 3 (texto "x"))) ~?= "x",
      mostrar (aplanar (a <+> linea <+> b <+> linea <+> c)) ~?= "a b c",
      mostrar (aplanar (a <+> linea) <+> b) ~?= mostrar (a <+> aplanar (linea <+> b))
    ]

testsEj9 :: Test
testsEj9 =
  test
    [ mostrar (pponADoc (TextoPP "hola")) ~?= "\"hola\"",
      mostrar (pponADoc (IntPP 42)) ~?= "42",
      mostrar (pponADoc (ObjetoPP [])) ~?= "{ }" ,
      mostrar (pponADoc pericles) ~?= "{ \"nombre\": \"Pericles\", \"edad\": 30 }",
      mostrar (pponADoc addams) ~?= "{\n  \"0\": { \"nombre\": \"Pericles\", \"edad\": 30 },\n  \"1\": { \"nombre\": \"Merlina\", \"edad\": 24 }\n}",
      mostrar (pponADoc bart) ~?= "{ \"nombre\": \"Bart\", \"apellido\": \"Simpson\", \"edad\": 44 }",
      mostrar (pponADoc familias) ~?= 
                "{\n\
        \  \"Addams\": {\n\
        \    \"0\": { \"nombre\": \"Pericles\", \"edad\": 30 },\n\
        \    \"1\": { \"nombre\": \"Merlina\", \"edad\": 24 }\n\
        \  },\n\
        \  \"Simpson\": {\n\
        \    \"Madre\": {\n\
        \      \"nombre\": \"Marge\",\n\
        \      \"apellido\": \"Simpson\",\n\
        \      \"edad\": 68,\n\
        \      \"hijos\": {\n\
        \        \"0\": { \"nombre\": \"Bart\", \"apellido\": \"Simpson\", \"edad\": 44 },\n\
        \        \"1\": { \"nombre\": \"Lisa\", \"apellido\": \"Simpson\", \"edad\": 42 },\n\
        \        \"2\": { \"nombre\": \"Maggie\", \"apellido\": \"Simpson\", \"edad\": 33 }\n\
        \      }\n\
        \    },\n\
        \    \"Padre\": {\n\
        \      \"nombre\": \"Homero\",\n\
        \      \"apellido\": \"Simpson\",\n\
        \      \"edad\": 68,\n\
        \      \"hijos\": {\n\
        \        \"0\": { \"nombre\": \"Bart\", \"apellido\": \"Simpson\", \"edad\": 44 },\n\
        \        \"1\": { \"nombre\": \"Lisa\", \"apellido\": \"Simpson\", \"edad\": 42 },\n\
        \        \"2\": { \"nombre\": \"Maggie\", \"apellido\": \"Simpson\", \"edad\": 33 }\n\
        \      }\n\
        \    }\n\
        \  }\n\
        \}"

    ]

{-
\"Addams\": {\n
  \"0\": {
    \"nombre\": \"Pericles\",
    \"edad\": 30
  },\n
  \"1\": {
    \"nombre\": \"Merlina\",
    \"edad\": 24
  }\n
}\n 
\"Simpson\": {\n 
  \"Madre\": {\n 
    \"nombre\": \"Marge\",
    \"apellido\": \"Simpson\",
    \"edad\": 68,
    \"hijos\": {\n 
      \"0\": {
        \"nombre\": \"Bart\",
        \"apellido\": \"Simpson\",
        \"edad\": 44
      },\n 
      \"1\": {
          \"nombre\": \"Lisa\",
          \"apellido\": \"Simpson\",
          \"edad\": 42
      },\n
      \"2\": {
          \"nombre\": \"Maggie\",
          \"apellido\": \"Simpson\",
          \"edad\": 33
      }\n
    }\n
  },\n
  \"Padre\": {\n
    \"nombre\": \"Homero\",
    \"apellido\": \"Simpson\",
    \"edad\": 68,
    \"hijos\": {\n
      \"0\": {
        \"nombre\": \"Bart\",
        \"apellido\": \"Simpson\",
        \"edad\": 44
      },\n
      \"1\": {
        \"nombre\": \"Lisa\",
        \"apellido\": \"Simpson\",
        \"edad\": 42
      },\n
      \"2\": {
        \"nombre\": \"Maggie\",
        \"apellido\": \"Simpson\",
        \"edad\": 33
      }\n
    }\n
  }\n
}\n


-}