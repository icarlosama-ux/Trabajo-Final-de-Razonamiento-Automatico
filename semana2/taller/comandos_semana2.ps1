cd repo_proyecto_final\semana1\taller
paso1c.py
py paso1c.py
py config1.py 3
#aquí hemos podido realizar el proceso de verificación a través de la terminal, aunque no haya hecho la verificación, no significa que estén correctamente hechas, para esto, necesitaremos el asistente de isabelle, para ver donde está mal desarrollado.
#Además podemos decir que el modelo solamente está respondiendo solo de memoria, osea que tampoco esta usando referencias
#ahora (semana dos) necesiaremos busacr fuentes, aver como este modelo cambia su manera de razonar
cd ..\..\semana2\taller
py indexar.py
py medir_recuperacion.py
py config2.py 3
py config2.py
py ..\..\Recursos\evaluar.py ..\..\Recursos\benchmark_R1.json respuestas_config2.json --paralelo 4 --informe informe_c2.json
$env:ISABELLE = "C:\Users\IVAN\Documents\Isabelle2025-2\bin\isabelle.cmd"
$env:ISABELLE
& $env:ISABELLE getenv -b ISABELLE_HOME
py ..\..\Recursos\evaluar.py ..\..\Recursos\benchmark_R1.json respuestas_config2.json --paralelo 4 --informe informe_c2.json
C:\Users\IVAN\Documents\Isabelle2025-2\bin\isabelle.cmd
& $env:ISABELLE getenv -b ISABELLE_HOME
cd C:\Users\IVAN\repo_proyecto_final\semana2\taller
@'
@echo off
if /I "%~1"=="getenv" if /I "%~2"=="-b" if /I "%~3"=="ISABELLE_HOME" (
    echo C:\Users\IVAN\Documents\Isabelle2025-2
    exit /b 0
)
"C:\Users\IVAN\Documents\Isabelle2025-2\bin\isabelle.cmd" %*
'@ | Set-Content -Path ".\isabelle_win.cmd" -Encoding ASCII
Test-Path ".\isabelle_win.cmd"
$env:ISABELLE = (Resolve-Path ".\isabelle_win.cmd").Path
$env:ISABELLE
$env:ISABELLE
& $env:ISABELLE getenv -b ISABELLE_HOME
py ..\..\Recursos\evaluar.py ..\..\Recursos\benchmark_R1.json respuestas_config2.json --paralelo 4 --informe informe_c2.json
#aqui ya podemos ver que aunque haya omitido o no verificado el proceso de demostrar cada pregunta, si sabemos que ha "mejorado un poquito" (con el mismo modelo de lenguaje y la misma temperatura gemma 3:4b)
#en la semana 1 pudimos ver como esta desarrollaba digamos que "sin pensar" y las pasaba de igual manera como si fueran legítimas, aqui, ahora podemos ver, que en este filtro no pasaron de manera sencilla, incluso vemos que fueron rechazadas por isabelle y del resto no se encontró respuesta
# en pocas palabras, evita salirse de contexto, eso hace que no responda si está mal y deicida que la mejor opción sea omitir o rechazar la pregunta
py preguntar.py "Que diferencia hay entre rule y erule?"
py buscar.py "rule erule"
py buscar.py "rule erule"
py buscar.py "erule"
Start-Transcript -Path ".\sesion_semana2.log" -Append
Get-History | Select-Object -ExpandProperty CommandLine | Out-File -FilePath ".\comandos_semana2.ps1" -Encoding UTF8
Start-Transcript -Path ".\sesion_semana2.log" -Append
