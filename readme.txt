========================================================================
EJERCICIO 2 - DEMOBLAZE CON KARATE SERVICIOS REST
========================================================================

Pruebas funcionales utilizando software para pruebas de servicios REST Signup y Login de la página Demoblaze utilizando Karate.

------------------------------------------------------------------------
1. REQUISITOS PREVIOS
------------------------------------------------------------------------
- Java JDK 11 o superior instalado.
- Apache Maven configurado.
- IntelliJ IDEA instalado.

------------------------------------------------------------------------
2. ESTRUCTURA DEL PROYECTO:
------------------------------------------------------------------------
- Contiene los 4 escenarios de prueba se encuentran ubicados en la siguiente ruta:
  src/test/java/demoblaze/demoblaze.feature
  • Crear un nuevo usuario en signup
  • Intentar crear un usuario ya existente
  • Usuario y password correcto en login
  • Usuario y password incorrecto en login
- Contiene la Clase ejecutora de JUnit para inicializar Karate,
  src/test/java/demoblaze/DemoblazeTest.java
- Dependencias de Maven configuradas en:
  pom.xml

-----------------------------------------------------------------------
3. PASOS PARA EJECUTAR LAS PRUEBAS:
------------------------------------------------------------------------
1. Abrir el proyecto en el IntelliJ IDEA.
2. Sincronizar Maven: Permite que el IDE descargue, indexe y configure automáticamente
   todas las dependencias declaradas en el archivo pom.xml.
   Para sincronizar Maven (buscamos el icono de una "M" pequeña).
   Hacer clic en ella para desplegar el panel y presionar el botón Reload All Maven Projects
   (el icono de dos flechas azules en forma de círculo 🔄 situado en la barra superior de ese panel).
3. Dirigirse a la ruta 'src/test/java/demoblaze/DemoblazeTest.java'.
4. Hacer clic derecho sobre la clase o el método 'testDemoblaze' y seleccionar 'Run testDemoblaze'.
5. Las pruebas se ejecutarán y los resultados se mostrarán en la consola del IDE.

-----------------------------------------------------------------------
4. REPORTES DE EVIDENCIA:
------------------------------------------------------------------------
- Una vez finalizada la ejecución de los escenarios, el framework genera de forma automática
  un reporte interactivo de auditoría técnica que sirve como evidencia del estado de los
  servicios en la siguiente ruta:
  target/karate-reports/karate-summary.html
  Para visualizar el reporte demos clic derecho sobre el archivo karate-summary.html
  dentro de IntelliJ, seleccionar la opción Open In ➡️ Browser
  y seleccionar el navegador de preferencia (como Chrome o Edge).