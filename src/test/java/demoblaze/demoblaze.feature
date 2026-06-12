Feature: Pruebas de API para Servicios de Registro y Login en Demoblaze

  Background:
    * url 'https://api.demoblaze.com'
    # Generamos un número aleatorio para que el nombre de usuario sea único en cada ejecución
    * def cantidadAleatoria = function(){ return Math.floor(Math.random() * 100000) }
    * def usuarioNuevo = 'qa_user_' + cantidadAleatoria()
    * def passwordComun = 'Prueba1234'

  # ==========================================
  # ESCENARIOS DE SIGNUP (REGISTRO)
  # ==========================================

  Scenario: Caso 1 - Crear un nuevo usuario en signup
    Given path '/signup'
    And request { username: '#(usuarioNuevo)', password: '#(passwordComun)' }
    When method post
    Then status 200
    # Nota: Demoblaze no devuelve un JSON estructurado aquí, sino un string vacío o confirmación básica.

  Scenario: Caso 2 - Intentar crear un usuario ya existente
    Given path '/signup'
    And request { username: 'test_existente_qa', password: 'password123' }
    When method post
    Then status 200
    # Apuntamos directo a la propiedad del JSON para validar el texto exacto
    And match response.errorMessage == 'This user already exist.'


  # ==========================================
  # ESCENARIOS DE LOGIN
  # ==========================================

  Scenario: Caso 3 - Usuario y password correcto en login
    # Primero nos aseguramos de registrar un usuario exclusivo para este login
    * def userLogin = 'login_user_' + cantidadAleatoria()
    Given path '/signup'
    And request { username: '#(userLogin)', password: '#(passwordComun)' }
    When method post
    Then status 200

    # Procedemos a realizar el Login con el usuario creado
    Given path '/login'
    And request { username: '#(userLogin)', password: '#(passwordComun)' }
    When method post
    Then status 200
    # Al ser exitoso, el servicio retorna un token de autenticación que empieza con "Auth_token:"
    And match response contains 'Auth_token:'

  Scenario: Caso 4 - Usuario y password incorrecto en login
    Given path '/login'
    And request { username: 'usuario_invalido_de_pruebas_qa', password: 'clave_incorrecta' }
    When method post
    Then status 200
    # Apuntamos directo a la propiedad del JSON para validar el texto exacto
    And match response.errorMessage == 'User does not exist.'